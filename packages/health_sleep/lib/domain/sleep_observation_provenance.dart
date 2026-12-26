import 'external_sleep_record.dart';

/// How an external sleep record was measured (docs/WEARABLE_SLEEP_TDD.md §4).
///
/// This is computed from raw fields and never stored, so a rule change only
/// needs a new [sleepProvenanceRuleVersion].
enum SleepMeasurementClass {
  sensorObserved,
  sensorInferred,
  userEntered,
  unknown;

  /// Only sensor measurements feed sensor metrics and automatic links.
  bool get isSensorMeasurement =>
      this == SleepMeasurementClass.sensorObserved ||
      this == SleepMeasurementClass.sensorInferred;
}

const sleepProvenanceRuleVersion = 'provenance.v1';

SleepMeasurementClass classifySleepMeasurement(ExternalSleepRecord record) =>
    switch (record.transport) {
      WearableTransport.healthConnect => _classifyHealthConnect(record),
      WearableTransport.samsungHealthSdk => _classifySamsung(record),
    };

SleepMeasurementClass _classifyHealthConnect(ExternalSleepRecord record) {
  switch (record.recordingMethod) {
    case HealthConnectRecordingMethod.manualEntry:
      return SleepMeasurementClass.userEntered;
    case HealthConnectRecordingMethod.activelyRecorded:
    case HealthConnectRecordingMethod.automaticallyRecorded:
      return SleepMeasurementClass.sensorObserved;
  }
  final wearable = record.deviceType?.isWearable ?? false;
  if (wearable &&
      record.stages.any((stage) => stage.stageType.isSensorSleepStage)) {
    return SleepMeasurementClass.sensorInferred;
  }
  return SleepMeasurementClass.unknown;
}

/// Samsung records carry no recording method. A manual-entry pattern and a
/// device-less Fit3 pattern are only added after device verification (§17).
SleepMeasurementClass _classifySamsung(ExternalSleepRecord record) {
  final wearable = record.deviceType?.isWearable ?? false;
  if (wearable && record.stages.isNotEmpty) {
    return SleepMeasurementClass.sensorObserved;
  }
  return SleepMeasurementClass.unknown;
}
