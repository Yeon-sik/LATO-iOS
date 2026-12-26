import 'external_sleep_record.dart';
import 'sleep_observation_provenance.dart';
import 'sleep_session.dart';

// Sensor and hybrid sleep metrics (docs/WEARABLE_SLEEP_TDD.md §7, §8).
// The manual metrics in `sleep_metrics.dart` are not changed or replaced.

/// Latency to persistent sleep: first continuous sleep of at least ten minutes.
const persistentSleepOnsetAlgorithm = 'lps10.v1';
const persistentSleepMinimum = Duration(minutes: 10);

/// Below this share of classified session time a sleep sum covers only part
/// of the night. Initial value; calibrate with Fit3 data.
const lowStageCoverageThreshold = 0.9;

/// Bundles [persistentSleepOnsetAlgorithm], the timeline rules and the
/// coverage threshold. Changing any of them starts new metric series.
const wearableSleepMetricsVersion = 'wearable_sleep_metrics.v1+lps10.v1';

enum WearableSleepQualityFlag {
  fragmentedOnset('fragmented_onset'),
  noPersistentSleep('no_persistent_sleep'),
  onsetBeforeAttempt('onset_before_attempt'),
  wakeAfterOutOfBed('wake_after_out_of_bed'),
  interSessionGap('inter_session_gap'),
  lowStageCoverage('low_stage_coverage'),
  sensorInferred('sensor_inferred'),

  /// Stages or sessions overlapped or crossed their session and were clipped.
  stageBoundsAdjusted('stage_bounds_adjusted');

  const WearableSleepQualityFlag(this.exportValue);

  final String exportValue;
}

/// A non-overlapping part of the observation window.
class SleepTimelineSegment {
  const SleepTimelineSegment({
    required this.startAt,
    required this.endAt,
    required this.category,
    this.stageType,
    this.isInterSessionGap = false,
  });

  final DateTime startAt;
  final DateTime endAt;
  final SleepStageCategory category;

  /// Null for time a session left unstaged and for gaps between sessions.
  final SleepStageType? stageType;

  /// Time between two sessions of the same observation, counted as wake.
  final bool isInterSessionGap;

  Duration get duration => endAt.difference(startAt);
}

class SleepObservationTimeline {
  const SleepObservationTimeline({
    required this.segments,
    required this.sessionSpan,
    required this.hasStages,
    required this.boundsAdjusted,
  });

  static const empty = SleepObservationTimeline(
    segments: [],
    sessionSpan: Duration.zero,
    hasStages: false,
    boundsAdjusted: false,
  );

  /// Ordered and non-overlapping.
  final List<SleepTimelineSegment> segments;

  /// Total session time after clipping overlaps. Gaps are excluded.
  final Duration sessionSpan;
  final bool hasStages;
  final bool boundsAdjusted;

  bool get hasInterSessionGap =>
      segments.any((segment) => segment.isInterSessionGap);
}

