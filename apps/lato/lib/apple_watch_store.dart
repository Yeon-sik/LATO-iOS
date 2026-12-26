import 'dart:convert';
import 'dart:io' show Platform;

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:sleep_journal/data/sleep_database.dart';

import 'apple_watch_daily.dart';
import 'apple_watch_sleep.dart';
import 'health_connect_sleep_source.dart';
import 'watch_sleep_source.dart';

typedef WatchImportStatus = ({
  bool connected,
  DateTime? lastSuccess,
  String? lastResult,
});

class AppleWatchStore {
  AppleWatchStore(this.db, {this.onDayChanged, WatchSleepSource? source})
    : _source =
          source ??
          (Platform.isAndroid
              ? const HealthConnectWatchSleepSource()
              : const HealthKitWatchSleepSource());
  final SleepAppDatabase db;
  final WatchSleepSource _source;
  final Future<void> Function(String utcDay)? onDayChanged;
  static const entityType = 'apple_watch_sleep_day';
  static const initialHistory = Duration(days: 30);
  Future<int>? _activeImport;
  bool _activeIsExplicit = false;
  final _changes = ValueNotifier<int>(0);
  ValueListenable<int> get changes => _changes;
  bool _disposed = false;
  void dispose() {
    _disposed = true;
    _changes.dispose();
  }

  void _changed() {
    if (!_disposed) _changes.value++;
  }

  static Future<void> createLegacyTables(SleepAppDatabase db) async {
    await db.customStatement('''
      CREATE TABLE apple_watch_sleep_samples (
        id TEXT PRIMARY KEY NOT NULL, utc_day TEXT NOT NULL,
        start_ms INTEGER, end_ms INTEGER, stage_value INTEGER,
        CHECK ((stage_value IS NULL AND start_ms IS NULL AND end_ms IS NULL) OR
               (stage_value IS NOT NULL AND start_ms IS NOT NULL AND end_ms > start_ms AND end_ms IS NOT NULL))
      )
    ''');
    await db.customStatement(
      'CREATE INDEX watch_sleep_day ON apple_watch_sleep_samples(utc_day, start_ms)',
    );
    await db.customStatement('''
      CREATE TABLE apple_watch_import_state (
        id INTEGER PRIMARY KEY CHECK (id = 1), since_ms INTEGER NOT NULL, anchor TEXT NOT NULL
      )
    ''');
  }

  static Future<void> addPilotSchema(SleepAppDatabase db) async {
    await db.customStatement(
      'ALTER TABLE apple_watch_sleep_samples ADD COLUMN metadata_json TEXT',
    );
    // A prior import is not permission to enable automatic foreground refresh.
    await db.customStatement('''
      CREATE TABLE apple_watch_connection (
        id INTEGER PRIMARY KEY CHECK (id = 1),
        generation INTEGER NOT NULL DEFAULT 0, connected INTEGER NOT NULL DEFAULT 0,
        last_success_ms INTEGER, last_result TEXT
      )
    ''');
    await db.customStatement(
      'INSERT INTO apple_watch_connection (id) VALUES (1)',
    );
  }

  Future<WatchImportStatus> status() async {
    final row = await db
        .customSelect('SELECT * FROM apple_watch_connection WHERE id = 1')
        .getSingle();
    final stamp = row.readNullable<int>('last_success_ms');
    return (
      connected: row.read<int>('connected') == 1,
      lastSuccess: stamp == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(stamp, isUtc: true),
      lastResult: row.readNullable<String>('last_result'),
    );
  }

  /// Only an explicit user action may launch a system permission sheet.
  Future<int> importSleep() => _start(explicit: true);
  Future<int> refreshIfConnected() => _start(explicit: false);

  Future<int> _start({required bool explicit}) {
    final running = _activeImport;
    if (running != null && (!explicit || _activeIsExplicit)) return running;
    _activeIsExplicit = explicit;
    late final Future<int> result;
    final next = running == null
        ? _import(explicit: explicit)
        : _connectAfter(running);
    result = next.whenComplete(() {
      if (identical(_activeImport, result)) _activeImport = null;
    });
    _activeImport = result;
    return result;
  }

