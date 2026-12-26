import 'package:health_sleep/domain/sleep_timeline_order.dart';
import 'package:health_sleep/health_sleep.dart';

import 'apple_watch_daily.dart';
import 'pilot_daily_model.dart';
import 'sleep_evidence.dart';
import 'sleep_supplement.dart';

/// Default order for unanswered items. The recorded instant wins over this order.
enum SleepAction {
  melatonin('멜라토닌 복용'),
  bed('침대에 들어옴'),
  phoneOff('휴대폰 사용 종료'),
  attempt('잠을 청함'),
  asleep('추정 입면'),
  awake('중간에 깸'),
  resumed('다시 잠듦'),
  wake('최종 기상'),
  outOfBed('침대에서 나옴'),
  refreshment('아침 개운함'),
  sleepiness('낮 졸림');

  const SleepAction(this.label);
  final String label;
}

enum ObservationOrigin { supplement, diary, watch, checkIn }

class SleepEvent {
  const SleepEvent(this.action, this.at, this.origin, {this.detail});

  final SleepAction action;
  final DateTime? at;
  final ObservationOrigin origin;
  final String? detail;

  bool get editable => origin == ObservationOrigin.supplement;
  String get label =>
      action == SleepAction.wake && origin == ObservationOrigin.watch
      ? '추정 기상'
      : action.label;
}

/// One projection for the optional editor and the day's analysis. It never
/// creates a diary, chooses another episode, or supplies missing durations.
class SleepTimeline {
  SleepTimeline(this.steps);
  final List<SleepEvent> steps;

  Iterable<SleepEvent> get recorded => steps.where((step) => step.at != null);

  factory SleepTimeline.forDiary(SleepSession diary) =>
      SleepTimeline._build(diary: diary);

  factory SleepTimeline.forNight(
    DaySleepEvidence day,
    SleepSupplement extra, {
    Iterable<PilotFeeling> feelings = const [],
  }) {
    final selected = day.representative;
    final watch = selected?.episode?.episode;
    final diary =
        selected?.diary ??
        (day.choiceUnavailable
            ? null
            : day.measurements.map((m) => m.diary).nonNulls.firstOrNull);

    bool relatesToMainSleep(PilotFeeling item) {
      if (item.sessionId != null) return item.sessionId == diary?.id;
      if (item.watchAnchor != null) {
        return day.measurements.any(
          (entry) =>
              entry.episode?.memberIds.contains(item.watchAnchor) == true,
        );
      }
      return item.status == 'unlinked';
    }

    return SleepTimeline._build(
      diary: diary,
      watch: watch,
      extra: extra,
      feelings: feelings.where(relatesToMainSleep),
    );
  }

  factory SleepTimeline._build({
    SleepSession? diary,
    WatchSleepEpisode? watch,
    SleepSupplement extra = const SleepSupplement(),
    Iterable<PilotFeeling> feelings = const [],
  }) {
    SleepEvent optional(
      SleepAction action,
      DateTime? value,
      DateTime? original, {
      String? detail,
    }) {
      final inherited = value == null && original != null;
      return SleepEvent(
        action,
        value ?? original,
        inherited ? ObservationOrigin.diary : ObservationOrigin.supplement,
        detail: detail,
      );
    }

    final dose = extra.melatoninTakenAt == null
        ? diary?.melatoninMg
        : extra.melatoninMg;
    final onset =
        watch?.sleepStart ??
        (diary == null
            ? null
            : calculateEstimatedSleepAt(diary) ?? diary.estimatedSleepAt);
    final wake = watch?.sleepEnd ?? diary?.finalWakeAt;
    final source = watch == null
        ? ObservationOrigin.diary
        : ObservationOrigin.watch;
    final steps = [
      optional(
        SleepAction.melatonin,
        extra.melatoninTakenAt,
        diary?.melatoninTakenAt,
        detail: dose == null ? null : '$dose mg',
      ),
      optional(SleepAction.bed, extra.bedEnteredAt, diary?.bedEnteredAt),
      optional(SleepAction.phoneOff, extra.phoneOffAt, null),
      optional(
        SleepAction.attempt,
        extra.attemptSleepAt,
        diary?.attemptSleepAt,
      ),
      if (onset != null) SleepEvent(SleepAction.asleep, onset, source),
      if (diary != null)
        for (final row in diary.awakenings) ...[
          if (row.wokeAt != null)
            SleepEvent(SleepAction.awake, row.wokeAt, ObservationOrigin.diary),
          if (row.resolvedFellAsleepAt != null)
            SleepEvent(
              SleepAction.resumed,
              row.resolvedFellAsleepAt,
              ObservationOrigin.diary,
            ),
        ],
      if (wake != null) SleepEvent(SleepAction.wake, wake, source),
      optional(SleepAction.outOfBed, extra.outOfBedAt, diary?.outOfBedAt),
      for (final feeling in feelings)
        if (feeling.observedAt != null &&
            const {'refreshment', 'sleepiness'}.contains(feeling.metric))
          SleepEvent(
            feeling.isMorningScore
                ? SleepAction.refreshment
                : SleepAction.sleepiness,
            feeling.observedAt,
            ObservationOrigin.checkIn,
            detail: '${feeling.value}/5',
          ),
    ];
    return SleepTimeline(sleepTimelineOrder(steps, (step) => step.at));
  }
}
