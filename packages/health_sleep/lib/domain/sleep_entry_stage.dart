/// A view of existing values, never persisted as a separate recording state.
enum SleepEntryStage {
  notStarted,
  inBed,
  inProgress,
  morningCheckIn,
  completed;

  static SleepEntryStage derive({
    DateTime? bedEnteredAt,
    DateTime? attemptSleepAt,
    DateTime? finalWakeAt,
    int? subjectiveSleepQuality,
    int? morningRefreshment,
  }) {
    // Partial and historical records need not have the bedtime timestamps.
    if (finalWakeAt != null) {
      return subjectiveSleepQuality != null && morningRefreshment != null
          ? completed
          : morningCheckIn;
    }
    if (attemptSleepAt != null) return inProgress;
    if (bedEnteredAt != null) return inBed;
    return notStarted;
  }

  String get homeLabel => switch (this) {
    notStarted => '오늘 수면 기록 시작',
    inBed => '잠을 청했어요',
    inProgress => '수면 기록 중',
    morningCheckIn => '아침 평가',
    completed => '오늘 수면 보기',
  };

  String get title => switch (this) {
    notStarted || inBed => '잠들기 전',
    inProgress => '수면 기록 중',
    morningCheckIn => '아침 평가',
    completed => '아침 평가 완료',
  };

  String get hint => switch (this) {
    notStarted => '침대에 들어오면 지금 시각을 남겨주세요.',
    inBed => '이제 잠을 청할 때 시각을 남겨주세요.',
    inProgress => '일어나면 최종 기상을 기록하세요.',
    morningCheckIn => '오늘 잠과 기상 직후 컨디션을 남겨주세요.',
    completed => '더 남길 내용이 있으면 상세 기록에서 보완하세요.',
  };

  String? get quickActionLabel => switch (this) {
    notStarted => '지금 침대에 들어왔어요',
    inBed => '지금 잠을 청해요',
    inProgress => '지금 최종 기상했어요',
    morningCheckIn || completed => null,
  };
}
