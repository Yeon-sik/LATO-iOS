import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:sleep_journal/data/sleep_database.dart' show SleepAppDatabase;

import 'pilot_daily_model.dart';
import 'sleep_plan.dart';

typedef RoutineAnswer = ({String id, String title, DateTime date, bool done});

class SleepPlanStore {
  SleepPlanStore(this.database);

  final SleepAppDatabase database;
  static const exportPlanKey = 'sleep_plan';
  static const exportCompletionsKey = 'sleep_routine_checks';
  static const planKey = 'lato.sleep_plan.v1';
  static const completionPrefix = 'lato.sleep_routine.v1/';

  Future<SleepPlan?> load() async {
    final row = await database
        .customSelect(
          'SELECT value FROM pilot_settings WHERE key = ?',
          variables: [Variable(planKey)],
        )
        .getSingleOrNull();
    return row == null
        ? null
        : SleepPlan.fromJson(_decode(row.read<String>('value')));
  }

  Future<void> save(SleepPlan plan) => _write(planKey, plan.toJson());

  Future<Set<String>> completedOn(DateTime wakeDay) async => {
    for (final answer in await answersBetween(wakeDay, wakeDay))
      if (answer.done) answer.id,
  };

  // Legacy entries recorded completion only. Missing rows remain unanswered.
  Future<List<RoutineAnswer>> answersBetween(
    DateTime start,
    DateTime end,
  ) async {
    final nextDay = DateTime.utc(end.year, end.month, end.day + 1);
    final rows = await database
        .customSelect(
          'SELECT value FROM pilot_settings WHERE key >= ? AND key < ? ORDER BY key',
          variables: [
            Variable('$completionPrefix${pilotDateKey(start)}/'),
            Variable('$completionPrefix${pilotDateKey(nextDay)}/'),
          ],
        )
        .get();
    return rows.map((row) {
      final item = _decode(row.read<String>('value'));
      return (
        id: item['routine_id'] as String,
        title: item['title'] as String,
        date: DateTime.parse(item['wake_date'] as String),
        done: item['done'] as bool? ?? true,
      );
    }).toList();
  }

  Future<void> setCompleted(DateTime wakeDay, String routineId, bool done) =>
      setAnswer(wakeDay, routineId, done ? true : null);

  Future<void> setAnswer(DateTime wakeDay, String routineId, bool? done) =>
      database.transaction(() async {
        final date = pilotDateKey(wakeDay);
        final key = '$completionPrefix$date/$routineId';
        if (done == null) {
          await database.customStatement(
            'DELETE FROM pilot_settings WHERE key = ?',
            [key],
          );
          return;
        }
        final plan = await load();
        final item = plan?.routines
            .where((item) => item.id == routineId)
            .firstOrNull;
        if (item == null) throw StateError('The sleep routine was removed.');
        await _write(key, {
          'wake_date': date,
          'routine_id': item.id,
          'title': item.title,
          if (!done) 'done': false,
        });
      });

  Future<Map<String, List<Map<String, Object?>>>> exportRecords() async {
    final plan = await load();
    final completions = await _completions(completionPrefix);
    return {
      if (plan != null) exportPlanKey: [plan.toJson()],
      if (completions.isNotEmpty) exportCompletionsKey: completions,
    };
  }

  Future<List<Map<String, Object?>>> _completions(String prefix) async => [
    for (final row
        in await database
            .customSelect(
              'SELECT value FROM pilot_settings WHERE key GLOB ? ORDER BY key',
              variables: [Variable('$prefix*')],
            )
            .get())
      _decode(row.read<String>('value')),
  ];

  Future<void> _write(String key, Map<String, Object?> value) =>
      database.customStatement(
        '''
    INSERT INTO pilot_settings(key, value) VALUES (?, ?)
    ON CONFLICT(key) DO UPDATE SET value = excluded.value
  ''',
        [key, jsonEncode(value)],
      );

  static Map<String, Object?> _decode(String text) =>
      jsonDecode(text) as Map<String, Object?>;
}
