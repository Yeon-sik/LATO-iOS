import '../data/sleep_entry_draft.dart';
import 'sleep_date.dart';
import 'sleep_entry_stage.dart';
import 'sleep_session.dart';

class SleepHomeAction {
  const SleepHomeAction(this.stage, {this.sessionId});

  final SleepEntryStage stage;
  final String? sessionId;

  static SleepHomeAction resolve({
    SleepEntryDraft? draft,
    required List<SleepSession> sessions,
    required DateTime now,
  }) {
    if (draft != null && !draft.submitted) {
      return SleepHomeAction(
        SleepEntryStage.derive(
          bedEnteredAt: draft.bedEnteredAt,
          attemptSleepAt: draft.attemptSleepAt,
          finalWakeAt: draft.finalWakeAt,
          subjectiveSleepQuality: draft.subjectiveSleepQuality,
          morningRefreshment: draft.morningRefreshment,
        ),
      );
    }
    // Use the existing wake-date boundary for the next recording opportunity.
    // This selects a screen; it never changes ownership of a saved session.
    final date = suggestedWakeDateForRecordTime(now);
    for (final session in sessions) {
      if (localSleepDate(session.sleepDate) == date) {
        return SleepHomeAction(
          SleepEntryStage.derive(
            bedEnteredAt: session.bedEnteredAt,
            attemptSleepAt: session.attemptSleepAt,
            finalWakeAt: session.finalWakeAt,
            subjectiveSleepQuality: session.subjectiveSleepQuality,
            morningRefreshment: session.morningRefreshment,
          ),
          sessionId: session.id,
        );
      }
    }
    return const SleepHomeAction(SleepEntryStage.notStarted);
  }
}

const sleepQualityMeanings = {
  1: '매우 나쁨',
  2: '나쁨',
  3: '보통',
  4: '좋음',
  5: '매우 좋음',
};

const morningRefreshmentMeanings = {
  1: '매우 피곤',
  2: '피곤',
  3: '보통',
  4: '개운',
  5: '매우 개운',
};
