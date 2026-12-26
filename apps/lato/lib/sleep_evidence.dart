import 'package:health_sleep/health_sleep.dart';

import 'daily_sleep.dart';
import 'pilot_daily_model.dart';

enum SleepEvidenceSource {
  watch('watch', '워치 추정 수면'),
  diary('diary', '내 기록 기준 수면');

  const SleepEvidenceSource(this.key, this.label);

  final String key;
  final String label;
}

typedef SleepSourceChoice = ({SleepEvidenceSource source, String recordId});

class SleepMeasurement {
  const SleepMeasurement._({
    required this.source,
    this.diary,
    this.episode,
    this.timeInBed,
    this.total,
    this.upperBound,
    this.recordedInterval,
  });

  factory SleepMeasurement.diary(SleepSession entry, DateTime now) {
    final wake = entry.finalWakeAt;
    final complete = wake != null && !wake.isAfter(now);
    final start = entry.attemptSleepAt;
    final validAwakenings =
        validateSleepAwakenings(
              entry.awakenings,
              estimatedSleepAt: calculateEstimatedSleepAt(entry),
              finalWakeAt: wake,
            ) ==
            null &&
        (entry.awakenings.isNotEmpty || (entry.awakeMinutesTotal ?? 0) >= 0);
    final unknownAwake = validAwakenings && calculateAwakeTime(entry) == null;
    return SleepMeasurement._(
      source: SleepEvidenceSource.diary,
      diary: entry,
      timeInBed: calculateTimeInBed(entry),
      recordedInterval: complete && start != null && wake.isAfter(start)
          ? wake.difference(start)
          : null,
      total: complete && !unknownAwake
          ? calculateEstimatedTotalSleepTime(entry)
          : null,
      upperBound: complete && unknownAwake
          ? calculateEstimatedSleepWindow(entry)
          : null,
    );
  }

  SleepMeasurement.watch(PilotEpisode item, DateTime now)
    : this._(
        source: SleepEvidenceSource.watch,
        episode: item,
        total: item.episode.hasMeasuredSleep && !item.episode.end.isAfter(now)
            ? item.episode.asleep
            : null,
      );

  final SleepEvidenceSource source;
  final SleepSession? diary;
  final PilotEpisode? episode;
  final Duration? timeInBed;
  final Duration? total;
  final Duration? upperBound;

  /// Elapsed clock time only. Never use it for sleep totals or averages.
  final Duration? recordedInterval;

  String get recordId => diary?.id ?? episode!.anchorId;
  DateTime? get end => diary?.finalWakeAt ?? episode?.episode.sleepEnd;
  SleepSourceChoice get choice => (source: source, recordId: recordId);

  bool matches(SleepSourceChoice choice) =>
      source == choice.source &&
      (recordId == choice.recordId ||
          episode?.memberIds.contains(choice.recordId) == true);
}

class DaySleepEvidence {
  const DaySleepEvidence._({
    required this.date,
    required this.measurements,
    required this.otherMeasurements,
    required this.representative,
    required this.choice,
    required this.needsComparison,
  });

  factory DaySleepEvidence.from(
    PilotDay day,
    DateTime now, {
    SleepSourceChoice? choice,
  }) {
    // Pair only sources that the existing episode resolver linked on this day.
    // In particular, a neighboring date and a user-marked nap keep their data.
    final groups = <List<SleepMeasurement>>[];
    final diaryGroups = <String, List<SleepMeasurement>>{};
    final napDiaryIds = {
      for (final episode in day.episodes)
        if (episode.kind == 'nap' && episode.sessionId != null)
          episode.sessionId!,
    };
    final mainDiaryIds = {
      for (final episode in day.episodes)
        if (episode.kind == 'main' && episode.sessionId != null)
          episode.sessionId!,
    };
    for (final diary in day.sessions) {
      if (napDiaryIds.contains(diary.id) && !mainDiaryIds.contains(diary.id)) {
        continue;
      }
      final group = [SleepMeasurement.diary(diary, now)];
      diaryGroups[diary.id] = group;
      groups.add(group);
    }
    for (final episode in day.episodes) {
      if (episode.kind == 'nap') continue;
      final measurement = SleepMeasurement.watch(episode, now);
      final group = diaryGroups[episode.sessionId];
      if (group == null) {
        groups.add([measurement]);
      } else {
        group.add(measurement);
      }
    }

    final candidates =
        [
          for (final group in groups)
            (
              group: group,
              // Watch is preferred only within a matched main sleep group.
              automatic:
                  _best(group, SleepEvidenceSource.watch) ??
                  _best(group, SleepEvidenceSource.diary),
              longest: _best(group)?.total,
              main: group.any((value) => value.episode?.kind == 'main'),
            ),
        ]..sort((a, b) {
          if (a.main != b.main) return a.main ? -1 : 1;
          final byLength = (b.longest ?? Duration.zero).compareTo(
            a.longest ?? Duration.zero,
          );
          if (byLength != 0) return byLength;
          return _compareEnd(
            a.automatic ?? a.group.first,
            b.automatic ?? b.group.first,
          );
        });
    final specifiedMain = candidates.where((candidate) => candidate.main);
    final mainCandidates = specifiedMain.isEmpty ? candidates : specifiedMain;
    final automatic = mainCandidates
        .where((candidate) => candidate.automatic != null)
        .firstOrNull;
    final selectedGroup = choice == null
        ? automatic
        : candidates
              .where(
                (candidate) =>
                    candidate.group.any((value) => value.matches(choice)),
              )
              .firstOrNull;
    final current = selectedGroup ?? automatic ?? mainCandidates.firstOrNull;
    final measurements = List<SleepMeasurement>.unmodifiable(
      current?.group ?? [],
    );
    final selected = choice == null
        ? automatic?.automatic
        : selectedGroup?.group
              .where((value) => value.matches(choice) && value.total != null)
              .firstOrNull;
    final watch = _best(measurements, SleepEvidenceSource.watch)?.total;
    final diary = _best(measurements, SleepEvidenceSource.diary)?.total;
    final different =
        watch != null &&
        diary != null &&
        (watch - diary).abs() >= const Duration(minutes: 30);

    return DaySleepEvidence._(
      date: day.date,
      measurements: measurements,
      otherMeasurements: List.unmodifiable([
        for (final candidate in candidates)
          if (!identical(candidate.group, current?.group)) ...candidate.group,
      ]),
      representative: selected,
      choice: choice,
      needsComparison:
          different ||
          day.episodes.any(
            (episode) =>
                episode.kind != 'nap' &&
                (episode.status == 'ambiguous' || episode.status == 'recheck'),
          ),
    );
  }