/// Lays out every session of [records] in time order.
///
/// Unstaged session time is unclassified and gaps between sessions are wake.
/// Overlaps keep the earlier interval and set [SleepObservationTimeline.boundsAdjusted].
SleepObservationTimeline buildSleepObservationTimeline(
  Iterable<ExternalSleepRecord> records,
) {
  final sessions = [
    for (final record in records)
      if (!record.isDeleted) ...record.sessions,
  ]..sort(_compareSessions);
  if (sessions.isEmpty) return SleepObservationTimeline.empty;

  final segments = <SleepTimelineSegment>[];
  var sessionSpan = Duration.zero;
  var hasStages = false;
  var adjusted = false;
  DateTime? cursor;

  for (final session in sessions) {
    var sessionStart = session.startAt;
    final sessionEnd = session.endAt;
    final previousEnd = cursor;
    if (previousEnd != null) {
      if (sessionStart.isAfter(previousEnd)) {
        segments.add(
          SleepTimelineSegment(
            startAt: previousEnd,
            endAt: sessionStart,
            category: SleepStageCategory.wake,
            isInterSessionGap: true,
          ),
        );
      } else if (sessionStart.isBefore(previousEnd)) {
        adjusted = true;
        sessionStart = previousEnd;
      }
    }
    if (!sessionEnd.isAfter(sessionStart)) {
      if (sessionEnd.isBefore(sessionStart)) adjusted = true;
      continue;
    }

    sessionSpan += sessionEnd.difference(sessionStart);
    var position = sessionStart;
    final stages = [...session.stages]..sort(_compareStages);
    for (final stage in stages) {
      hasStages = true;
      final start = _later(stage.startAt, position);
      final end = _earlier(stage.endAt, sessionEnd);
      if (stage.startAt.isBefore(position) || stage.endAt.isAfter(sessionEnd)) {
        adjusted = true;
      }
      if (!end.isAfter(start)) continue;
      if (start.isAfter(position)) {
        segments.add(_unclassified(position, start));
      }
      segments.add(
        SleepTimelineSegment(
          startAt: start,
          endAt: end,
          category: stage.stageType.category,
          stageType: stage.stageType,
        ),
      );
      position = end;
    }
    if (sessionEnd.isAfter(position)) {
      segments.add(_unclassified(position, sessionEnd));
    }
    cursor = sessionEnd;
  }

  return SleepObservationTimeline(
    segments: List.unmodifiable(segments),
    sessionSpan: sessionSpan,
    hasStages: hasStages,
    boundsAdjusted: adjusted,
  );
}

class PersistentSleepOnset {
  const PersistentSleepOnset({
    required this.detectedOnsetAt,
    required this.fragmented,
    required this.noPersistentSleep,
  });

  final DateTime? detectedOnsetAt;

  /// Shorter sleep came before the detected onset.
  final bool fragmented;

  /// Stages exist but no continuous sleep reached [persistentSleepMinimum].
  final bool noPersistentSleep;
}

/// `lps10.v1`. Without stages the onset is null; provider bedtime is never used.
PersistentSleepOnset detectPersistentSleepOnset(
  SleepObservationTimeline timeline,
) {
  if (!timeline.hasStages) {
    return const PersistentSleepOnset(
      detectedOnsetAt: null,
      fragmented: false,
      noPersistentSleep: false,
    );
  }
  var hadShorterSleep = false;
  for (final run in _sleepRuns(timeline.segments)) {
    if (run.$2.difference(run.$1) >= persistentSleepMinimum) {
      return PersistentSleepOnset(
        detectedOnsetAt: run.$1,
        fragmented: hadShorterSleep,
        noPersistentSleep: false,
      );
    }
    hadShorterSleep = true;
  }
  return const PersistentSleepOnset(
    detectedOnsetAt: null,
    fragmented: false,
    noPersistentSleep: true,
  );
}

/// End of the last sleep stage. Trailing wake makes it earlier than the
/// provider-reported end.
DateTime? calculateStageDerivedLastSleepEndAt(
  SleepObservationTimeline timeline,
) {
  for (final segment in timeline.segments.reversed) {
    if (segment.category == SleepStageCategory.sleep) return segment.endAt;
  }
  return null;
}

/// Latest provider end among [records], ignoring tombstones.
DateTime? calculateProviderReportedEndAt(
  Iterable<ExternalSleepRecord> records,
) {
  DateTime? latest;
  for (final record in records) {
    if (record.isDeleted) continue;
    if (latest == null || record.endAt.isAfter(latest)) latest = record.endAt;
  }
  return latest;
}

class WearableSleepMetrics {
  const WearableSleepMetrics({
    required this.sensorRecords,
    required this.detectedOnsetAt,
    required this.stageDerivedLastSleepEndAt,
    required this.providerReportedEndAt,
    required this.hybridSol,
    required this.stageWaso,
    required this.unclassifiedInWasoWindow,
    required this.stageSleepSum,
    required this.vendorTst,
    required this.hybridTerminalWake,
    required this.stageCoverage,
    required this.qualityFlags,
  });

