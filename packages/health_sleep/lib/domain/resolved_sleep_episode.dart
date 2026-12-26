import 'external_sleep_record.dart';
import 'sleep_date.dart';
import 'sleep_session.dart';

/// Integrated display date of a sleep episode (docs/WEARABLE_SLEEP_TDD.md §3).
///
/// A manual final wake keeps the manual `sleepDate`. Without one, the latest
/// end of the active linked observations wins over planned values. The value
/// is computed on read and never stored, so a manual-only session always
/// resolves to its own `sleepDate`.
DateTime resolveEpisodeDate(
  SleepSession session,
  Iterable<ExternalSleepRecord> activeMainObservations,
) {
  if (session.finalWakeAt != null) return session.sleepDate;
  DateTime? observedEnd;
  for (final record in activeMainObservations) {
    if (record.isDeleted) continue;
    if (observedEnd == null || record.endAt.isAfter(observedEnd)) {
      observedEnd = record.endAt;
    }
  }
  return observedEnd == null ? session.sleepDate : localSleepDate(observedEnd);
}
