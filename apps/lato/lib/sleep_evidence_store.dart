import 'package:flutter/foundation.dart';
import 'package:sleep_journal/data/sleep_database.dart' show SleepAppDatabase;

import 'journal.dart';
import 'pilot_daily.dart';
import 'sleep_evidence.dart';

class SleepEvidenceStore {
  SleepEvidenceStore(this.journal);

  final LatoJournal journal;
  static const table = 'lato_sleep_source_choices';

  static Future<void> createTable(SleepAppDatabase db) => db.customStatement('''
    CREATE TABLE $table (
      wake_date TEXT PRIMARY KEY NOT NULL,
      source TEXT NOT NULL CHECK(source IN ('watch','diary')),
      record_id TEXT NOT NULL CHECK(length(record_id) > 0)
    )
  ''');

  Future<SleepEvidenceSnapshot> load({DateTime? now}) =>
      journal.database.transaction(() async {
        final records = await PilotDailyStore(journal).load();
        final rows = await journal.database
            .customSelect('SELECT * FROM $table')
            .get();
        return SleepEvidenceSnapshot(records, {
          for (final row in rows)
            DateTime.parse(row.read<String>('wake_date')): (
              source: SleepEvidenceSource.values.singleWhere(
                (source) => source.key == row.read<String>('source'),
              ),
              recordId: row.read<String>('record_id'),
            ),
        }, now ?? DateTime.now());
      });

  Future<void> choose(DateTime date, SleepSourceChoice? choice) =>
      journal.database.transaction(() async {
        final key = pilotDateKey(date);
        if (choice == null) {
          await journal.database.customStatement(
            'DELETE FROM $table WHERE wake_date = ?',
            [key],
          );
          return;
        }
        final evidence = (await load()).day(date);
        if (!evidence.measurements.any(
          (measurement) =>
              measurement.matches(choice) && measurement.total != null,
        )) {
          throw StateError('The selected sleep source is no longer available.');
        }
        await journal.database.customStatement(
          '''
          INSERT INTO $table(wake_date, source, record_id) VALUES (?, ?, ?)
          ON CONFLICT(wake_date) DO UPDATE
            SET source = excluded.source, record_id = excluded.record_id
        ''',
          [key, choice.source.key, choice.recordId],
        );
      });
}

class SleepEvidenceController extends ChangeNotifier {
  SleepEvidenceController(this.store);

  final SleepEvidenceStore store;
  SleepEvidenceSnapshot? snapshot;
  bool failed = false;
  int _request = 0;
  bool _disposed = false;

  Future<void> refresh() async {
    if (_disposed) return;
    final request = ++_request;
    try {
      final loaded = await store.load();
      if (request != _request) return;
      snapshot = loaded;
      failed = false;
    } catch (_) {
      if (request != _request) return;
      failed = true;
    }
    notifyListeners();
  }

  Future<void> choose(DateTime date, SleepSourceChoice? choice) async {
    try {
      await store.choose(date, choice);
    } finally {
      await refresh();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _request++;
    super.dispose();
  }
}
