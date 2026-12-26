part of 'pilot_controls.dart';

typedef _Row = Map<String, Object?>;

/// Only the local schema supplies SQL identifiers. There is no replace path:
/// an occupied target, duplicate key or bad relationship aborts the transaction.
class _JournalRestore {
  _JournalRestore(this.db);
  final LatoDatabase db;

  static Never _invalid() => throw const FormatException('Invalid Lato backup');

  Future<void> restore(String text) async {
    if (text.length > PilotControls.maxRestoreBytes ||
        utf8.encode(text).length > PilotControls.maxRestoreBytes) {
      _invalid();
    }
    try {
      final file = jsonDecode(text) as _Row;
      if (file['format'] != 'lato.journal' ||
          file['version'] is! int ||
          file['version'] != 1) {
        _invalid();
      }
      final records = file['records'] as _Row;
      if (records.entries.any(
        (e) => !PilotControls._sources.containsKey(e.key) || e.value is! List,
      )) {
        _invalid();
      }
      JournalBackup.validateCounts(file, records);
      await db.transaction(() async {
        await _requireEmpty();
        var count = 0;
        for (final table in PilotControls._journalTables.keys) {
          // Earlier v1 backups predate source choices and sleep supplements.
          if ((table == SleepEvidenceStore.table ||
                  table == SleepSupplementStore.table) &&
              !records.containsKey(table)) {
            continue;
          }
          final rows = (records[table] as List).cast<_Row>();
          if (rows.isEmpty) continue;
          await _insertRows(table, rows);
          count += rows.length;
        }
        count += await _restorePlan(records);
        if (count == 0) _invalid();
      });
    } on SqliteException catch (error) {
      // SQLITE_CONSTRAINT on imported data. Keep disk, lock and I/O errors distinct.
      if (error.resultCode != 19) rethrow;
      _invalid();
    } on TypeError {
      _invalid();
    } on ArgumentError {
      _invalid();
    } on FormatException {
      // Do not surface a JSON excerpt containing health information.
      _invalid();
    }
  }

  Future<void> _requireEmpty() async {
    final checks = [
      for (final table in [
        ...PilotControls._journalTables.keys,
        'github_sync_jobs',
        'apple_watch_import_state',
        'pilot_usage',
      ])
        'EXISTS (SELECT 1 FROM $table)',
      'EXISTS (SELECT 1 FROM apple_watch_connection WHERE connected != 0)',
      'EXISTS (SELECT 1 FROM pilot_settings WHERE key = ? OR key GLOB ?)',
    ];
    final row = await db
        .customSelect(
          'SELECT ${checks.join(' OR ')} AS occupied',
          variables: [
            Variable(SleepPlanStore.planKey),
            Variable('${SleepPlanStore.completionPrefix}*'),
          ],
        )
        .getSingle();
    if (row.read<int>('occupied') != 0) {
      throw JournalOccupied();
    }
  }

  Future<void> _insertRows(String table, List<_Row> rows) async {
    final columns = await db.customSelect('PRAGMA table_info($table)').get();
    final names = columns.map((c) => c.read<String>('name')).toList();
    final fields = names.map(PilotControls._exportField).toList();
    final allowed = {
      ...fields,
      if (const {
        'apple_watch_sleep_samples',
        'pilot_observations',
        'sleep_sessions',
        'sleep_check_ins',
      }.contains(table))
        'time_zone_source',
      if (table == 'apple_watch_sleep_samples') 'interpreted_stage',
    };
    final markers = List.filled(names.length, '?').join(',');
    final sql = 'INSERT INTO $table (${names.join(',')}) VALUES ($markers)';
    await db.batch((batch) {
      for (final row in rows) {
        if (!row.keys.every(allowed.contains) ||
            !fields.every(row.containsKey)) {
          _invalid();
        }
        _validate(table, row);
        batch.customStatement(
          sql,
          [
            for (var i = 0; i < columns.length; i++)
              _value(names[i], columns[i].read<String>('type'), row[fields[i]]),
          ],
          [TableUpdate(table)],
        );
      }
    });
  }

