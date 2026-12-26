import '../data/sleep_entry_draft.dart';
import '../domain/sleep_session.dart';
import '../domain/sleep_date.dart';
import '../domain/sleep_metrics.dart';
import '../domain/sleep_awakening.dart';

enum SleepDraftInput {
  entry,
  timing,
  latency,
  awakenings,
  nap,
  melatonin,
  firstWake,
}

class SleepDraftValidationException implements Exception {
  const SleepDraftValidationException(
    this.message, {
    this.input = SleepDraftInput.entry,
  });
  final String message;
  final SleepDraftInput input;
}

SleepSession sleepSessionFromDraft(
  SleepEntryDraft draft, {
  SleepSession? existing,
  bool requireNotificationInputs = false,
  bool preserveUnknownAwakeTime = false,
  DateTime? now,
}) {
  Never invalid(
    String message, [
    SleepDraftInput input = SleepDraftInput.entry,
  ]) => throw SleepDraftValidationException(message, input: input);
  if (requireNotificationInputs &&
      (draft.bedEnteredAt == null ||
          draft.attemptSleepAt == null ||
          draft.finalWakeAt == null)) {
    invalid('침대에 들어간 시각·잠을 청한 시각·최종 기상 시각을 입력해 주세요.');
  }
  final latency = draft.latencyCustom
      ? int.tryParse(draft.latencyText.trim())
      : draft.sleepLatencyMinutes;
  final legacyAwake = draft.awakeCustom
      ? int.tryParse(draft.awakeText.trim())
      : draft.awakeMinutesTotal;
  final awake = draft.awakenings.isNotEmpty
      ? calculateRecordedAwakeTime(draft.awakenings)?.inMinutes
      : legacyAwake ??
            (!preserveUnknownAwakeTime &&
                    existing == null &&
                    (draft.awakeningCount ?? 0) == 0
                ? 0
                : null);
  final awakeningCount = draft.awakenings.isNotEmpty
      ? draft.awakenings.length
      : draft.awakeningCount ?? 0;
  final nap = draft.hasNap ? int.tryParse(draft.napText.trim()) : null;
  final mgText = draft.melatoninText.trim();
  final mg = draft.melatoninTakenAt != null && mgText.isNotEmpty
      ? double.tryParse(mgText)
      : null;
  if (draft.latencyCustom && latency == null ||
      latency != null && latency < 0) {
    invalid('잠드는 데 걸린 시간은 0분 이상이어야 해요.', SleepDraftInput.latency);
  }
  if (draft.awakenings.isEmpty &&
      (awakeningCount < 0 ||
          draft.awakeCustom && legacyAwake == null ||
          legacyAwake != null && legacyAwake < 0)) {
    invalid('중간 각성 값은 0 이상이어야 해요.', SleepDraftInput.awakenings);
  }
  if (draft.hasNap && (nap == null || nap <= 0)) {
    invalid('낮잠 시간은 1분 이상이어야 해요.', SleepDraftInput.nap);
  }
  if (draft.melatoninTakenAt != null &&
      mgText.isNotEmpty &&
      (mg == null || !mg.isFinite || mg <= 0)) {
    invalid('멜라토닌 용량은 0보다 큰 숫자여야 해요.', SleepDraftInput.melatonin);
  }
  final currentTime = now ?? DateTime.now();
  final session = SleepSession(
    id: existing?.id ?? draft.sessionId,
    sleepDate: resolveSleepDate(
      temporaryDate: draft.sleepDate,
      finalWakeAt: draft.finalWakeAt,
      plannedWakeAt: draft.plannedWakeAt,
      plannedWakeDate: draft.plannedWakeDate,
    ),
    bedEnteredAt: draft.bedEnteredAt,
    lightsOutAt: existing?.lightsOutAt,
    estimatedSleepAt: existing?.estimatedSleepAt,
    morningSleepiness: existing?.morningSleepiness,
    attemptSleepAt: draft.attemptSleepAt,
    sleepLatencyMinutes: latency,
    firstMorningWakeAt: draft.hasFirstWake ? draft.firstMorningWakeAt : null,
    firstMorningWakeReason:
        draft.hasFirstWake && draft.firstMorningWakeAt != null
        ? draft.firstMorningWakeReason
        : null,
    finalWakeAt: draft.finalWakeAt,
    outOfBedAt: draft.outOfBedAt,
    plannedWakeAt: draft.plannedWakeAt,
    plannedWakeDate: draft.plannedWakeDate,
    melatoninTakenAt: draft.melatoninTakenAt,
    melatoninMg: draft.melatoninTakenAt == null ? null : mg,
    awakeningCount: awakeningCount,
    awakeMinutesTotal: awake,
    awakenings: List.of(draft.awakenings),
    napMinutes: nap,
    napEndAt: draft.hasNap ? draft.napEndAt : null,
    subjectiveSleepQuality: draft.subjectiveSleepQuality,
    morningRefreshment: draft.morningRefreshment,
    disturbanceTags: draft.hasDisturbance ? draft.disturbanceTags : const [],
    note: draft.note.trim().isEmpty ? null : draft.note.trim(),
    createdAt: existing?.createdAt ?? currentTime,
    updatedAt: currentTime,
  );
  if (session.bedEnteredAt != null &&
      session.attemptSleepAt != null &&
      session.attemptSleepAt!.isBefore(session.bedEnteredAt!)) {
    invalid('잠을 청한 시각이 침대에 들어간 시각보다 빠릅니다.', SleepDraftInput.timing);
  }
  final sleepAt = calculateEstimatedSleepAt(session) ?? session.attemptSleepAt;
  if (sleepAt != null &&
      session.finalWakeAt != null &&
      session.finalWakeAt!.isBefore(sleepAt)) {
    invalid('최종 기상 시각이 추정 입면 시각보다 빠릅니다.', SleepDraftInput.timing);
  }
  if (session.outOfBedAt != null &&
      session.finalWakeAt != null &&
      session.outOfBedAt!.isBefore(session.finalWakeAt!)) {
    invalid('침대에서 나온 시각이 최종 기상보다 빠릅니다.', SleepDraftInput.timing);
  }
  final error = validateSleepAwakenings(
    draft.awakenings,
    estimatedSleepAt: sleepAt,
    finalWakeAt: session.finalWakeAt,
  );
  if (error != null) {
    final message = switch (error.error) {
      SleepAwakeningError.missingWake => '깬 시각을 입력해 주세요.',
      SleepAwakeningError.invalidLatency => '다시 잠드는 데 걸린 시간은 0분 이상이어야 해요.',
      SleepAwakeningError.beforeSleep => '깬 시각이 추정 입면 시각보다 빠릅니다.',
      SleepAwakeningError.atOrAfterFinalWake => '깬 시각은 최종 기상 시각보다 빨라야 해요.',
      SleepAwakeningError.returnBeforeWake => '다시 잠든 시각이 깬 시각보다 빠릅니다.',
      SleepAwakeningError.returnAtOrAfterFinalWake =>
        '다시 잠든 시각은 최종 기상 시각보다 빨라야 해요.',
      SleepAwakeningError.overlap => '다른 중간 각성과 시각이 겹칩니다.',
    };
    invalid('${error.index + 1}번째 중간 각성: $message', SleepDraftInput.awakenings);
  }
  if (draft.hasFirstWake &&
      draft.firstMorningWakeAt != null &&
      session.finalWakeAt != null &&
      draft.firstMorningWakeAt!.isAfter(session.finalWakeAt!)) {
    invalid('첫 기상 시각이 최종 기상보다 늦습니다.', SleepDraftInput.firstWake);
  }
  final hasValue =
      [
        session.bedEnteredAt,
        session.attemptSleepAt,
        session.finalWakeAt,
        session.outOfBedAt,
        session.melatoninTakenAt,
        session.firstMorningWakeAt,
        session.napEndAt,
        latency,
        session.subjectiveSleepQuality,
        session.morningRefreshment,
        nap,
      ].any((value) => value != null) ||
      session.awakenings.isNotEmpty ||
      draft.hasEnteredValues ||
      session.disturbanceTags.isNotEmpty ||
      session.note != null;
  if (!hasValue && existing == null) invalid('저장할 수면 정보를 하나 이상 입력해 주세요.');
  return session;
}
