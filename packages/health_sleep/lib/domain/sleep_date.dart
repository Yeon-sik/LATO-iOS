import 'sleep_session.dart';

/// Returns the local calendar date represented by [value].
DateTime localSleepDate(DateTime value) {
  final local = value.toLocal();
  return DateTime(local.year, local.month, local.day);
}

/// Suggests the wake date for a sleep record based on its local record time.
///
/// A record started from 18:00 through 23:59 targets the following day;
/// records from midnight through 17:59 target the same day.
DateTime suggestedWakeDateForRecordTime(DateTime recordTime) {
  final date = localSleepDate(recordTime);
  return recordTime.toLocal().hour >= 18
      ? DateTime(date.year, date.month, date.day + 1)
      : date;
}

/// Resolves the session date from its authoritative wake timestamp.
///
/// The temporary date is kept only for sessions without a wake timestamp.
DateTime resolveSleepDate({
  required DateTime temporaryDate,
  DateTime? finalWakeAt,
  DateTime? plannedWakeAt,
  DateTime? plannedWakeDate,
}) {
  final wakeAt = finalWakeAt ?? plannedWakeAt;
  return localSleepDate(wakeAt ?? plannedWakeDate ?? temporaryDate);
}

bool hasDuplicateSleepDate(
  SleepSession session,
  Iterable<SleepSession> sessions,
) {
  var matches = 0;
  for (final candidate in sessions) {
    if (candidate.sleepDate.year == session.sleepDate.year &&
        candidate.sleepDate.month == session.sleepDate.month &&
        candidate.sleepDate.day == session.sleepDate.day) {
      matches++;
      if (matches > 1) return true;
    }
  }
  return false;
}

/// Checks whether a different saved session already uses [date] as its
/// recorded sleep date. This is a warning condition, not a save restriction.
bool hasExistingSleepDate(
  DateTime date,
  Iterable<SleepSession> sessions, {
  String? excludingSessionId,
}) {
  final target = localSleepDate(date);
  return sessions.any((candidate) {
    if (candidate.id == excludingSessionId) return false;
    final candidateDate = localSleepDate(candidate.sleepDate);
    return candidateDate == target;
  });
}