  static Object? _value(String key, String type, Object? value) {
    if (value == null) return null;
    if (PilotControls._exportField(key) != key) {
      final date = _utc(value);
      if (date.microsecond != 0) _invalid();
      if (key.endsWith('_ms')) return date.millisecondsSinceEpoch;
      if (date.millisecond != 0) _invalid();
      return date.millisecondsSinceEpoch ~/ 1000;
    }
    if (key.endsWith('_json') || key == 'disturbance_tags') {
      return jsonEncode(value);
    }
    if (key.endsWith('_date') ||
        key == 'utc_day' ||
        key == 'day_key' ||
        key == 'week_start') {
      final date = DateTime.tryParse('${value}T00:00:00Z');
      if (date == null ||
          date.toIso8601String().substring(0, 10) != value ||
          (key == 'week_start' && date.weekday != DateTime.monday)) {
        _invalid();
      }
    }
    if (key.endsWith('_utc')) _utc(value);
    if ((key == 'id' || key.endsWith('_id')) &&
        (value as String).trim().isEmpty) {
      _invalid();
    }
    return switch (type) {
      'INTEGER' || 'INT' => value as int,
      'REAL' when value is num && value.isFinite => value.toDouble(),
      'TEXT' => value as String,
      _ => _invalid(),
    };
  }

  static DateTime _utc(Object? value) {
    final date = DateTime.tryParse(value as String);
    if (date == null || !date.isUtc || date.toIso8601String() != value) {
      _invalid();
    }
    return date;
  }

  static void _validate(String table, _Row row) {
    switch (table) {
      case SleepSupplementStore.table:
        if (SleepSupplement.fromRow(row).isEmpty) _invalid();
      case 'sleep_sessions':
        const SleepAwakeningJsonMapper().fromJson(row['awakenings_json']);
        if ((row['disturbance_tags'] as List).any((tag) => tag is! String)) {
          _invalid();
        }
      case 'sleep_check_ins':
        SleepCheckInType.parse(row['type'] as String);
      case 'sleep_entry_drafts':
        final draft = SleepEntryDraft.fromJson(row['payload_json'] as _Row);
        if (row['id'] != SleepEntryDraftRepository.currentId ||
            draft.sessionId.trim().isEmpty) {
          _invalid();
        }
        // Trigger lazy type checks on imported disturbance tags.
        for (final tag in draft.disturbanceTags) {
          if (tag.isEmpty) _invalid();
        }
      case 'apple_watch_sleep_samples':
        if (row['stage_value'] == null ||
            row['utc_day'] !=
                _utc(row['start_utc']).toIso8601String().substring(0, 10)) {
          _invalid();
        }
        final metadata =
            row['metadata_json'] as _Row? ?? const <String, Object?>{};
        for (final entry in metadata.entries) {
          final value = entry.value;
          if (entry.key.endsWith('OffsetMinutes')) {
            if (value is! int || value.abs() > 840) _invalid();
          } else if (value is! String) {
            _invalid();
          }
        }
      case 'pilot_episode_links':
      case 'pilot_observations':
        // These choices can intentionally outlive a deleted source.
        final ids = row['member_ids_json'] ?? row['context_members_json'];
        if (ids != null &&
            (ids as List).any((id) => id is! String || id.isEmpty)) {
          _invalid();
        }
    }
  }

  Future<int> _restorePlan(_Row records) async {
    final plans = records[SleepPlanStore.exportPlanKey] as List? ?? const [];
    final checks =
        records[SleepPlanStore.exportCompletionsKey] as List? ?? const [];
    if (plans.length > 1) _invalid();
    if (plans.isNotEmpty) {
      final plan = SleepPlan.fromJson(plans.single as _Row);
      await SleepPlanStore(db).save(plan);
    }
    // A saved check retains its title even if a later plan removed that item.
    for (final check in checks.cast<_Row>()) {
      final date = _value('wake_date', 'TEXT', check['wake_date']);
      final id = check['routine_id'] as String;
      if (date == null ||
          id.trim().isEmpty ||
          (check['title'] as String).trim().isEmpty ||
          (check.containsKey('done') && check['done'] is! bool) ||
          !check.keys.every(
            const {'wake_date', 'routine_id', 'title', 'done'}.contains,
          )) {
        _invalid();
      }
      await db.customStatement(
        'INSERT INTO pilot_settings(key,value) VALUES (?,?)',
        ['${SleepPlanStore.completionPrefix}$date/$id', jsonEncode(check)],
      );
    }
    return plans.length + checks.length;
  }
}