  Future<int> _connectAfter(Future<int> refresh) async {
    final original = await db
        .customSelect(
          'SELECT generation FROM apple_watch_connection WHERE id = 1',
        )
        .getSingle();
    try {
      await refresh;
    } catch (_) {
      // The explicit permission/retry action still runs if the silent read failed.
    }
    return _import(
      explicit: true,
      expectedGeneration: original.read<int>('generation'),
    );
  }

  /// Keep the revision change in the same transaction as deleting local copies.
  Future<void> disconnectAndClear({
    Future<void> Function()? clearJournal,
  }) async {
    await db.transaction(() async {
      await disconnect();
      await db.customStatement('DELETE FROM apple_watch_import_state');
      await db.customStatement('DELETE FROM apple_watch_sleep_samples');
      await (db.delete(
        db.githubSyncJobs,
      )..where((job) => job.entityType.equals(entityType))).go();
      await db.customStatement(
        'UPDATE apple_watch_connection SET last_success_ms = NULL, last_result = NULL WHERE id = 1',
      );
      await clearJournal?.call();
    });
    // Listeners must see the committed journal, including the remaining source tables.
    _changed();
  }

  Future<void> disconnect() async {
    await db.customStatement(
      'UPDATE apple_watch_connection SET generation = generation + 1, connected = 0 WHERE id = 1',
    );
    _activeImport = null;
  }

  Future<void> removeLocalSample(String id) async {
    final removed = await db.transaction(() async {
      final date = await _activeSampleDay(id);
      if (date == null) return false;
      await db.customStatement(
        "UPDATE apple_watch_sleep_samples SET start_ms = NULL, end_ms = NULL, utc_day = '', stage_value = NULL, metadata_json = NULL WHERE id = ?",
        [id],
      );
      if (id.startsWith('hc:')) return true;
      // Replace any reviewed snapshot that still contains the excluded sample.
      final invalidated =
          await (db.delete(db.githubSyncJobs)..where(
                (job) =>
                    job.entityType.equals(entityType) &
                    job.entityId.equals(date),
              ))
              .go();
      if (invalidated > 0 && (await _rowsForDay(date)).isNotEmpty) {
        await _enqueueDay(date);
      }
      return true;
    });
    if (removed) _changed();
  }

