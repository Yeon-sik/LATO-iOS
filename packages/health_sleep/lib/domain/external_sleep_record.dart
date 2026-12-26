/// Canonical wearable sleep observations (docs/WEARABLE_SLEEP_TDD.md §4, §8, §10).
///
/// These values are delivered by an external platform. They never replace a
/// manual `SleepSession`; links and interpretations are computed separately.
library;

/// The platform that delivered a record. It is not the measuring device.
enum WearableTransport {
  healthConnect('health_connect'),
  samsungHealthSdk('samsung_health_sdk');

  const WearableTransport(this.dbValue);

  final String dbValue;

  static WearableTransport? fromDbValue(String? value) {
    for (final transport in values) {
      if (transport.dbValue == value) return transport;
    }
    return null;
  }
}

/// Device kind reported with a record. Integrations map raw SDK values here.
enum WearableDeviceType {
  watch('watch'),
  fitnessBand('fitness_band'),
  ring('ring'),
  phone('phone'),
  other('other'),
  unknown('unknown');

  const WearableDeviceType(this.dbValue);

  final String dbValue;

  /// Devices worn during sleep that can produce sensor stages.
  bool get isWearable =>
      this == WearableDeviceType.watch ||
      this == WearableDeviceType.fitnessBand ||
      this == WearableDeviceType.ring;

  static WearableDeviceType? fromDbValue(String? value) {
    for (final type in values) {
      if (type.dbValue == value) return type;
    }
    return null;
  }
}

/// Raw Health Connect `Metadata.RECORDING_METHOD_*` values.
abstract final class HealthConnectRecordingMethod {
  static const unknown = 0;
  static const activelyRecorded = 1;
  static const automaticallyRecorded = 2;
  static const manualEntry = 3;
}

enum SleepStageCategory { sleep, wake, unclassified }

/// Canonical sleep stage. The raw provider code is stored next to it.
enum SleepStageType {
  light('light', SleepStageCategory.sleep),
  deep('deep', SleepStageCategory.sleep),
  rem('rem', SleepStageCategory.sleep),
  sleeping('sleeping', SleepStageCategory.sleep),
  awake('awake', SleepStageCategory.wake),
  awakeInBed('awake_in_bed', SleepStageCategory.wake),
  outOfBed('out_of_bed', SleepStageCategory.wake),
  unknown('unknown', SleepStageCategory.unclassified);

  const SleepStageType(this.dbValue, this.category);

  final String dbValue;
  final SleepStageCategory category;

  /// Stages that only a sensor can tell apart.
  bool get isSensorSleepStage =>
      this == SleepStageType.light ||
      this == SleepStageType.deep ||
      this == SleepStageType.rem;

  static SleepStageType? fromDbValue(String? value) {
    for (final type in values) {
      if (type.dbValue == value) return type;
    }
    return null;
  }
}

/// Maps a raw stage code from [transport] to the canonical stage.
///
/// Health Connect sends `SleepSessionRecord.STAGE_TYPE_*` integers as decimal
/// strings. Samsung sends `SleepType.StageType` names. Unrecognised codes are
/// kept as [SleepStageType.unknown] so the raw value is never guessed.
SleepStageType normalizeSleepStage(WearableTransport transport, String raw) =>
    switch (transport) {
      WearableTransport.healthConnect => switch (raw) {
        '1' => SleepStageType.awake,
        '2' => SleepStageType.sleeping,
        '3' => SleepStageType.outOfBed,
        '4' => SleepStageType.light,
        '5' => SleepStageType.deep,
        '6' => SleepStageType.rem,
        '7' => SleepStageType.awakeInBed,
        _ => SleepStageType.unknown,
      },
      WearableTransport.samsungHealthSdk => switch (raw) {
        'AWAKE' => SleepStageType.awake,
        'LIGHT' => SleepStageType.light,
        'DEEP' => SleepStageType.deep,
        'REM' => SleepStageType.rem,
        _ => SleepStageType.unknown,
      },
    };

class ExternalSleepStage {
  const ExternalSleepStage({
    required this.startAt,
    required this.endAt,
    required this.stageType,
    required this.rawStageCode,
  });

  final DateTime startAt;
  final DateTime endAt;
  final SleepStageType stageType;
  final String rawStageCode;
}

/// One continuous provider session. Health Connect records hold exactly one.
class ExternalSleepSession {
  const ExternalSleepSession({
    required this.sourceSessionIndex,
    required this.startAt,
    required this.endAt,
    required this.startZoneOffset,
    required this.endZoneOffset,
    this.vendorDuration,
    this.stages = const [],
  });

  final int sourceSessionIndex;
  final DateTime startAt;
  final DateTime endAt;
  final Duration? startZoneOffset;
  final Duration? endZoneOffset;
  final Duration? vendorDuration;
  final List<ExternalSleepStage> stages;
}

/// A sleep record as delivered by one transport, stored without loss.
class ExternalSleepRecord {
  const ExternalSleepRecord({
    required this.id,
    required this.transport,
    required this.providerRecordId,
    required this.originPackage,
    required this.startAt,
    required this.endAt,
    required this.startZoneOffset,
    required this.endZoneOffset,
    required this.importedAt,
    required this.updatedAt,
    this.recordingMethod,
    this.deviceId,
    this.deviceType,
    this.deviceModel,
    this.vendorSleepDuration,
    this.vendorSleepScore,
    this.sourceUpdatedAt,
    this.deletedAt,
    this.sessions = const [],
  });

  /// Stable local ID kept across re-imports of the same provider record.
  final String id;
  final WearableTransport transport;
  final String providerRecordId;
  final String originPackage;

  /// Raw Health Connect recording method. Samsung does not provide one.
  final int? recordingMethod;
  final String? deviceId;
  final WearableDeviceType? deviceType;
  final String? deviceModel;

  /// Provider end of record. For Samsung this is the reported wake-up time,
  /// which can differ from the end of the last sleep stage.
  final DateTime startAt;
  final DateTime endAt;
  /// Null means the provider did not report the original zone offset.
  final Duration? startZoneOffset;
  final Duration? endZoneOffset;
  final Duration? vendorSleepDuration;

  /// Vendor score shown only under its vendor name, never as a HealthTrace score.
  final int? vendorSleepScore;
  final DateTime? sourceUpdatedAt;
  final DateTime importedAt;
  final DateTime updatedAt;

  /// Tombstone for a provider deletion. Sessions and stages are removed.
  final DateTime? deletedAt;
  final List<ExternalSleepSession> sessions;

  bool get isDeleted => deletedAt != null;

  Iterable<ExternalSleepStage> get stages =>
      sessions.expand((session) => session.stages);
}
