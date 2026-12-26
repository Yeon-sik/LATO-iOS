import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:sleep_journal/data/sleep_database.dart' show SleepAppDatabase;

import 'journal.dart';
import 'pilot_daily_model.dart';
export 'pilot_daily_model.dart';

class PilotDailyStore {
  PilotDailyStore(this.journal);
  final LatoJournal journal;

  static Future<void> createTables(SleepAppDatabase db) async {
    await db.customStatement('''
      CREATE TABLE IF NOT EXISTS pilot_observations (
        id TEXT PRIMARY KEY NOT NULL, metric TEXT NOT NULL CHECK(metric IN ('refreshment','sleepiness')),
        scale_version INTEGER NOT NULL CHECK(scale_version = 1),
        value INTEGER NOT NULL CHECK(value BETWEEN 1 AND 5),
        observed_utc_ms INTEGER NOT NULL, recorded_utc_ms INTEGER NOT NULL,
        updated_utc_ms INTEGER NOT NULL, offset_minutes INTEGER NOT NULL CHECK(offset_minutes BETWEEN -840 AND 840),
        context_type TEXT NOT NULL DEFAULT 'auto' CHECK(context_type IN ('auto','none','manual','watch')),
        context_id TEXT, context_members_json TEXT,
        CHECK((context_type IN ('manual','watch')) = (context_id IS NOT NULL)),
        CHECK((context_type = 'watch') = (context_members_json IS NOT NULL))
      )
    ''');
    // IDs survive source deletion so the user sees an invalidated choice.
    await db.customStatement('''
      CREATE TABLE IF NOT EXISTS pilot_episode_links (
        anchor_id TEXT PRIMARY KEY NOT NULL, member_ids_json TEXT NOT NULL,
        day_key TEXT NOT NULL, session_id TEXT,
        kind TEXT NOT NULL CHECK(kind IN ('main','nap','unclassified'))
      )
    ''');
  }