  Future<int> _import({required bool explicit, int? expectedGeneration}) async {
    final generation = await db.transaction(() async {
      if (explicit) {
        if (expectedGeneration == null) {
          await db.customStatement(
            'UPDATE apple_watch_connection SET connected = 1 WHERE id = 1',
          );
        } else {
          final enabled = await db.customUpdate(
            'UPDATE apple_watch_connection SET connected = 1 WHERE id = 1 AND generation = ?',
            variables: [Variable(expectedGeneration)],
          );
          if (enabled == 0) return null;
        }
      }
      final row = await db
          .customSelect(
            'SELECT generation FROM apple_watch_connection WHERE id = 1 AND connected = 1',
          )
          .getSingleOrNull();
      return row?.read<int>('generation');
    });
    if (generation == null) return 0;
    try {
      if (explicit) {
        await _source.authorize();
      }
      final state = await db
          .customSelect('SELECT since_ms, anchor FROM apple_watch_import_state')
          .getSingleOrNull();
      final recentWindow = DateTime.now()
          .subtract(initialHistory)
          .millisecondsSinceEpoch;
      var since = state?.read<int>('since_ms') ?? recentWindow;
      var anchor = state?.read<String>('anchor');
      var expectedCursor = anchor;
      var reset = false;
      var changed = 0;
      while (await _current(generation)) {
        late final WatchSleepPage page;
        try {
          page = await _source.read(since, anchor);
        } on InvalidWatchSleepAnchor catch (error, stack) {
          if (reset || anchor == null) {
            Error.throwWithStackTrace(error.cause ?? error, stack);
          }
          // Old versions could store an all-time cursor. Do not silently rescan
          // the entire history after a Health store replacement or restore.
          if (since < recentWindow) since = recentWindow;
          reset = true;
          anchor = null;
          continue;
        }
        // Filtered pages may contain no samples but must still make progress.
        if (page.hasEvents && (page.anchor.isEmpty || page.anchor == anchor)) {
          throw const FormatException('Watch sleep anchor did not advance');
        }
        final count = await db.transaction(() async {
          // Recheck after native reads. A purge in another store or screen wins.
          if (!await _current(generation)) return null;
          final saved = await db
              .customSelect(
                'SELECT anchor FROM apple_watch_import_state WHERE id = 1',
              )
              .getSingleOrNull();
          if (saved?.read<String>('anchor') != expectedCursor) return null;
          if (!page.hasEvents) {
            if (page.checkpoint) {
              await _saveAnchor(since, page.anchor);
            } else if (reset && anchor == null) {
              await db.customStatement('DELETE FROM apple_watch_import_state');
            }
            final cache = await db
                .customSelect(
                  'SELECT 1 AS present FROM apple_watch_sleep_samples WHERE stage_value IS NOT NULL LIMIT 1',
                )
                .getSingleOrNull();
            await db.customStatement(
              'UPDATE apple_watch_connection SET last_success_ms = ?, last_result = ? WHERE id = 1',
              [
                DateTime.now().millisecondsSinceEpoch,
                cache == null ? 'empty' : 'current',
              ],
            );
            return 0;
          }
          var affected = await _removeSupersededStages(page);
          final changedDays = <String>{};
          for (final sample in page.samples) {
            final written = await _insert(sample);
            affected += written;
            if (written > 0 && !sample.isHealthConnect) {
              changedDays.add(sample.utcDay);
            }
          }
          for (final id in page.deleted) {
            final date = await _activeSampleDay(id);
            if (date == null) continue;
            // Retain the UUID and UTC file date so a reviewed push can remove it.
            await db.customStatement(
              'UPDATE apple_watch_sleep_samples SET start_ms = NULL, end_ms = NULL, stage_value = NULL, metadata_json = NULL WHERE id = ?',
              [id],
            );
            affected++;
            changedDays.add(date);
          }
          for (final day in changedDays) {
            await _enqueueDay(day);
          }
          await _saveAnchor(since, page.anchor);
          return affected;
        });
        if (count == null) return 0;
        changed += count;
        if (count > 0) _changed();
        if (!page.hasEvents) {
          _changed();
          break;
        }
        anchor = page.anchor;
        expectedCursor = page.anchor;
      }
      return changed;
    } catch (error) {
      final unavailable =
          _source is HealthConnectWatchSleepSource &&
          error is PlatformException &&
          (error.code == 'health_authorization' ||
              error.code == 'health_unavailable');
      await db.customStatement(
        "UPDATE apple_watch_connection SET last_result = 'error', connected = ? WHERE generation = ? AND connected = 1",
        [unavailable ? 0 : 1, generation],
      );
      _changed();
      rethrow;
    }
  }

  Future<void> _saveAnchor(int since, String anchor) => db.customStatement(
    'INSERT OR REPLACE INTO apple_watch_import_state (id, since_ms, anchor) VALUES (1, ?, ?)',
    [since, anchor],
  );

  Future<int> _removeSupersededStages(WatchSleepPage page) async {
    if (page.replacedRecords.isEmpty) return 0;
    final current = page.samples.map((sample) => sample.id).toSet();
    var changed = 0;
    for (final record in page.replacedRecords) {
      final prefix = HealthConnectWatchSleepSource.prefix(record);
      // Only live rows can be replaced. User-hidden IDs must survive replays.
      final rows = await db
          .customSelect(
            'SELECT id FROM apple_watch_sleep_samples WHERE id GLOB ? AND stage_value IS NOT NULL',
            variables: [Variable('$prefix*')],
          )
          .get();
      for (final row in rows) {
        final id = row.read<String>('id');
        if (current.contains(id)) continue;
        changed += await db.customUpdate(
          'DELETE FROM apple_watch_sleep_samples WHERE id = ? AND stage_value IS NOT NULL',
          variables: [Variable(id)],
        );
      }
    }
    return changed;
  }

