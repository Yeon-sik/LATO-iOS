import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart' show SqliteException;
import 'package:health_sleep/data/sleep_awakening_json_mapper.dart';
import 'package:health_sleep/domain/sleep_check_in.dart';
import 'package:sleep_journal/data/sleep_entry_draft.dart';

import 'apple_watch_sleep.dart';
import 'journal.dart';
import 'journal_backup.dart';
import 'pilot_daily.dart';
import 'pilot_week.dart';
import 'sleep_evidence_store.dart';
import 'sleep_plan.dart';
import 'sleep_plan_store.dart';
import 'sleep_supplement.dart';

part 'journal_restore.dart';

enum PilotFile { csv, json, usage }

enum LatoAppearance { system, light, dark }

class PilotControls {
  PilotControls(this.journal);
  final LatoJournal journal;
  LatoDatabase get db => journal.database;
  static const _appearanceKey = 'appearance';

  static Future<void> createTables(GeneratedDatabase db) async {
    await db.customStatement(
      'CREATE TABLE pilot_settings (key TEXT PRIMARY KEY, value TEXT NOT NULL)',
    );
    await _createUsage(db);
  }

  static Future<void> _createUsage(GeneratedDatabase db) =>
      db.customStatement('''CREATE TABLE pilot_usage (
      day_number INTEGER NOT NULL, event TEXT NOT NULL, elapsed_ms INTEGER,
      CHECK(event IN ('review_open','evidence_open','decision_save','quick_save',
                      'wake_start','wake_saved'))
    )''');

  // Called in the same transaction as the schema version change. Only the
  // optional, anonymous usage table has a new constraint.
  static Future<void> upgradeUsage(GeneratedDatabase db) async {
    await db.customStatement(
      'ALTER TABLE pilot_usage RENAME TO pilot_usage_v6',
    );
    await _createUsage(db);
    await db.customStatement('''
      INSERT INTO pilot_usage(day_number,event,elapsed_ms)
      SELECT day_number,event,elapsed_ms FROM pilot_usage_v6 ORDER BY rowid
    ''');
    await db.customStatement('DROP TABLE pilot_usage_v6');
  }

  Future<String?> _setting(String key) async =>
      (await db
              .customSelect(
                'SELECT value FROM pilot_settings WHERE key = ?',
                variables: [Variable(key)],
              )
              .getSingleOrNull())
          ?.read<String>('value');

  Future<void> _set(String key, String value) => db.customStatement(
    'INSERT OR REPLACE INTO pilot_settings(key,value) VALUES (?,?)',
    [key, value],
  );

  Future<bool> get started async => await _setting('started') == '1';
  Future<void> start() => _set('started', '1');

  Future<LatoAppearance> get appearance async =>
      switch (await _setting(_appearanceKey)) {
        'light' => LatoAppearance.light,
        'dark' => LatoAppearance.dark,
        _ => LatoAppearance.system,
      };

  Future<void> setAppearance(LatoAppearance appearance) =>
      _set(_appearanceKey, appearance.name);

  Future<bool> get usageEnabled async => await _setting('usage_start') != null;
  DateTime _civil(DateTime d) => DateTime.utc(d.year, d.month, d.day);

  Future<void> setUsage(bool enabled) => db.transaction(() async {
    if (enabled) {
      if (!await usageEnabled) {
        await _set('usage_start', _civil(DateTime.now()).toIso8601String());
      }
    } else {
      await db.customStatement(
        "DELETE FROM pilot_settings WHERE key='usage_start'",
      );
      await db.customStatement('DELETE FROM pilot_usage');
    }
  });

  Future<void> record(String event, {Duration? elapsed}) async {
    // Optional instrumentation must never turn a successful health write into a failure.
    try {
      await db.transaction(() async {
        final start = await _setting('usage_start');
        if (start == null) return;
        final day =
            _civil(DateTime.now()).difference(DateTime.parse(start)).inDays + 1;
        if (day < 1) return;
        await db.customStatement('INSERT INTO pilot_usage VALUES (?,?,?)', [
          day,
          event,
          event == 'quick_save' || event == 'wake_saved'
              ? elapsed?.inMilliseconds
              : null,
        ]);
      });
    } on Exception {
      return;
    }
  }