  /// Records the values were computed from, after the sensor filter.
  final List<ExternalSleepRecord> sensorRecords;
  final DateTime? detectedOnsetAt;
  final DateTime? stageDerivedLastSleepEndAt;
  final DateTime? providerReportedEndAt;

  /// `detectedOnsetAt − attemptSleepAt`.
  final Duration? hybridSol;

  /// Wake inside `[detectedOnsetAt, stageDerivedLastSleepEndAt]`, including
  /// gaps between sessions. Unclassified time is reported separately.
  final Duration? stageWaso;
  final Duration? unclassifiedInWasoWindow;

  /// Sleep stages within the observed sessions. With low coverage this is
  /// the observed part, not a total sleep time.
  final Duration? stageSleepSum;
  final Duration? vendorTst;

  /// `outOfBedAt − stageDerivedLastSleepEndAt`.
  final Duration? hybridTerminalWake;

  /// Classified stage time divided by session time.
  final double? stageCoverage;
  final Set<WearableSleepQualityFlag> qualityFlags;

  String get algorithmVersion => wearableSleepMetricsVersion;
}

/// Computes sensor metrics from the active linked records of one episode.
///
/// Records that are not sensor measurements (§4) are left out, so a sleep
/// typed into a vendor app never becomes a sensor value. [manual] supplies
/// the attempt and out-of-bed times for the hybrid metrics.
WearableSleepMetrics calculateWearableSleepMetrics({
  required Iterable<ExternalSleepRecord> activeRecords,
  SleepSession? manual,
}) {
  final flags = <WearableSleepQualityFlag>{};
  final sensorRecords = <ExternalSleepRecord>[];
  for (final record in activeRecords) {
    if (record.isDeleted) continue;
    final measurement = classifySleepMeasurement(record);
    if (!measurement.isSensorMeasurement) continue;
    if (measurement == SleepMeasurementClass.sensorInferred) {
      flags.add(WearableSleepQualityFlag.sensorInferred);
    }
    sensorRecords.add(record);
  }

  final timeline = buildSleepObservationTimeline(sensorRecords);
  if (timeline.hasInterSessionGap) {
    flags.add(WearableSleepQualityFlag.interSessionGap);
  }
  if (timeline.boundsAdjusted) {
    flags.add(WearableSleepQualityFlag.stageBoundsAdjusted);
  }

  final onset = detectPersistentSleepOnset(timeline);
  if (onset.fragmented) flags.add(WearableSleepQualityFlag.fragmentedOnset);
  if (onset.noPersistentSleep) {
    flags.add(WearableSleepQualityFlag.noPersistentSleep);
  }
  final onsetAt = onset.detectedOnsetAt;
  final lastSleepEnd = calculateStageDerivedLastSleepEndAt(timeline);

  final coverage = _stageCoverage(timeline);
  if (coverage != null && coverage < lowStageCoverageThreshold) {
    flags.add(WearableSleepQualityFlag.lowStageCoverage);
  }

  Duration? hybridSol;
  final attempt = manual?.attemptSleepAt;
  if (onsetAt != null && attempt != null) {
    final latency = onsetAt.difference(attempt);
    if (latency.isNegative) {
      flags.add(WearableSleepQualityFlag.onsetBeforeAttempt);
    } else {
      hybridSol = latency;
    }
  }

  Duration? terminalWake;
  final outOfBed = manual?.outOfBedAt;
  if (lastSleepEnd != null && outOfBed != null) {
    final duration = outOfBed.difference(lastSleepEnd);
    if (duration.isNegative) {
      flags.add(WearableSleepQualityFlag.wakeAfterOutOfBed);
    } else {
      terminalWake = duration;
    }
  }

  Duration? stageWaso;
  Duration? unclassified;
  if (onsetAt != null && lastSleepEnd != null) {
    stageWaso = _sumWithin(
      timeline,
      onsetAt,
      lastSleepEnd,
      SleepStageCategory.wake,
    );
    unclassified = _sumWithin(
      timeline,
      onsetAt,
      lastSleepEnd,
      SleepStageCategory.unclassified,
    );
  }

  return WearableSleepMetrics(
    sensorRecords: List.unmodifiable(sensorRecords),
    detectedOnsetAt: onsetAt,
    stageDerivedLastSleepEndAt: lastSleepEnd,
    providerReportedEndAt: calculateProviderReportedEndAt(sensorRecords),
    hybridSol: hybridSol,
    stageWaso: stageWaso,
    unclassifiedInWasoWindow: unclassified,
    stageSleepSum: timeline.hasStages
        ? _sumCategory(timeline, SleepStageCategory.sleep)
        : null,
    vendorTst: _vendorTotal(sensorRecords),
    hybridTerminalWake: terminalWake,
    stageCoverage: coverage,
    qualityFlags: Set.unmodifiable(flags),
  );
}

