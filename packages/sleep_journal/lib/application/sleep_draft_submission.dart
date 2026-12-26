import '../data/sleep_entry_draft.dart';
import 'sleep_write_service.dart';

import 'package:health_sleep/application/sleep_draft_validation.dart';

export 'package:health_sleep/application/sleep_draft_validation.dart';

enum SleepDraftSubmissionResult { complete, changed, missing }

class SleepDraftSubmissionService {
  SleepDraftSubmissionService({
    required this.drafts,
    required this.writer,
    this.preserveUnknownAwakeTime = false,
  });
  final SleepEntryDraftRepository drafts;
  final SleepWriteService writer;
  final bool preserveUnknownAwakeTime;
  // An old notification may arrive while another draft is being saved.
  // Notification saves also require more input than editor saves.
  final _inFlight = <(String, bool), Future<SleepDraftSubmissionResult>>{};

  Future<SleepDraftSubmissionResult> submit(
    String sessionId, {
    bool fromNotification = false,
  }) {
    final key = (sessionId, fromNotification);
    return _inFlight[key] ??=
        _submit(sessionId, fromNotification: fromNotification).whenComplete(() {
          _inFlight.remove(key);
        });
  }

  Future<SleepDraftSubmissionResult> _submit(
    String sessionId, {
    bool fromNotification = false,
  }) async {
    // Keep the draft read and conditional deletion in the same transaction
    // as the writer's session, check-ins and optional outbox entry.
    return writer.database.transaction(() async {
      final draft = await drafts.read();
      if (draft == null || draft.sessionId != sessionId) {
        return SleepDraftSubmissionResult.missing;
      }
      final existing = await writer.sleepRepository.getById(sessionId);
      final session = sleepSessionFromDraft(
        draft,
        existing: existing,
        requireNotificationInputs: fromNotification,
        preserveUnknownAwakeTime: preserveUnknownAwakeTime,
      );
      if (existing == null) {
        await writer.createSleepSession(session, checkIns: draft.checkIns);
      } else {
        await writer.updateSleepSession(session, checkIns: draft.checkIns);
      }
      // Local save + queue completes the input flow, including offline use.
      return await drafts.deleteIfUnchanged(draft)
          ? SleepDraftSubmissionResult.complete
          : SleepDraftSubmissionResult.changed;
    });
  }

  Future<void> reconcileSubmittedDraft() =>
      writer.database.transaction(() async {
        final draft = await drafts.read();
        if (draft == null || !draft.submitted) return;
        if (await writer.sleepRepository.getById(draft.sessionId) != null) {
          await drafts.deleteIfUnchanged(draft);
        }
      });
}