  Future<void> eraseAll() => journal.appleWatch.disconnectAndClear(
    clearJournal: () async {
      for (final table in [
        'pilot_observations',
        'pilot_episode_links',
        'pilot_week_notes',
        'pilot_usage',
        SleepEvidenceStore.table,
        SleepSupplementStore.table,
      ]) {
        await db.customStatement('DELETE FROM $table');
      }
      await db.customStatement('DELETE FROM pilot_settings WHERE key != ?', [
        _appearanceKey,
      ]);
      await db.delete(db.githubSyncJobs).go();
      await db.delete(db.sleepCheckIns).go();
      await db.delete(db.sleepEntryDrafts).go();
      await db.delete(db.sleepSessions).go();
      // The onboarding preference is not a health record. Keep manual mode usable.
      await start();
    },
  );

  // Parent rows precede children. No connection, credentials or outbox here.
  static const _journalTables = {
    'sleep_sessions': '내 수면 일지',
    'sleep_check_ins': '일지 체감',
    'sleep_entry_drafts': '작성 중인 일지',
    'apple_watch_sleep_samples': '건강 앱에서 읽은 원본',
    'pilot_observations': '빠른 체감',
    'pilot_episode_links': '사용자가 선택한 연결',
    'pilot_week_notes': '주간 결정과 메모',
    SleepEvidenceStore.table: '대표 수면량 출처 선택',
    SleepSupplementStore.table: '본수면 추가 기록',
  };
  static const _sources = {
    ..._journalTables,
    SleepPlanStore.exportPlanKey: '수면 목표와 루틴 설정',
    SleepPlanStore.exportCompletionsKey: '루틴 완료 기록',
    'resolved_links': '현재 연결 결과',
  };

  static const maxRestoreBytes = JournalBackup.maxBytes;

  /// Restore a complete JSON export into an empty journal, never merge.
  Future<void> restoreRecords(String jsonText) =>
      _JournalRestore(db).restore(jsonText);

  Future<Map<String, Object?>> exportRecords() => db.transaction(() async {
    final now = DateTime.now();
    final records = <String, List<Map<String, Object?>>>{};
    for (final table in _journalTables.keys) {
      final live = table == 'apple_watch_sleep_samples'
          ? ' WHERE stage_value IS NOT NULL'
          : '';
      final rows = await db
          .customSelect('SELECT * FROM $table$live ORDER BY rowid')
          .get();
      records[table] = rows.map((row) => _exportRow(table, row.data)).toList();
    }
    records['resolved_links'] = (await PilotDailyStore(
      journal,
    ).load()).exportLinks();
    records.addAll(await SleepPlanStore(db).exportRecords());
    return <String, Object?>{
      'format': 'lato.journal',
      'version': 1,
      'exported_at_utc': now.toUtc().toIso8601String(),
      'export_local_date': pilotDateKey(now),
      'export_offset_minutes': now.timeZoneOffset.inMinutes,
      'review_definition': {
        'version': reviewVersion,
        'week_start': 'Monday',
        'future_days': 'excluded',
        'minimum_days_for_median': minimumSummaryDays,
        'wake_target_minutes': reviewWakeTarget.inMinutes,
        'tolerance_minutes': reviewWakeTolerance.inMinutes,
        'metrics': {
          for (final metric in ReviewMetric.values)
            metric.name: {
              'unit': metric.unit,
              'label': metric.label,
              'rule': metric.rule,
            },
        },
      },
      'field_guide': {
        'dates': 'Stored civil date, or UTC if marked UTC. Legacy local offset may be unknown.',
        'times': 'ISO 8601 UTC for epoch fields. Nested draft values preserve their original representation.',
        'null': 'Unknown or not recorded',
        'minutes': 'Duration in minutes',
        'sleepiness_refreshment_fatigue': '1–5; KSS uses its own 1–9 scale',
        'stage_value': 'HealthKit sleep code or equivalent Health Connect stage. Health Connect metadata retains the original stage.',
        'offset_minutes': 'Minutes east of UTC. Quick entry captures the device offset at observation. Watch offsets come from source metadata. Legacy journal offsets are unknown.',
        'sources': _sources,
      },
      'row_counts': {
        for (final entry in records.entries) entry.key: entry.value.length,
      },
      'records': records,
    };
  });

  static String _exportField(String key) {
    if (key.endsWith('_at')) return '${key}_utc';
    if (!key.endsWith('_ms') || key.contains('elapsed')) return key;
    final base = key.substring(0, key.length - 3);
    return base.endsWith('_utc') ? base : '${base}_utc';
  }

