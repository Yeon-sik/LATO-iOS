/// Observations linked to a sleep session, independent of its calendar date.
enum SleepCheckInType {
  morning,
  daytime,
  evening;

  static SleepCheckInType parse(String value) => values.firstWhere(
    (type) => type.name == value,
    orElse: () => throw const FormatException('Unknown sleep check-in type'),
  );
}

class SleepCheckIn {
  const SleepCheckIn({
    required this.id,
    required this.sleepSessionId,
    required this.type,
    required this.recordedAt,
    this.sleepiness,
    this.fatigue,
    this.mentalClarity,
    this.physicalFatigue,
    this.muscleSoreness,
    this.refreshment,
    this.kss,
    this.note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? recordedAt,
       updatedAt = updatedAt ?? recordedAt;

  final String id;
  final String sleepSessionId;
  final SleepCheckInType type;
  final DateTime recordedAt;
  // Separate subjective scales: null = not observed, 1 = low, 5 = high.
  final int? sleepiness;
  final int? fatigue;
  final int? mentalClarity;
  final int? physicalFatigue;
  final int? muscleSoreness;
  final int? refreshment;
  // Karolinska Sleepiness Scale: null = not observed, 1–9 anchored levels.
  final int? kss;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;

  Duration? sinceWake(DateTime? finalWakeAt) =>
      finalWakeAt == null ? null : recordedAt.difference(finalWakeAt);

  void validate() {
    final idPattern = RegExp(r'^[A-Za-z0-9_-]{1,100}$');
    if (!idPattern.hasMatch(id) || !idPattern.hasMatch(sleepSessionId)) {
      throw const FormatException('상태 기록 ID를 확인하세요.');
    }
    for (final value in [
      sleepiness,
      fatigue,
      mentalClarity,
      physicalFatigue,
      muscleSoreness,
      refreshment,
    ]) {
      if (value != null && (value < 1 || value > 5)) {
        throw const FormatException('상태 점수는 1~5입니다.');
      }
    }
    if (kss != null && (kss! < 1 || kss! > 9)) {
      throw const FormatException('KSS 점수는 1~9입니다.');
    }
    if ((note?.length ?? 0) > 4000 || updatedAt.isBefore(createdAt)) {
      throw const FormatException('상태 기록의 메모 또는 수정 시각을 확인하세요.');
    }
  }
}

List<SleepCheckIn> sortSleepCheckIns(Iterable<SleepCheckIn> values) =>
    values.toList()..sort((a, b) {
      final time = a.recordedAt.compareTo(b.recordedAt);
      return time == 0 ? a.id.compareTo(b.id) : time;
    });

SleepCheckIn? latestMorningCheckIn(Iterable<SleepCheckIn> values) {
  final mornings = sortSleepCheckIns(
    values.where((value) => value.type == SleepCheckInType.morning),
  );
  return mornings.isEmpty ? null : mornings.last;
}
