import 'package:drift/drift.dart';

part 'sleep_database.g.dart';
part 'wearable_sleep_tables.dart';

class SleepSessions extends Table {
  TextColumn get id => text()();
  TextColumn get sleepDate => text()();
  DateTimeColumn get bedEnteredAt => dateTime().nullable()();
  DateTimeColumn get lightsOutAt => dateTime().nullable()();
  DateTimeColumn get estimatedSleepAt => dateTime().nullable()();
  DateTimeColumn get attemptSleepAt => dateTime().nullable()();
  IntColumn get sleepLatencyMinutes => integer().nullable()();
  DateTimeColumn get firstMorningWakeAt => dateTime().nullable()();
  TextColumn get firstMorningWakeReason => text().nullable()();
  DateTimeColumn get finalWakeAt => dateTime().nullable()();
  DateTimeColumn get outOfBedAt => dateTime().nullable()();
  DateTimeColumn get plannedWakeAt => dateTime().nullable()();
  TextColumn get plannedWakeDate => text().nullable()();
  DateTimeColumn get melatoninTakenAt => dateTime().nullable()();
  RealColumn get melatoninMg => real().nullable()();
  IntColumn get awakeningCount => integer().nullable()();
  IntColumn get awakeMinutesTotal => integer().nullable()();
  TextColumn get awakeningsJson => text().withDefault(const Constant('[]'))();
  IntColumn get napMinutes => integer().nullable()();
  DateTimeColumn get napEndAt => dateTime().nullable()();
  IntColumn get subjectiveSleepQuality => integer().nullable()();
  IntColumn get morningRefreshment => integer().nullable()();
  IntColumn get morningSleepiness => integer().nullable()();
  TextColumn get disturbanceTags => text().withDefault(const Constant('[]'))();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class SleepCheckIns extends Table {
  TextColumn get id => text()();
  TextColumn get sleepSessionId =>
      text().references(SleepSessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get type => text()();
  DateTimeColumn get recordedAt => dateTime()();
  IntColumn get sleepiness => integer().nullable()();
  IntColumn get fatigue => integer().nullable()();
  IntColumn get mentalClarity => integer().nullable()();
  IntColumn get physicalFatigue => integer().nullable()();
  IntColumn get muscleSoreness => integer().nullable()();
  IntColumn get refreshment => integer().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  late final Column<int> kss = integer().nullable().check(
    kss.isBetweenValues(1, 9),
  )();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    "CHECK (type IN ('morning', 'daytime', 'evening'))",
    'CHECK (sleepiness IS NULL OR sleepiness BETWEEN 1 AND 5)',
    'CHECK (fatigue IS NULL OR fatigue BETWEEN 1 AND 5)',
    'CHECK (mental_clarity IS NULL OR mental_clarity BETWEEN 1 AND 5)',
    'CHECK (physical_fatigue IS NULL OR physical_fatigue BETWEEN 1 AND 5)',
    'CHECK (muscle_soreness IS NULL OR muscle_soreness BETWEEN 1 AND 5)',
    'CHECK (refreshment IS NULL OR refreshment BETWEEN 1 AND 5)',
  ];
}

class GithubSyncJobs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entityId => text()();
  TextColumn get entityType => text()();
  TextColumn get operation => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get attemptCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {entityId, entityType},
  ];
}

class SleepEntryDrafts extends Table {
  TextColumn get id => text()();
  TextColumn get payloadJson => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Receipts make replaying a persisted notification tap idempotent.
class SleepNotificationActionReceipts extends Table {
  TextColumn get id => text()();
  DateTimeColumn get processedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    SleepSessions,
    SleepCheckIns,
    GithubSyncJobs,
    SleepEntryDrafts,
    SleepNotificationActionReceipts,
    ExternalSleepRecords,
    ExternalSleepSessions,
    ExternalSleepStages,
    SleepSessionLinks,
    WearableSyncStates,
  ],
)
abstract class SleepAppDatabase extends _$SleepAppDatabase {
  SleepAppDatabase(super.executor);

  // Drift also calls onUpgrade when an older binary opens a newer file.
  // Returning successfully would stamp the file with this binary's version.
  void requireForwardMigration(int from, int to) {
    if (from > to) {
      throw NewerDatabaseError();
    }
  }

  Future<void> createCheckInIndex() => customStatement(
    'CREATE INDEX IF NOT EXISTS sleep_check_in_session_time '
    'ON sleep_check_ins(sleep_session_id, recorded_at)',
  );

  Future<void> createWearableIndexes() async {
    for (final statement in _wearableIndexes) {
      await customStatement(statement);
    }
  }
}

class NewerDatabaseError extends StateError {
  NewerDatabaseError()
    : super('Database requires a newer app. Keep the existing data.');
}
