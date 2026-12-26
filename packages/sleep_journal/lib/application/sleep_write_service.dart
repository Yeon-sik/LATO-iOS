import 'sleep_mutation_queue.dart';
import '../data/sleep_database.dart' as db;
import '../data/sleep_repository.dart';
import '../data/sleep_check_in_repository.dart';

import 'package:health_sleep/domain/sleep_check_in.dart';
import 'package:health_sleep/domain/sleep_session.dart';

class SleepWriteService {
  SleepWriteService({
    required this.database,
    required this.sleepRepository,
    required this.checkInRepository,
    this.syncQueue,
  });

  final db.SleepAppDatabase database;
  final SleepRepository sleepRepository;
  final SleepCheckInRepository checkInRepository;
  final SleepMutationQueue? syncQueue;

  Future<void> createSleepSession(
    SleepSession session, {
    List<SleepCheckIn>? checkIns,
  }) => _write(
    entityId: session.id,
    operation: SleepMutationOperation.create,
    writeLocal: () => sleepRepository.create(session),
    checkIns: checkIns,
  );

  Future<void> updateSleepSession(
    SleepSession session, {
    List<SleepCheckIn>? checkIns,
  }) => _write(
    entityId: session.id,
    operation: SleepMutationOperation.update,
    writeLocal: () => sleepRepository.update(session),
    checkIns: checkIns,
  );

  Future<void> deleteSleepSession(String id) => _write(
    entityId: id,
    operation: SleepMutationOperation.delete,
    writeLocal: () => sleepRepository.delete(id),
  );

  Future<void> _write({
    required String entityId,
    required SleepMutationOperation operation,
    required Future<void> Function() writeLocal,
    List<SleepCheckIn>? checkIns,
  }) async {
    await database.transaction(() async {
      await writeLocal();
      // A legacy edit omits check-ins. Only an explicit empty list clears them.
      if (checkIns != null) {
        await checkInRepository.replaceForSession(entityId, checkIns);
      }
      await syncQueue?.enqueueSleepSession(
        entityId: entityId,
        operation: operation,
      );
    });
  }
}
