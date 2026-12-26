enum SleepMutationOperation { create, update, delete }

/// An optional host-owned outbox. Writes run in the journal's transaction.
abstract interface class SleepMutationQueue {
  Future<void> enqueueSleepSession({
    required String entityId,
    required SleepMutationOperation operation,
  });
}