double? _stageCoverage(SleepObservationTimeline timeline) {
  if (timeline.sessionSpan <= Duration.zero) return null;
  var classified = Duration.zero;
  for (final segment in timeline.segments) {
    if (segment.stageType == null) continue;
    if (segment.category == SleepStageCategory.unclassified) continue;
    classified += segment.duration;
  }
  return classified.inMicroseconds / timeline.sessionSpan.inMicroseconds;
}

Duration? _vendorTotal(List<ExternalSleepRecord> records) {
  if (records.isEmpty) return null;
  var total = Duration.zero;
  for (final record in records) {
    final duration = record.vendorSleepDuration;
    if (duration == null) return null;
    total += duration;
  }
  return total;
}

Duration _sumCategory(
  SleepObservationTimeline timeline,
  SleepStageCategory category,
) {
  var total = Duration.zero;
  for (final segment in timeline.segments) {
    if (segment.category == category) total += segment.duration;
  }
  return total;
}

Duration _sumWithin(
  SleepObservationTimeline timeline,
  DateTime start,
  DateTime end,
  SleepStageCategory category,
) {
  var total = Duration.zero;
  for (final segment in timeline.segments) {
    if (segment.category != category) continue;
    final from = _later(segment.startAt, start);
    final to = _earlier(segment.endAt, end);
    if (to.isAfter(from)) total += to.difference(from);
  }
  return total;
}

/// Continuous sleep runs as (start, end). Wake or unclassified time breaks a run.
List<(DateTime, DateTime)> _sleepRuns(List<SleepTimelineSegment> segments) {
  final runs = <(DateTime, DateTime)>[];
  DateTime? runStart;
  DateTime? runEnd;
  for (final segment in segments) {
    final isSleep = segment.category == SleepStageCategory.sleep;
    if (isSleep && runEnd != null && segment.startAt.isAtSameMomentAs(runEnd)) {
      runEnd = segment.endAt;
      continue;
    }
    if (runStart != null) runs.add((runStart, runEnd!));
    runStart = isSleep ? segment.startAt : null;
    runEnd = isSleep ? segment.endAt : null;
  }
  if (runStart != null) runs.add((runStart, runEnd!));
  return runs;
}

SleepTimelineSegment _unclassified(DateTime start, DateTime end) =>
    SleepTimelineSegment(
      startAt: start,
      endAt: end,
      category: SleepStageCategory.unclassified,
    );

int _compareSessions(ExternalSleepSession a, ExternalSleepSession b) {
  final byStart = a.startAt.compareTo(b.startAt);
  return byStart != 0 ? byStart : a.endAt.compareTo(b.endAt);
}

int _compareStages(ExternalSleepStage a, ExternalSleepStage b) {
  final byStart = a.startAt.compareTo(b.startAt);
  return byStart != 0 ? byStart : a.endAt.compareTo(b.endAt);
}

DateTime _later(DateTime a, DateTime b) => a.isAfter(b) ? a : b;

DateTime _earlier(DateTime a, DateTime b) => a.isBefore(b) ? a : b;
