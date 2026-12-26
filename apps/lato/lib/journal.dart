import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/services.dart';
import 'package:sleep_journal/application/sleep_draft_submission.dart';
import 'package:sleep_journal/application/sleep_mutation_queue.dart';
import 'package:sleep_journal/application/sleep_write_service.dart';
import 'package:sleep_journal/data/sleep_check_in_repository.dart';
import 'package:sleep_journal/data/sleep_database.dart' as schema;
import 'package:sleep_journal/data/sleep_entry_draft.dart';
import 'package:sleep_journal/data/sleep_repository.dart';

import 'apple_watch_store.dart';
import 'pilot_controls.dart';
import 'pilot_daily.dart';
import 'pilot_week_notes.dart';
import 'sleep_evidence_store.dart';
import 'sleep_supplement.dart';

const _legacySleepJobType = 'sleep_session';

class LatoDatabase extends schema.SleepAppDatabase {
  LatoDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'lato_sleep',
              native: DriftNativeOptions(
                databaseDirectory: _journalDirectory,
                tempDirectoryPath: _journalDirectory,
              ),
            ),
      );

  static Future<String> _journalDirectory() async {
    const channel = MethodChannel('lato/local_storage');
    final path = await channel.invokeMethod<String>('journalDirectory');
    if (path == null || path.isEmpty) {
      throw StateError('Journal directory unavailable');
    }
    return path;
  }

  @override
  int get schemaVersion => 8;

  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sleepSessions,
    sleepCheckIns,
    sleepEntryDrafts,
    githubSyncJobs,
  ];

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await createCheckInIndex();
      await AppleWatchStore.createLegacyTables(this);
      await _createPilotTables();
      await SleepEvidenceStore.createTable(this);
      await SleepSupplementStore.createTable(this);
    },
    onUpgrade: (m, from, to) => transaction(() async {
      requireForwardMigration(from, to);
      if (from < 3) await AppleWatchStore.createLegacyTables(this);
      if (from < 4) await _createPilotTables();
      if (from < 5) await _restoreGitHubQueue(m, from);
      if (from < 6) await SleepEvidenceStore.createTable(this);
      if (from >= 4 && from < 7) await PilotControls.upgradeUsage(this);
      if (from < 8) await SleepSupplementStore.createTable(this);
    }),
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await customStatement('PRAGMA temp_store = MEMORY');
      // A reviewed upload can be interrupted while a job is leased. Recovery
      // touches the existing outbox only and works at database open, offline.
      await (update(
        githubSyncJobs,
      )..where((job) => job.status.equals('syncing'))).write(
        schema.GithubSyncJobsCompanion(
          status: const Value('pending'),
          lastError: const Value('interrupted'),
          updatedAt: Value(DateTime.now().toUtc()),
        ),
      );
    },
  );

  Future<void> _createPilotTables() async {
    await AppleWatchStore.addPilotSchema(this);
    await PilotDailyStore.createTables(this);
    await PilotWeekNotes.create(this);
    await PilotControls.createTables(this);
  }

  Future<void> _restoreGitHubQueue(Migrator m, int from) async {
    // A clean v4 install has no queue; an install upgraded from v3 keeps it.
    final queueExists = await customSelect(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'github_sync_jobs'",
    ).getSingleOrNull();
    if (queueExists == null) await m.createTable(githubSyncJobs);
    if (from == 4) {
      // v4 could remove local records without updating an older queue.
      await customStatement(
        '''
        DELETE FROM github_sync_jobs
        WHERE (entity_type = ? AND operation != 'delete' AND NOT EXISTS (
          SELECT 1 FROM sleep_sessions WHERE id = github_sync_jobs.entity_id
        )) OR (entity_type = ? AND NOT EXISTS (
          SELECT 1 FROM apple_watch_sleep_samples WHERE utc_day = github_sync_jobs.entity_id
        ))
      ''',
        [_legacySleepJobType, AppleWatchStore.entityType],
      );
      await customStatement(
        '''
        INSERT INTO github_sync_jobs
          (entity_id, entity_type, operation, created_at, updated_at)
        SELECT DISTINCT utc_day, ?, 'update', unixepoch(), unixepoch()
        FROM apple_watch_sleep_samples WHERE utc_day != ''
        ON CONFLICT(entity_id, entity_type) DO NOTHING
      ''',
        [AppleWatchStore.entityType],
      );
    }
    if (from == 4 || queueExists == null) {
      // Preserve existing jobs and review the local records saved without a queue.
      await customStatement(
        '''
        INSERT INTO github_sync_jobs
          (entity_id, entity_type, operation, created_at, updated_at)
        SELECT id, ?, ?, created_at, updated_at FROM sleep_sessions WHERE true
        ON CONFLICT(entity_id, entity_type) DO NOTHING
      ''',
        [_legacySleepJobType, from == 1 ? 'create' : 'update'],
      );
    }
  }
}

class LatoJournal {
  LatoJournal(this.database, {this._outbox, this.onWatchDayChanged});

  final LatoDatabase database;
  final SleepMutationQueue? _outbox;
  final Future<void> Function(String utcDay)? onWatchDayChanged;
  late final appleWatch = AppleWatchStore(
    database,
    onDayChanged: onWatchDayChanged,
  );

  void dispose() => appleWatch.dispose();

  late final sessions = DriftSleepRepository(
    database,
    preserveUnchangedSleepDate: true,
  );
  late final checkIns = DriftSleepCheckInRepository(database);
  late final drafts = SleepEntryDraftRepository(database);
  late final submission = SleepDraftSubmissionService(
    drafts: drafts,
    writer: writer,
    preserveUnknownAwakeTime: true,
  );
  late final writer = SleepWriteService(
    database: database,
    sleepRepository: sessions,
    checkInRepository: checkIns,
    syncQueue: _outbox,
  );
}