  Future<bool> _current(int generation) async =>
      await db
          .customSelect(
            'SELECT 1 AS present FROM apple_watch_connection WHERE connected = 1 AND generation = ?',
            variables: [Variable(generation)],
          )
          .getSingleOrNull() !=
      null;

  Future<String?> _activeSampleDay(String id) async =>
      (await db
              .customSelect(
                'SELECT utc_day FROM apple_watch_sleep_samples WHERE id = ? AND stage_value IS NOT NULL',
                variables: [Variable(id)],
              )
              .getSingleOrNull())
          ?.read<String>('utc_day');

  Future<void> _enqueueDay(String date) async {
    await onDayChanged?.call(date);
  }

  Future<int> _insert(WatchSleepSample sample) => db.customUpdate(
    '''
    INSERT INTO apple_watch_sleep_samples (id, utc_day, start_ms, end_ms, stage_value, metadata_json)
    VALUES (?, ?, ?, ?, ?, ?)
    ON CONFLICT(id) DO UPDATE SET
      utc_day = excluded.utc_day, start_ms = excluded.start_ms, end_ms = excluded.end_ms,
      stage_value = excluded.stage_value, metadata_json = excluded.metadata_json
      WHERE apple_watch_sleep_samples.stage_value IS NOT NULL AND (
        apple_watch_sleep_samples.metadata_json IS NULL OR
        (excluded.id GLOB 'hc:*' AND (
          apple_watch_sleep_samples.end_ms != excluded.end_ms OR
          apple_watch_sleep_samples.stage_value != excluded.stage_value OR
          apple_watch_sleep_samples.metadata_json != excluded.metadata_json
        ))
      )
    ''',
    variables: [
      Variable(sample.id),
      Variable(sample.utcDay),
      Variable(sample.start.millisecondsSinceEpoch),
      Variable(sample.end.millisecondsSinceEpoch),
      Variable(sample.value),
      Variable(jsonEncode(sample.metadata)),
    ],
  );

  static WatchSleepSample _sample(QueryRow row) {
    final raw = row.readNullable<String>('metadata_json');
    return WatchSleepSample(
      row.read<String>('id'),
      DateTime.fromMillisecondsSinceEpoch(
        row.read<int>('start_ms'),
        isUtc: true,
      ),
      DateTime.fromMillisecondsSinceEpoch(row.read<int>('end_ms'), isUtc: true),
      row.read<int>('stage_value'),
      metadata: raw == null
          ? const {}
          : jsonDecode(raw) as Map<String, dynamic>,
    );
  }

  Future<List<WatchSleepDay>> sleepDays() async {
    final rows = await db.customSelect('''
      SELECT * FROM apple_watch_sleep_samples WHERE stage_value IS NOT NULL
      ORDER BY start_ms, id
    ''').get();
    return groupWatchSleepByWakeDate(rows.map(_sample));
  }

  Future<List<QueryRow>> _rowsForDay(String date) => db
      .customSelect(
        "SELECT * FROM apple_watch_sleep_samples WHERE utc_day = ? AND id NOT GLOB 'hc:*' ORDER BY start_ms, id",
        variables: [Variable(date)],
      )
      .get();

  Future<({List<WatchSleepSample> samples, List<String> deleted})> day(
    String date,
  ) async {
    final rows = await _rowsForDay(date);
    final samples = <WatchSleepSample>[];
    final deleted = <String>[];
    for (final row in rows) {
      if (row.readNullable<int>('stage_value') == null) {
        deleted.add(row.read<String>('id'));
      } else {
        samples.add(_sample(row));
      }
    }
    return (samples: samples, deleted: deleted);
  }
}
