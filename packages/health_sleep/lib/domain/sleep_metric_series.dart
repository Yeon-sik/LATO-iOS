import 'external_sleep_record.dart';
import 'sleep_metrics.dart';
import 'sleep_session.dart';
import 'wearable_sleep_metrics.dart';

// Comparable metric series (docs/WEARABLE_SLEEP_TDD.md §9).
// Values measured in different ways never share a series. A change of
// transport, device or algorithm version starts a new one.

enum SleepMetricMethod {
  manualEntry('manual_entry'),
  stageDerived('stage_derived'),
  vendorReported('vendor_reported'),
  manualAndStage('manual_and_stage');

  const SleepMetricMethod(this.exportValue);

  final String exportValue;
}

enum SleepMetric {
  manualSol('manual_sol', SleepMetricMethod.manualEntry),
  manualTst('manual_tst', SleepMetricMethod.manualEntry),
  manualWaso('manual_waso', SleepMetricMethod.manualEntry),
  manualTerminalWake('manual_terminal_wake', SleepMetricMethod.manualEntry),
  hybridSol('hybrid_sol', SleepMetricMethod.manualAndStage),
  stageWaso('stage_waso', SleepMetricMethod.stageDerived),
  stageSleepSum('stage_sleep_sum', SleepMetricMethod.stageDerived),
  vendorTst('vendor_tst', SleepMetricMethod.vendorReported),
  hybridTerminalWake('hybrid_terminal_wake', SleepMetricMethod.manualAndStage);

  const SleepMetric(this.exportValue, this.method);

  final String exportValue;
  final SleepMetricMethod method;

  bool get isManual => method == SleepMetricMethod.manualEntry;
}

class SleepMetricSeriesKey {
  const SleepMetricSeriesKey.manual(this.metric)
    : transport = null,
      originPackage = null,
      deviceModel = null,
      algorithmVersion = null,
      assert(
        metric == SleepMetric.manualSol ||
            metric == SleepMetric.manualTst ||
            metric == SleepMetric.manualWaso ||
            metric == SleepMetric.manualTerminalWake,
      );

  const SleepMetricSeriesKey.sensor({
    required this.metric,
    required WearableTransport this.transport,
    required String this.originPackage,
    required this.deviceModel,
    required String this.algorithmVersion,
  });

  final SleepMetric metric;
  final WearableTransport? transport;
  final String? originPackage;

  /// Part of the key even when unknown, so a later model is a new series.
  final String? deviceModel;
  final String? algorithmVersion;

  bool get isManual => transport == null;

  @override
  bool operator ==(Object other) =>
      other is SleepMetricSeriesKey &&
      other.metric == metric &&
      other.transport == transport &&
      other.originPackage == originPackage &&
      other.deviceModel == deviceModel &&
      other.algorithmVersion == algorithmVersion;

  @override
  int get hashCode => Object.hash(
    metric,
    transport,
    originPackage,
    deviceModel,
    algorithmVersion,
  );

  @override
  String toString() => isManual
      ? 'SleepMetricSeriesKey(${metric.exportValue}, manual)'
      : 'SleepMetricSeriesKey(${metric.exportValue}, ${transport!.dbValue}, '
            '$originPackage, $deviceModel, $algorithmVersion)';
}

/// Series of a sensor or hybrid metric computed from [metrics].
///
/// Returns null when there are no sensor records or the records disagree on
/// transport, origin or device model, so one sample never mixes sources.
SleepMetricSeriesKey? sensorSeriesKey(
  SleepMetric metric,
  WearableSleepMetrics metrics,
) {
  if (metric.isManual) {
    throw ArgumentError.value(metric, 'metric', 'is a manual metric');
  }
  final records = metrics.sensorRecords;
  if (records.isEmpty) return null;
  final first = records.first;
  for (final record in records.skip(1)) {
    if (record.transport != first.transport ||
        record.originPackage != first.originPackage ||
        record.deviceModel != first.deviceModel) {
      return null;
    }
  }
  return SleepMetricSeriesKey.sensor(
    metric: metric,
    transport: first.transport,
    originPackage: first.originPackage,
    deviceModel: first.deviceModel,
    algorithmVersion: metrics.algorithmVersion,
  );
}

/// Manual metric values delegate to the existing calculations unchanged.
Duration? manualSleepMetricValue(SleepMetric metric, SleepSession session) =>
    switch (metric) {
      SleepMetric.manualSol => calculateSleepLatency(session),
      SleepMetric.manualTst => calculateEstimatedTotalSleepTime(session),
      SleepMetric.manualWaso => calculateAwakeTime(session),
      SleepMetric.manualTerminalWake => calculateTerminalWakefulness(session),
      _ => throw ArgumentError.value(metric, 'metric', 'is not manual'),
    };

/// Value of a sensor or hybrid metric from [metrics].
Duration? sensorSleepMetricValue(
  SleepMetric metric,
  WearableSleepMetrics metrics,
) => switch (metric) {
  SleepMetric.hybridSol => metrics.hybridSol,
  SleepMetric.stageWaso => metrics.stageWaso,
  SleepMetric.stageSleepSum => metrics.stageSleepSum,
  SleepMetric.vendorTst => metrics.vendorTst,
  SleepMetric.hybridTerminalWake => metrics.hybridTerminalWake,
  _ => throw ArgumentError.value(metric, 'metric', 'is manual'),
};
