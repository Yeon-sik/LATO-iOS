import 'package:drift/drift.dart';

import 'package:health_sleep/domain/sleep_check_in.dart';
import 'sleep_database.dart' as db;

abstract interface class SleepCheckInRepository {
  Future<List<SleepCheckIn>> getForSession(String sessionId);
  Future<List<SleepCheckIn>> getAll();
  Stream<List<SleepCheckIn>> watchAll();
  Stream<List<SleepCheckIn>> watchForSession(String sessionId);
  Future<void> replaceForSession(String sessionId, List<SleepCheckIn> values);
}

class DriftSleepCheckInRepository implements SleepCheckInRepository {
  DriftSleepCheckInRepository(this.database);
  final db.SleepAppDatabase database;

  SimpleSelectStatement<db.$SleepCheckInsTable, db.SleepCheckIn> _query(
    String sessionId,
  ) => database.select(database.sleepCheckIns)
    ..where((row) => row.sleepSessionId.equals(sessionId))
    ..orderBy([
      (row) => OrderingTerm.asc(row.recordedAt),
      (row) => OrderingTerm.asc(row.id),
    ]);

  @override
  Future<List<SleepCheckIn>> getForSession(String sessionId) async =>
      (await _query(sessionId).get()).map(_fromRow).toList();

  @override
  Future<List<SleepCheckIn>> getAll() async => sortSleepCheckIns(
    (await database.select(database.sleepCheckIns).get()).map(_fromRow),
  );

  @override
  Stream<List<SleepCheckIn>> watchAll() => database
      .select(database.sleepCheckIns)
      .watch()
      .map((rows) => sortSleepCheckIns(rows.map(_fromRow)));

  @override
  Stream<List<SleepCheckIn>> watchForSession(String sessionId) =>
      _query(sessionId).watch().map((rows) => rows.map(_fromRow).toList());

  @override
  Future<void> replaceForSession(String sessionId, List<SleepCheckIn> values) =>
      database.transaction(() async {
        final ids = <String>{};
        for (final value in values) {
          value.validate();
          if (value.sleepSessionId != sessionId || !ids.add(value.id)) {
            throw const FormatException('상태 기록의 수면 연결을 확인하세요.');
          }
        }
        final parent = await (database.select(
          database.sleepSessions,
        )..where((row) => row.id.equals(sessionId))).getSingleOrNull();
        if (parent == null) throw StateError('missing_sleep_session');
        if (ids.isNotEmpty) {
          final conflicts =
              await (database.select(database.sleepCheckIns)..where(
                    (row) =>
                        row.id.isIn(ids) &
                        row.sleepSessionId.equals(sessionId).not(),
                  ))
                  .get();
          if (conflicts.isNotEmpty) {
            throw StateError('check_in_owned_by_other_session');
          }
        }
        await (database.delete(database.sleepCheckIns)..where(
              (row) =>
                  row.sleepSessionId.equals(sessionId) & row.id.isNotIn(ids),
            ))
            .go();
        for (final value in values) {
          await database
              .into(database.sleepCheckIns)
              .insertOnConflictUpdate(
                db.SleepCheckInsCompanion.insert(
                  id: value.id,
                  sleepSessionId: value.sleepSessionId,
                  type: value.type.name,
                  recordedAt: value.recordedAt.toUtc(),
                  sleepiness: Value(value.sleepiness),
                  fatigue: Value(value.fatigue),
                  mentalClarity: Value(value.mentalClarity),
                  physicalFatigue: Value(value.physicalFatigue),
                  muscleSoreness: Value(value.muscleSoreness),
                  refreshment: Value(value.refreshment),
                  kss: Value(value.kss),
                  note: Value(value.note),
                  createdAt: value.createdAt.toUtc(),
                  updatedAt: value.updatedAt.toUtc(),
                ),
              );
        }
      });

  SleepCheckIn _fromRow(db.SleepCheckIn row) => SleepCheckIn(
    id: row.id,
    sleepSessionId: row.sleepSessionId,
    type: SleepCheckInType.parse(row.type),
    recordedAt: row.recordedAt.toLocal(),
    sleepiness: row.sleepiness,
    fatigue: row.fatigue,
    mentalClarity: row.mentalClarity,
    physicalFatigue: row.physicalFatigue,
    muscleSoreness: row.muscleSoreness,
    refreshment: row.refreshment,
    kss: row.kss,
    note: row.note,
    createdAt: row.createdAt.toLocal(),
    updatedAt: row.updatedAt.toLocal(),
  );
}
