part of 'sleep_database.dart';

// The adapter contract uses epoch milliseconds. Drift's default dateTime()
// stores whole seconds, which would truncate source times and sync watermarks.
class _UtcEpochMillisConverter extends TypeConverter<DateTime, int> {
  const _UtcEpochMillisConverter();

  @override
  DateTime fromSql(int fromDb) =>
      DateTime.fromMillisecondsSinceEpoch(fromDb, isUtc: true);

  @override
  int toSql(DateTime value) => value.millisecondsSinceEpoch;
}

/// Provider observations never replace the user's manual [SleepSessions].
/// Keep raw codes and unknown (null) vendor values for later adapter/metrics work.
@DataClassName('ExternalSleepRecordRow')
class ExternalSleepRecords extends Table {
  TextColumn get id => text()();
  TextColumn get transport => text()();
  TextColumn get providerRecordId => text()();
  TextColumn get originPackage => text()();
  IntColumn get recordingMethod => integer().nullable()();
  TextColumn get deviceId => text().nullable()();
  TextColumn get deviceType => text().nullable()();
  TextColumn get deviceModel => text().nullable()();
  IntColumn get startAt => integer().map(const _UtcEpochMillisConverter())();
  IntColumn get endAt => integer().map(const _UtcEpochMillisConverter())();
  IntColumn get startZoneOffsetSeconds => integer().nullable()();
  IntColumn get endZoneOffsetSeconds => integer().nullable()();
  IntColumn get vendorSleepDurationSeconds => integer().nullable()();
  IntColumn get vendorSleepScore => integer().nullable()();
  IntColumn get sourceUpdatedAt =>
      integer().map(const _UtcEpochMillisConverter()).nullable()();
  IntColumn get importedAt => integer().map(const _UtcEpochMillisConverter())();
  IntColumn get updatedAt => integer().map(const _UtcEpochMillisConverter())();
  IntColumn get deletedAt =>
      integer().map(const _UtcEpochMillisConverter()).nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {transport, providerRecordId},
  ];

  @override
  List<String> get customConstraints => [
    "CHECK (transport IN ('health_connect', 'samsung_health_sdk'))",
    "CHECK (device_type IS NULL OR device_type IN ('watch', 'fitness_band', 'ring', 'phone', 'other', 'unknown'))",
  ];
}

@DataClassName('ExternalSleepSessionRow')
class ExternalSleepSessions extends Table {
  TextColumn get id => text()();
  TextColumn get externalSleepRecordId => text().references(
    ExternalSleepRecords,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get sourceSessionIndex => integer()();
  IntColumn get startAt => integer().map(const _UtcEpochMillisConverter())();
  IntColumn get endAt => integer().map(const _UtcEpochMillisConverter())();
  IntColumn get startZoneOffsetSeconds => integer().nullable()();
  IntColumn get endZoneOffsetSeconds => integer().nullable()();
  IntColumn get vendorDurationSeconds => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {externalSleepRecordId, sourceSessionIndex},
  ];
}

@DataClassName('ExternalSleepStageRow')
class ExternalSleepStages extends Table {
  TextColumn get id => text()();
  TextColumn get externalSleepSessionId => text().references(
    ExternalSleepSessions,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get startAt => integer().map(const _UtcEpochMillisConverter())();
  IntColumn get endAt => integer().map(const _UtcEpochMillisConverter())();
  TextColumn get stageType => text()();
  TextColumn get rawStageCode => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    "CHECK (stage_type IN ('light', 'deep', 'rem', 'sleeping', 'awake', 'awake_in_bed', 'out_of_bed', 'unknown'))",
  ];
}

class SleepSessionLinks extends Table {
  TextColumn get id => text()();
  TextColumn get sleepSessionId =>
      text().references(SleepSessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get externalSleepRecordId => text().references(
    ExternalSleepRecords,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get state => text()();
  IntColumn get ruleVersion => integer()();
  IntColumn get decidedAt =>
      integer().map(const _UtcEpochMillisConverter()).nullable()();
  IntColumn get createdAt => integer().map(const _UtcEpochMillisConverter())();
  IntColumn get updatedAt => integer().map(const _UtcEpochMillisConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {sleepSessionId, externalSleepRecordId},
  ];

  @override
  List<String> get customConstraints => [
    "CHECK (state IN ('candidate', 'automatic', 'userConfirmed', 'userRejected', 'needsReview'))",
  ];
}

class WearableSyncStates extends Table {
  TextColumn get transport => text()();
  TextColumn get dataType => text()();
  TextColumn get changesToken => text().nullable()();
  IntColumn get changeWatermarkAt =>
      integer().map(const _UtcEpochMillisConverter()).nullable()();
  TextColumn get bootstrapState => text()();
  TextColumn get bootstrapCursor => text().nullable()();
  IntColumn get lastSuccessAt =>
      integer().map(const _UtcEpochMillisConverter()).nullable()();
  TextColumn get lastError => text().nullable()();
  IntColumn get updatedAt => integer().map(const _UtcEpochMillisConverter())();

  @override
  Set<Column<Object>> get primaryKey => {transport, dataType};

  @override
  List<String> get customConstraints => [
    "CHECK (transport IN ('health_connect', 'samsung_health_sdk'))",
  ];
}

// Shared by fresh installs and upgrades; avoid IF NOT EXISTS so an unexpected
// conflicting object fails the upgrade and the transaction can roll back.
const _wearableIndexes = [
  'CREATE INDEX external_sleep_record_start ON external_sleep_records(start_at)',
  'CREATE INDEX external_sleep_record_end ON external_sleep_records(end_at)',
  'CREATE INDEX external_sleep_stage_session_time '
      'ON external_sleep_stages(external_sleep_session_id, start_at)',
  'CREATE UNIQUE INDEX sleep_link_active_record '
      'ON sleep_session_links(external_sleep_record_id) '
      "WHERE state IN ('automatic', 'userConfirmed')",
];