  final DateTime date;
  final List<SleepMeasurement> measurements;
  final List<SleepMeasurement> otherMeasurements;
  final SleepMeasurement? representative;
  final SleepSourceChoice? choice;
  final bool needsComparison;

  bool get choiceUnavailable => choice != null && representative == null;

  // A provisional result can be displayed without automatically advancing
  // the morning plan when the main sleep still needs confirmation.
  DateTime? get wakeForPlan {
    if (choice == null) {
      if (needsComparison) return null;
      if (otherMeasurements.isNotEmpty &&
          (representative?.episode?.kind != 'main' ||
              otherMeasurements.any((item) => item.episode?.kind == 'main'))) {
        return null;
      }
    }
    return (representative ?? partialDiary)?.end;
  }

  SleepMeasurement? get partialDiary {
    if (choiceUnavailable ||
        representative != null ||
        needsComparison ||
        otherMeasurements.isNotEmpty ||
        measurements.length != 1) {
      return null;
    }
    final only = measurements.single;
    return (only.recordedInterval?.inMinutes ?? 0) > 0 ? only : null;
  }

  static SleepMeasurement? _best(
    List<SleepMeasurement> group, [
    SleepEvidenceSource? source,
  ]) {
    final valid = group
        .where(
          (value) =>
              value.total != null && (source == null || source == value.source),
        )
        .toList();
    valid.sort((a, b) {
      final byLength = b.total!.compareTo(a.total!);
      return byLength == 0 ? _compareEnd(a, b) : byLength;
    });
    return valid.firstOrNull;
  }

  static int _compareEnd(SleepMeasurement a, SleepMeasurement b) {
    final byEnd = (a.end?.microsecondsSinceEpoch ?? 0x7fffffffffffffff)
        .compareTo(b.end?.microsecondsSinceEpoch ?? 0x7fffffffffffffff);
    return byEnd == 0 ? a.recordId.compareTo(b.recordId) : byEnd;
  }
}

class SleepEvidenceSnapshot {
  SleepEvidenceSnapshot(this.records, this._choices, this.now);

  final PilotSnapshot records;
  final Map<DateTime, SleepSourceChoice> _choices;
  final DateTime now;
  final _days = <DateTime, DaySleepEvidence>{};
  late final _daily = DailySleepIndex(
    records,
    now,
    prefersDiary: (session) {
      final choice = _choices[pilotDate(session.sleepDate)];
      return choice?.source == SleepEvidenceSource.diary &&
          choice?.recordId == session.id;
    },
  );

  DailySleep daily(DateTime date) => _daily.day(date);

  DaySleepEvidence day(DateTime date) {
    final key = pilotDate(date);
    return _days.putIfAbsent(
      key,
      () => DaySleepEvidence.from(records.day(key), now, choice: _choices[key]),
    );
  }

  SleepWeekEvidence lastSevenDays(DateTime end) => SleepWeekEvidence([
    for (var offset = -6; offset <= 0; offset++)
      day(DateTime(end.year, end.month, end.day + offset)),
  ]);
}

class SleepWeekEvidence {
  const SleepWeekEvidence(this.days);

  final List<DaySleepEvidence> days;

  Iterable<SleepMeasurement> get observations =>
      days.map((day) => day.representative).whereType<SleepMeasurement>();

  int get observedDays => observations.length;

  Set<SleepEvidenceSource> get sources =>
      observations.map((measurement) => measurement.source).toSet();

  Duration? get mean {
    final durations = observations.map((item) => item.total!.inMicroseconds);
    return durations.isEmpty
        ? null
        : Duration(
            microseconds: (durations.reduce((a, b) => a + b) / durations.length)
                .round(),
          );
  }
}
