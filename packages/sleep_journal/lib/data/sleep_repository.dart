import 'dart:convert';

import 'package:drift/drift.dart';

import 'package:health_sleep/domain/sleep_date.dart';
import 'package:health_sleep/domain/sleep_session.dart';

import 'sleep_database.dart' as db;

import 'package:health_sleep/data/sleep_awakening_json_mapper.dart';

abstract interface class SleepRepository {
  Future<void> create(SleepSession session);
  Future<void> update(SleepSession session);
  Future<void> delete(String id);
  Future<SleepSession?> getById(String id);
  Future<List<SleepSession>> getAll();
  Stream<List<SleepSession>> watchAll();
}

class DriftSleepRepository implements SleepRepository {
  DriftSleepRepository(
    this._database, {
    this.preserveUnchangedSleepDate = false,
  });

  final db.SleepAppDatabase _database;
  final bool preserveUnchangedSleepDate;

  @override
  Future<void> create(SleepSession session) async {
    await _database.into(_database.sleepSessions).insert(_toCompanion(session));
  }

  @override
  Future<void> update(SleepSession session) async {
    var values = _toCompanion(session);
    if (preserveUnchangedSleepDate) {
      // The original zone can be unknown after travel. A note-only edit
      // must not re-date an old journal using the editor's current zone.
      final prior = await (_database.select(
        _database.sleepSessions,
      )..where((row) => row.id.equals(session.id))).getSingleOrNull();
      if (prior != null) {
        final previousWake = prior.finalWakeAt ?? prior.plannedWakeAt;
        final wake = session.finalWakeAt ?? session.plannedWakeAt;
        if (wake != null &&
            previousWake != null &&
            wake.isAtSameMomentAs(previousWake)) {
          values = values.copyWith(sleepDate: Value(prior.sleepDate));
        }
      }
    }
    await (_database.update(
      _database.sleepSessions,
    )..where((row) => row.id.equals(session.id))).write(values);
  }

  @override
  Future<void> delete(String id) async {
    await (_database.delete(
      _database.sleepSessions,
    )..where((row) => row.id.equals(id))).go();
  }

  @override
  Future<SleepSession?> getById(String id) async {
    final row = await (_database.select(
      _database.sleepSessions,
    )..where((session) => session.id.equals(id))).getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<List<SleepSession>> getAll() async {
    final query = _database.select(_database.sleepSessions)
      ..orderBy([
        (row) => OrderingTerm.desc(row.sleepDate),
        (row) => OrderingTerm.desc(row.bedEnteredAt),
      ]);
    final rows = await query.get();
    return rows.map(_fromRow).toList();
  }

  @override
  Stream<List<SleepSession>> watchAll() {
    final query = _database.select(_database.sleepSessions)
      ..orderBy([
        (row) => OrderingTerm.desc(row.sleepDate),
        (row) => OrderingTerm.desc(row.bedEnteredAt),
      ]);
    return query.watch().map((rows) => rows.map(_fromRow).toList());
  }

  db.SleepSessionsCompanion _toCompanion(SleepSession session) {
    return db.SleepSessionsCompanion(
      id: Value(session.id),
      sleepDate: Value(
        _formatSleepDate(
          resolveSleepDate(
            temporaryDate: session.sleepDate,
            finalWakeAt: session.finalWakeAt,
            plannedWakeAt: session.plannedWakeAt,
            plannedWakeDate: session.plannedWakeDate,
          ),
        ),
      ),
      bedEnteredAt: Value(session.bedEnteredAt?.toUtc()),
      lightsOutAt: Value(session.lightsOutAt?.toUtc()),
      estimatedSleepAt: Value(session.estimatedSleepAt?.toUtc()),
      attemptSleepAt: Value(session.attemptSleepAt?.toUtc()),
      sleepLatencyMinutes: Value(session.sleepLatencyMinutes),
      firstMorningWakeAt: Value(session.firstMorningWakeAt?.toUtc()),
      firstMorningWakeReason: Value(session.firstMorningWakeReason),
      finalWakeAt: Value(session.finalWakeAt?.toUtc()),
      outOfBedAt: Value(session.outOfBedAt?.toUtc()),
      plannedWakeAt: Value(session.plannedWakeAt?.toUtc()),
      plannedWakeDate: Value(
        session.plannedWakeDate == null
            ? null
            : _formatSleepDate(session.plannedWakeDate!),
      ),
      melatoninTakenAt: Value(session.melatoninTakenAt?.toUtc()),
      melatoninMg: Value(session.melatoninMg),
      awakeningCount: Value(session.awakeningCount),
      awakeMinutesTotal: Value(session.awakeMinutesTotal),
      awakeningsJson: Value(
        jsonEncode(const SleepAwakeningJsonMapper().toJson(session.awakenings)),
      ),
      napMinutes: Value(session.napMinutes),
      napEndAt: Value(session.napEndAt?.toUtc()),
      subjectiveSleepQuality: Value(session.subjectiveSleepQuality),
      morningRefreshment: Value(session.morningRefreshment),
      morningSleepiness: Value(session.morningSleepiness),
      disturbanceTags: Value(jsonEncode(session.disturbanceTags)),
      note: Value(session.note),
      createdAt: Value(session.createdAt.toUtc()),
      updatedAt: Value(session.updatedAt.toUtc()),
    );
  }

  SleepSession _fromRow(db.SleepSession row) {
    return SleepSession(
      id: row.id,
      sleepDate: _parseSleepDate(row.sleepDate),
      bedEnteredAt: row.bedEnteredAt?.toLocal(),
      lightsOutAt: row.lightsOutAt?.toLocal(),
      estimatedSleepAt: row.estimatedSleepAt?.toLocal(),
      attemptSleepAt: row.attemptSleepAt?.toLocal(),
      sleepLatencyMinutes: row.sleepLatencyMinutes,
      firstMorningWakeAt: row.firstMorningWakeAt?.toLocal(),
      firstMorningWakeReason: row.firstMorningWakeReason,
      finalWakeAt: row.finalWakeAt?.toLocal(),
      outOfBedAt: row.outOfBedAt?.toLocal(),
      plannedWakeAt: row.plannedWakeAt?.toLocal(),
      plannedWakeDate: row.plannedWakeDate == null
          ? null
          : _parseSleepDate(row.plannedWakeDate!),
      melatoninTakenAt: row.melatoninTakenAt?.toLocal(),
      melatoninMg: row.melatoninMg,
      awakeningCount: row.awakeningCount,
      awakeMinutesTotal: row.awakeMinutesTotal,
      awakenings: const SleepAwakeningJsonMapper().fromJson(
        jsonDecode(row.awakeningsJson),
      ),
      napMinutes: row.napMinutes,
      napEndAt: row.napEndAt?.toLocal(),
      subjectiveSleepQuality: row.subjectiveSleepQuality,
      morningRefreshment: row.morningRefreshment,
      morningSleepiness: row.morningSleepiness,
      disturbanceTags: (jsonDecode(row.disturbanceTags) as List<dynamic>)
          .cast<String>(),
      note: row.note,
      createdAt: row.createdAt.toLocal(),
      updatedAt: row.updatedAt.toLocal(),
    );
  }

  String _formatSleepDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  DateTime _parseSleepDate(String value) {
    final parts = value.split('-').map(int.parse).toList();
    return DateTime(parts[0], parts[1], parts[2]);
  }
}