  static Map<String, Object?> _exportRow(
    String table,
    Map<String, Object?> row,
  ) {
    final result = <String, Object?>{};
    for (final entry in row.entries) {
      final key = entry.key;
      final value = entry.value;
      final field = _exportField(key);
      if (field != key) {
        final isMillis = key.endsWith('_ms');
        result[field] = value is int
            ? DateTime.fromMillisecondsSinceEpoch(
                value * (isMillis ? 1 : 1000),
                isUtc: true,
              ).toIso8601String()
            : value;
      } else if (value is String &&
          (key.endsWith('_json') || key == 'disturbance_tags')) {
        result[key] = jsonDecode(value);
      } else {
        result[key] = value;
      }
    }
    if (table == 'apple_watch_sleep_samples') {
      result['interpreted_stage'] = WatchSleepStage.fromHealthKit(
        row['stage_value']! as int,
      ).key;
      final metadata = result['metadata_json'] as Map?;
      if (metadata?['transport'] == 'health_connect') {
        result['time_zone_source'] = metadata?['startOffsetMinutes'] != null ||
                metadata?['endOffsetMinutes'] != null
            ? 'health_connect_offset'
            : 'unknown';
      } else {
        result['time_zone_source'] = metadata?['timeZone'] == null
            ? 'unknown'
            : 'healthkit_metadata';
      }
    } else if (table == 'pilot_observations') {
      result['time_zone_source'] = 'device_offset_at_observation';
    } else if (table == 'sleep_sessions' || table == 'sleep_check_ins') {
      result['time_zone_source'] = 'unknown';
    }
    return result;
  }

  Future<Map<String, Object?>> exportUsage() => db.transaction(() async {
    if (!await usageEnabled) throw StateError('Usage collection is disabled');
    final rows = await db
        .customSelect(
          'SELECT day_number,event,elapsed_ms FROM pilot_usage ORDER BY rowid',
        )
        .get();
    return {
      'format': 'lato.usage',
      'version': 1,
      'events': [for (final r in rows) r.data],
    };
  });

  static String csv(Map<String, Object?> document) {
    final records =
        document['records']! as Map<String, List<Map<String, Object?>>>;
    String cell(String s) {
      // Spreadsheet programs can treat leading whitespace followed by an operator as a formula.
      final dangerous = RegExp(r'^[\s\uFEFF]*[=+@\-]|^[\t\r\n]').hasMatch(s);
      final safe = dangerous ? "'$s" : s;
      return '"${safe.replaceAll('"', '""')}"';
    }

    final lines = [
      <String>['출처', '원본 ID', '항목', '단위·척도', '값'],
    ];
    for (final group in records.entries) {
      for (final row in group.value) {
        final id =
            row['id'] ??
            row['anchor_id'] ??
            row['week_start'] ??
            row['episode_id'] ??
            row['wake_date'] ??
            '';
        for (final field in row.entries) {
          final value = field.value;
          lines.add([
            _sources[group.key]!,
            id.toString(),
            field.key,
            _unit(group.key, field.key),
            value == null
                ? '미기록'
                : value is String
                ? value
                : jsonEncode(value),
          ]);
        }
      }
    }
    return '\uFEFF${lines.map((line) => line.map(cell).join(',')).join('\r\n')}\r\n';
  }

  static String _unit(String table, String field) {
    if (field.endsWith('_utc')) return 'UTC';
    if (field.contains('minutes')) return '분';
    if (field == 'melatonin_mg') return 'mg';
    if (field == 'kss') return 'KSS 1–9';
    if (field == 'value' && table == 'pilot_observations') return '1–5';
    if (const {
      'sleepiness',
      'fatigue',
      'mental_clarity',
      'physical_fatigue',
      'muscle_soreness',
      'refreshment',
      'subjective_sleep_quality',
      'morning_sleepiness',
      'morning_refreshment',
    }.contains(field)) {
      return '1–5';
    }
    return '';
  }

  Future<bool> saveFile(
    PilotFile format, {
    Future<bool> Function()? confirmArchive,
  }) async {
    final document = format == PilotFile.usage
        ? await exportUsage()
        : await exportRecords();
    final bytes = switch (format) {
      PilotFile.json => JournalBackup.encode(document),
      PilotFile.csv => utf8.encode(csv(document)),
      PilotFile.usage => utf8.encode(
        const JsonEncoder.withIndent('  ').convert(document),
      ),
    };
    final archive = format == PilotFile.json && bytes.length > maxRestoreBytes;
    if (archive && (confirmArchive == null || !await confirmArchive())) {
      return false;
    }
    final name = switch (format) {
      PilotFile.csv => 'Lato-records.csv',
      PilotFile.json => archive ? 'Lato-archive.json' : 'Lato-records.json',
      PilotFile.usage => 'Lato-usage.json',
    };
    return await JournalBackup.channel.invokeMethod<bool>('saveExport', {
          'name': name,
          'bytes': bytes,
        }) ??
        false;
  }
}