  static String newId() {
    final random = Random.secure();
    return List.generate(
      16,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  Future<PilotSnapshot> load() => journal.database.transaction(() async {
    final sessions = await journal.sessions.getAll();
    final checkIns = await journal.checkIns.getAll();
    final watchDays = await journal.appleWatch.sleepDays();
    final observations = await journal.database
        .customSelect('SELECT * FROM pilot_observations ORDER BY id')
        .get();
    final choices = await journal.database
        .customSelect('SELECT * FROM pilot_episode_links ORDER BY anchor_id')
        .get();
    DateTime instant(QueryRow row, String name) =>
        DateTime.fromMillisecondsSinceEpoch(row.read<int>(name), isUtc: true);
    return PilotSnapshot(
      sessions: sessions,
      checkIns: checkIns,
      watchDays: watchDays,
      observations: observations
          .map(
            (r) => PilotObservation(
              id: r.read<String>('id'),
              metric: r.read<String>('metric'),
              value: r.read<int>('value'),
              observedAt: instant(r, 'observed_utc_ms'),
              recordedAt: instant(r, 'recorded_utc_ms'),
              offsetMinutes: r.read<int>('offset_minutes'),
              contextType: r.read<String>('context_type'),
              contextId: r.readNullable<String>('context_id'),
              contextMembers:
                  r.readNullable<String>('context_members_json') == null
                  ? null
                  : (jsonDecode(r.read<String>('context_members_json')) as List)
                        .cast<String>()
                        .toSet(),
            ),
          )
          .toList(),
      links: choices
          .map(
            (r) => EpisodeChoice(
              r.read<String>('anchor_id'),
              (jsonDecode(r.read<String>('member_ids_json')) as List)
                  .cast<String>()
                  .toSet(),
              DateTime.parse(r.read<String>('day_key')),
              r.readNullable<String>('session_id'),
              r.read<String>('kind'),
            ),
          )
          .toList(),
    );
  });

  Future<void> add({
    required String id,
    required String metric,
    required int value,
    required DateTime observedAt,
    required DateTime recordedAt,
    required int offsetMinutes,
  }) async {
    if (id.isEmpty ||
        !{'sleepiness', 'refreshment'}.contains(metric) ||
        value < 1 ||
        value > 5 ||
        offsetMinutes.abs() > 840 ||
        observedAt.isAfter(recordedAt)) {
      throw const FormatException('응답의 값과 관찰 시각을 확인해 주세요.');
    }
    final args = [
      id,
      metric,
      value,
      observedAt.millisecondsSinceEpoch,
      recordedAt.millisecondsSinceEpoch,
      recordedAt.millisecondsSinceEpoch,
      offsetMinutes,
    ];
    await journal.database.customStatement('''
      INSERT INTO pilot_observations
        (id,metric,scale_version,value,observed_utc_ms,recorded_utc_ms,updated_utc_ms,offset_minutes)
      VALUES (?,?,1,?,?,?,?,?) ON CONFLICT(id) DO NOTHING
    ''', args);
  }

  Future<void> editValue(String id, int value, DateTime edited) async {
    if (value < 1 || value > 5) throw const FormatException('1~5 중에서 선택해 주세요.');
    final count = await journal.database.customUpdate(
      'UPDATE pilot_observations SET value=?,updated_utc_ms=? WHERE id=?',
      variables: [
        Variable.withInt(value),
        Variable.withInt(edited.millisecondsSinceEpoch),
        Variable.withString(id),
      ],
    );
    if (count != 1) throw StateError('observation_removed');
  }

  Future<void> linkObservation(
    String id,
    String type,
    String? target, {
    PilotEpisode? shownWatch,
  }) => journal.database.transaction(() async {
    final snapshot = await load();
    final watch = type == 'watch'
        ? snapshot.episodes
              .where((e) => e.memberIds.contains(target))
              .firstOrNull
        : null;
    if ((type == 'manual' && snapshot.session(target) == null) ||
        (type == 'watch' &&
            (watch == null ||
                !watch.episode.hasMeasuredSleep ||
                !watch.matchesMembers(shownWatch?.memberIds)))) {
      throw StateError('source_changed');
    }
    if (target == null && type != 'none' && type != 'auto') {
      throw ArgumentError.value(type);
    }
    final count = await journal.database.customUpdate(
      'UPDATE pilot_observations SET context_type=?,context_id=?,context_members_json=?,updated_utc_ms=? WHERE id=?',
      variables: [
        Variable.withString(type),
        Variable<String>(target),
        Variable<String>(
          watch == null ? null : jsonEncode(watch.memberIds.toList()..sort()),
        ),
        Variable.withInt(DateTime.now().millisecondsSinceEpoch),
        Variable.withString(id),
      ],
    );
    if (count != 1) throw StateError('observation_removed');
  });

  Future<void> deleteObservation(String id) => journal.database.customStatement(
    'DELETE FROM pilot_observations WHERE id=?',
    [id],
  );

  Future<void> chooseEpisode(
    PilotEpisode shown, {
    required String? sessionId,
    required String kind,
  }) => journal.database.transaction(() async {
    final snapshot = await load();
    final current = snapshot.episodes
        .where((e) => e.memberIds.contains(shown.anchorId))
        .firstOrNull;
    if (current == null ||
        current.memberIds.length != shown.memberIds.length ||
        !current.memberIds.containsAll(shown.memberIds) ||
        (sessionId != null && snapshot.session(sessionId) == null)) {
      throw StateError('source_changed');
    }
    for (final previous in current.choices) {
      // A rediscovered split can contain a former member without containing
      // the original anchor. Keep the user's choice on the anchored piece.
      final anchorElsewhere =
          !current.memberIds.contains(previous.anchorId) &&
          snapshot.episodes.any((e) => e.memberIds.contains(previous.anchorId));
      if (anchorElsewhere) {
        final remaining =
            previous.memberIds.difference(current.memberIds).toList()..sort();
        await journal.database.customStatement(
          'UPDATE pilot_episode_links SET member_ids_json=? WHERE anchor_id=?',
          [jsonEncode(remaining), previous.anchorId],
        );
        continue;
      }
      await journal.database.customStatement(
        'DELETE FROM pilot_episode_links WHERE anchor_id=?',
        [previous.anchorId],
      );
    }
    final members = current.memberIds.toList()..sort();
    await journal.database.customStatement(
      '''
      INSERT INTO pilot_episode_links (anchor_id,member_ids_json,day_key,session_id,kind)
      VALUES (?,?,?,?,?)
    ''',
      [
        current.anchorId,
        jsonEncode(members),
        pilotDateKey(current.date),
        sessionId,
        kind,
      ],
    );
  });

  Future<void> forgetOrphan(String anchorId) =>
      journal.database.transaction(() async {
        if (!(await load()).orphanLinks.any(
          (link) => link.anchorId == anchorId,
        )) {
          throw StateError('source_changed');
        }
        await journal.database.customStatement(
          'DELETE FROM pilot_episode_links WHERE anchor_id=?',
          [anchorId],
        );
      });
}
