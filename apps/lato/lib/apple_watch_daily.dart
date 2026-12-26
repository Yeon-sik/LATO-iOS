import 'apple_watch_sleep.dart';

class WatchSleepEpisode {
  WatchSleepEpisode._(this.samples, this.endSample);

  final List<WatchSleepSample> samples;
  DateTime get start => samples.first.start;
  final WatchSleepSample endSample;
  DateTime get end => endSample.end;
  // The device can start or finish recording while the user is awake.
  // Samples are sorted by start, but overlapping stages can end out of order.
  late final WatchSleepSample? sleepStartSample = samples
      .where((sample) => sample.stage.isAsleep)
      .firstOrNull;
  late final WatchSleepSample? sleepEndSample = samples
      .where((sample) => sample.stage.isAsleep)
      .fold<WatchSleepSample?>(
        null,
        (last, sample) =>
            last == null || sample.end.isAfter(last.end) ? sample : last,
      );
  DateTime? get sleepStart => sleepStartSample?.start;
  DateTime? get sleepEnd => sleepEndSample?.end;
  bool get hasMeasuredSleep => sleepStart != null;
  bool get sourceTimeZoneKnown => endSample.endOffsetMinutes != null;
  String get dateBasisLabel =>
      sourceTimeZoneKnown ? '마지막 구간의 기록 시간대' : '원본 시간대 미상 · UTC 기준';

  late final Duration asleep = _coveredDuration(
    samples.where((sample) => sample.stage.isAsleep),
  );
}

class WatchSleepDay {
  WatchSleepDay._(this.date, this.episodes);

  final DateTime date;
  final List<WatchSleepEpisode> episodes;
  bool get hasMeasuredSleep =>
      episodes.any((episode) => episode.hasMeasuredSleep);
  String get dateBasisLabel =>
      episodes.map((episode) => episode.dateBasisLabel).toSet().join(' / ');
  late final Duration asleep = episodes.fold(
    Duration.zero,
    (total, episode) => total + episode.asleep,
  );
  late final Map<WatchSleepStage, Duration> stageDurations = _measureStages();

  Map<WatchSleepStage, Duration> _measureStages() {
    final byStage = <WatchSleepStage, List<WatchSleepSample>>{};
    for (final sample in episodes.expand((episode) => episode.samples)) {
      (byStage[sample.stage] ??= []).add(sample);
    }
    return byStage.map(
      (stage, samples) => MapEntry(stage, _coveredDuration(samples)),
    );
  }

  bool get hasOverlappingSleepStages =>
      stageDurations.entries
          .where((entry) => entry.key.isAsleep)
          .fold(Duration.zero, (total, entry) => total + entry.value) >
      asleep;

  bool get hasConflictingWakeIntervals {
    final awake = stageDurations[WatchSleepStage.awake];
    if (awake == null || !hasMeasuredSleep) return false;
    final combined = _coveredDuration(
      episodes
          .expand((episode) => episode.samples)
          .where(
            (sample) =>
                sample.stage.isAsleep || sample.stage == WatchSleepStage.awake,
          ),
    );
    return combined < awake + asleep;
  }
}

Duration _coveredDuration(Iterable<WatchSleepSample> samples) {
  var total = Duration.zero;
  DateTime? coveredUntil;
  for (final sample in samples) {
    if (coveredUntil != null && !sample.end.isAfter(coveredUntil)) continue;
    final start = coveredUntil != null && coveredUntil.isAfter(sample.start)
        ? coveredUntil
        : sample.start;
    total += sample.end.difference(start);
    coveredUntil = sample.end;
  }
  return total;
}

/// A gap is an episode boundary, never a main-sleep or nap classification.
List<WatchSleepDay> groupWatchSleepByWakeDate(
  Iterable<WatchSleepSample> input,
) {
  const maxGap = Duration(minutes: 90);
  final byDate = <DateTime, List<WatchSleepEpisode>>{};
  var samples = <WatchSleepSample>[];
  WatchSleepSample? latest;

  void finishEpisode(WatchSleepSample last) {
    final calendar = last.displayEnd;
    final date = DateTime(calendar.year, calendar.month, calendar.day);
    (byDate[date] ??= []).add(WatchSleepEpisode._(samples, last));
    samples = [];
  }

  final sorted =
      input.where((sample) => sample.end.isAfter(sample.start)).toList()
        ..sort((a, b) {
          final byStart = a.start.compareTo(b.start);
          return byStart != 0 ? byStart : a.id.compareTo(b.id);
        });
  final seen = <String>{};
  for (final sample in sorted) {
    if (!seen.add(sample.id)) continue;
    if (latest != null && sample.start.difference(latest.end) > maxGap) {
      finishEpisode(latest);
    }
    samples.add(sample);
    if (latest == null || sample.end.isAfter(latest.end)) latest = sample;
  }
  if (latest != null) finishEpisode(latest);

  return byDate.entries
      .map((entry) => WatchSleepDay._(entry.key, entry.value))
      .toList()
    ..sort((a, b) => b.date.compareTo(a.date));
}
