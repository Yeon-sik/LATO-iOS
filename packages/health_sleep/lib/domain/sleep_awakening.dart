/// One awakening before the final wake. The return to sleep can be unknown.
class SleepAwakening {
  const SleepAwakening({
    this.wokeAt,
    this.fellAsleepAt,
    this.sleepLatencyMinutes,
    this.reason,
  });

  final DateTime? wokeAt;
  final DateTime? fellAsleepAt;

  /// Reported minutes to return to sleep; old records retain their timestamps.
  final int? sleepLatencyMinutes;
  final String? reason;

  bool get isEmpty =>
      wokeAt == null &&
      fellAsleepAt == null &&
      sleepLatencyMinutes == null &&
      reason == null;

  Duration? get returnToSleepDuration {
    final minutes = sleepLatencyMinutes;
    if (minutes != null) return minutes < 0 ? null : Duration(minutes: minutes);
    final wake = wokeAt;
    final asleep = fellAsleepAt;
    if (wake == null || asleep == null || asleep.isBefore(wake)) return null;
    return asleep.difference(wake);
  }

  /// Used only to validate known boundaries, not as an observed timestamp.
  DateTime? get resolvedFellAsleepAt => sleepLatencyMinutes != null
      ? wokeAt?.add(Duration(minutes: sleepLatencyMinutes!))
      : fellAsleepAt;
}

enum SleepAwakeningError {
  missingWake,
  invalidLatency,
  beforeSleep,
  atOrAfterFinalWake,
  returnBeforeWake,
  returnAtOrAfterFinalWake,
  overlap,
}

class SleepAwakeningValidation {
  const SleepAwakeningValidation(this.index, this.error);

  final int index;
  final SleepAwakeningError error;
}

/// Checks only known timestamps; an unknown return time is never invented.
SleepAwakeningValidation? validateSleepAwakenings(
  List<SleepAwakening> awakenings, {
  DateTime? estimatedSleepAt,
  DateTime? finalWakeAt,
}) {
  for (var index = 0; index < awakenings.length; index++) {
    final awakening = awakenings[index];
    if (awakening.isEmpty) continue;
    final wake = awakening.wokeAt;
    final minutes = awakening.sleepLatencyMinutes;
    if (minutes != null && minutes < 0) {
      return SleepAwakeningValidation(
        index,
        SleepAwakeningError.invalidLatency,
      );
    }
    final asleep = awakening.resolvedFellAsleepAt;
    if (wake == null) {
      // A duration alone is useful even when the exact wake time is unknown.
      if (minutes != null && awakening.fellAsleepAt == null) continue;
      return SleepAwakeningValidation(index, SleepAwakeningError.missingWake);
    }
    if (estimatedSleepAt != null && wake.isBefore(estimatedSleepAt)) {
      return SleepAwakeningValidation(index, SleepAwakeningError.beforeSleep);
    }
    if (finalWakeAt != null && !wake.isBefore(finalWakeAt)) {
      return SleepAwakeningValidation(
        index,
        SleepAwakeningError.atOrAfterFinalWake,
      );
    }
    if (asleep != null && asleep.isBefore(wake)) {
      return SleepAwakeningValidation(
        index,
        SleepAwakeningError.returnBeforeWake,
      );
    }
    if (asleep != null &&
        finalWakeAt != null &&
        !asleep.isBefore(finalWakeAt)) {
      return SleepAwakeningValidation(
        index,
        SleepAwakeningError.returnAtOrAfterFinalWake,
      );
    }
  }

  final ordered =
      awakenings.indexed.where((entry) => entry.$2.wokeAt != null).toList()
        ..sort((a, b) => a.$2.wokeAt!.compareTo(b.$2.wokeAt!));
  for (var index = 1; index < ordered.length; index++) {
    final previous = ordered[index - 1].$2;
    final current = ordered[index];
    if (current.$2.wokeAt!.isAtSameMomentAs(previous.wokeAt!) ||
        previous.resolvedFellAsleepAt != null &&
            current.$2.wokeAt!.isBefore(previous.resolvedFellAsleepAt!)) {
      return SleepAwakeningValidation(current.$1, SleepAwakeningError.overlap);
    }
  }
  return null;
}

/// Every row needs a duration, either reported or from legacy timestamps.
Duration? calculateRecordedAwakeTime(List<SleepAwakening> awakenings) {
  if (awakenings.isEmpty || validateSleepAwakenings(awakenings) != null) {
    return null;
  }
  var total = Duration.zero;
  for (final awakening in awakenings) {
    final duration = awakening.returnToSleepDuration;
    if (duration == null) return null;
    total += duration;
  }
  return total;
}
