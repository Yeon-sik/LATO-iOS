import 'dart:convert';

import 'package:health_sleep/data/sleep_entry_draft.dart';

import 'sleep_database.dart' as db;

export 'package:health_sleep/data/sleep_entry_draft.dart';

class SleepEntryDraftRepository {
  SleepEntryDraftRepository(this._database);

  static const currentId = 'current_sleep_entry';

  final db.SleepAppDatabase _database;

  Future<SleepEntryDraft?> read() async {
    final row = await (_database.select(
      _database.sleepEntryDrafts,
    )..where((draft) => draft.id.equals(currentId))).getSingleOrNull();
    return row == null
        ? null
        : SleepEntryDraft.fromJson(
            jsonDecode(row.payloadJson) as Map<String, dynamic>,
          );
  }

  Stream<SleepEntryDraft?> watch() =>
      (_database.select(
        _database.sleepEntryDrafts,
      )..where((draft) => draft.id.equals(currentId))).watchSingleOrNull().map(
        (row) => row == null
            ? null
            : SleepEntryDraft.fromJson(
                jsonDecode(row.payloadJson) as Map<String, dynamic>,
              ),
      );

  /// Merge only fields changed by the editor; a stale screen must not overwrite
  /// times recorded by the notification while the screen was in the background.
  Future<SleepEntryDraft?> saveChanges(
    SleepEntryDraft draft, {
    SleepEntryDraft? previous,
  }) => _database.transaction(() async {
    final latest = await read();
    if (latest != null && latest.sessionId != draft.sessionId) return latest;
    if (latest == null && previous != null) return null;
    if (latest == null) {
      await save(draft);
      return draft;
    }
    final edits = draft.toJson();
    final old = previous?.toJson() ?? const <String, Object?>{};
    final changes = <String, Object?>{
      for (final entry in edits.entries)
        if (jsonEncode(entry.value) != jsonEncode(old[entry.key]))
          entry.key: entry.value,
    };
    if (changes.isEmpty) return latest;
    // Any actual editor change invalidates an earlier submitted snapshot,
    // even when the editor had not yet observed its submitted flag.
    changes['submitted'] = draft.submitted;
    final merged = SleepEntryDraft.fromJson({...latest.toJson(), ...changes});
    await save(merged);
    return merged;
  });

  Future<bool> deleteIfUnchanged(SleepEntryDraft expected) =>
      _database.transaction(() async {
        final current = await read();
        if (current == null ||
            jsonEncode(current.toJson()) != jsonEncode(expected.toJson())) {
          return false;
        }
        await delete();
        return true;
      });

  Future<void> save(SleepEntryDraft draft) async {
    await _database
        .into(_database.sleepEntryDrafts)
        .insertOnConflictUpdate(
          db.SleepEntryDraftsCompanion.insert(
            id: currentId,
            payloadJson: jsonEncode(draft.toJson()),
            updatedAt: DateTime.now().toUtc(),
          ),
        );
  }

  Future<void> delete() async {
    await (_database.delete(
      _database.sleepEntryDrafts,
    )..where((draft) => draft.id.equals(currentId))).go();
  }
}
