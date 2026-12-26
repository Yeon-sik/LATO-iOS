import 'package:drift/drift.dart';

enum WeekDecision {
  keep('유지하기'),
  change('바꾸기'),
  observe('더 관찰하기'),
  stop('그만하기');

  const WeekDecision(this.label);
  final String label;
}

class WeekNote {
  const WeekNote(this.decision, this.note);
  final WeekDecision? decision;
  final String note;
}

/// Only a user's own words and decision persist. Derived results are recomputed.
class PilotWeekNotes {
  const PilotWeekNotes(this.database);
  final GeneratedDatabase database;

  static Future<void> create(GeneratedDatabase db) => db.customStatement('''
    CREATE TABLE pilot_week_notes (
      week_start TEXT PRIMARY KEY NOT NULL,
      decision TEXT CHECK (decision IN ('keep', 'change', 'observe', 'stop')),
      note TEXT NOT NULL,
      created_at_utc TEXT NOT NULL,
      updated_at_utc TEXT NOT NULL
    )
  ''');

  static String key(DateTime monday) {
    if (monday.weekday != DateTime.monday) {
      throw ArgumentError('Expected Monday');
    }
    return monday.toIso8601String().substring(0, 10);
  }

  Future<WeekNote> read(DateTime monday) async {
    final row = await database
        .customSelect(
          'SELECT decision, note FROM pilot_week_notes WHERE week_start = ?',
          variables: [Variable(key(monday))],
        )
        .getSingleOrNull();
    final decision = row?.readNullable<String>('decision');
    return WeekNote(
      decision == null ? null : WeekDecision.values.byName(decision),
      row?.read<String>('note') ?? '',
    );
  }

  Future<void> save(DateTime monday, WeekNote value) async {
    final week = key(monday);
    final note = value.note.trim();
    if (note.length > 4000) {
      throw const FormatException('메모는 4,000자까지 적을 수 있어요.');
    }
    if (value.decision == null && note.isEmpty) {
      await database.customStatement(
        'DELETE FROM pilot_week_notes WHERE week_start = ?',
        [week],
      );
      return;
    }
    final now = DateTime.now().toUtc().toIso8601String();
    await database.customStatement(
      '''
      INSERT INTO pilot_week_notes (week_start, decision, note, created_at_utc, updated_at_utc)
      VALUES (?, ?, ?, ?, ?)
      ON CONFLICT (week_start) DO UPDATE SET
        decision=excluded.decision, note=excluded.note, updated_at_utc=excluded.updated_at_utc
    ''',
      [week, value.decision?.name, note, now, now],
    );
  }
}
