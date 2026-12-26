import 'dart:math' as math;

import 'package:health_sleep/health_sleep.dart';

import 'pilot_daily_model.dart';

typedef SleepPeriod = ({Duration start, Duration end});

/// Sleep occurring between consecutive device-local midnights, irrespective of
/// the wake date used to store diaries, source choices and optional events.
class DailySleep {
  const DailySleep._(
    this.minimum,
    this.maximum,
    this.hasData,
    this.hasIncomplete,
    this.hasUntimedNap,
    this.periods,
  );

  final Duration minimum;
  final Duration maximum;
  final bool hasData;
  final bool hasIncomplete;
  final bool hasUntimedNap;

  /// Elapsed times since midnight. Only populated when the complete timeline
  /// can be drawn against a regular 24-hour clock without guessing timestamps.
  final List<SleepPeriod> periods;
  bool get isRange => minimum != maximum;

  /// A missing record or an unresolved range must not become a zero in a chart.
  Duration? get total => hasData && !isRange ? minimum : null;
}

/// Half-open intervals on a single timeline, in microseconds since the epoch.
typedef _Span = ({int start, int end});

_Span _span(DateTime start, DateTime end) =>
    (start: start.microsecondsSinceEpoch, end: end.microsecondsSinceEpoch);

List<_Span> _union(List<_Span> spans) {
  spans.sort((a, b) => a.start.compareTo(b.start));
  final result = <_Span>[];
  for (final span in spans) {
    if (span.end <= span.start) continue;
    if (result.isEmpty || result.last.end < span.start) {
      result.add(span);
    } else if (span.end > result.last.end) {
      result.last = (start: result.last.start, end: span.end);
    }
  }
  return result;
}

int _length(Iterable<_Span> spans) =>
    spans.fold(0, (length, span) => length + span.end - span.start);

/// Input is ordered and disjoint. Jump directly to the first possible overlap.
List<_Span> _within(List<_Span> spans, _Span day) {
  var lo = 0;
  var hi = spans.length;
  while (lo < hi) {
    final mid = (lo + hi) ~/ 2;
    if (spans[mid].end <= day.start) {
      lo = mid + 1;
    } else {
      hi = mid;
    }
  }
  return [
    for (var i = lo; i < spans.length && spans[i].start < day.end; i++)
      (
        start: math.max(day.start, spans[i].start),
        end: math.min(day.end, spans[i].end),
      ),
  ];
}

class _DiarySleep {
  _DiarySleep(this.windows, this.unplacedAwake);

  final List<_Span> windows;
  final int unplacedAwake;
  late final int asleep = _length(windows) - unplacedAwake;

  static _DiarySleep? from(SleepSession session) {
    final start = calculateEstimatedSleepAt(session);
    final wake = session.finalWakeAt;
    final awake = calculateAwakeTime(session);
    if (start == null ||
        wake == null ||
        awake == null ||
        calculateEstimatedTotalSleepTime(session) == null) {
      return null;
    }
    // Remove precisely timed awakenings first. Older records may give only a
    // duration, which cannot be assigned to either side of midnight by fiat.
    final timed = session.awakenings.where((a) => a.wokeAt != null).toList()
      ..sort((a, b) => a.wokeAt!.compareTo(b.wokeAt!));
    var cursor = start;
    var unplaced = awake;
    final windows = <_Span>[];
    for (final event in timed) {
      if (cursor.isBefore(event.wokeAt!)) {
        windows.add(_span(cursor, event.wokeAt!));
      }
      cursor = event.resolvedFellAsleepAt!;
      unplaced -= event.returnToSleepDuration!;
    }
    if (cursor.isBefore(wake)) windows.add(_span(cursor, wake));
    return _DiarySleep(windows, unplaced.inMicroseconds);
  }
}

class DailySleepIndex {
  DailySleepIndex(
    PilotSnapshot records,
    DateTime now, {
    required bool Function(SleepSession session) prefersDiary,
  }) {
    final spans = <_Span>[];
    final incomplete = <_Span>[];
    final diaries = <String, _DiarySleep>{};
    for (final session in records.sessions) {
      // A separate nap belongs to the diary even when the watch supplies
      // that diary's overnight interval.
      _collectNap(session, now, spans);
      if (session.finalWakeAt?.isAfter(now) == true) continue;
      final sleep = _DiarySleep.from(session);
      if (sleep != null) diaries[session.id] = sleep;
    }

    final replaced = <String>{};
    for (final item in records.episodes) {
      final episode = item.episode;
      if (episode.end.isAfter(now)) continue;
      if (!episode.hasMeasuredSleep) {
        if (!diaries.containsKey(item.sessionId)) {
          incomplete.add(_span(episode.start, episode.end));
        }
        continue;
      }
      // A user can associate an afternoon nap with a morning diary. Only a
      // linked, overlapping interval can replace another measurement.
      final linked = records.session(item.sessionId);
      if (linked != null && PilotSnapshot.overlaps(linked, episode)) {
        if (diaries.containsKey(linked.id) && prefersDiary(linked)) continue;
        replaced.add(linked.id);
      }
      for (final sample in episode.samples) {
        if (sample.stage.isAsleep) spans.add(_span(sample.start, sample.end));
      }
    }

    for (final session in records.sessions) {
      if (replaced.contains(session.id)) continue;
      final wake = session.finalWakeAt;
      if (wake != null && wake.isAfter(now)) continue;
      final diary = diaries[session.id];
      if (diary == null) {
        final start =
            calculateEstimatedSleepAt(session) ??
            PilotSnapshot.sessionStart(session);
        if (start != null && wake != null && start.isBefore(wake)) {
          incomplete.add(_span(start, wake));
        } else if (start != null || wake != null) {
          _missingDates.add(pilotDate(session.sleepDate));
        }
      } else if (diary.unplacedAwake == 0) {
        spans.addAll(diary.windows);
      } else {
        _uncertain.add(diary);
      }
    }
    _known = _union(spans);
    _incomplete = _union(incomplete);
    // Resolve claims in a stable order even after restoring an export.
    _uncertain.sort((a, b) {
      final start = a.windows.first.start.compareTo(b.windows.first.start);
      if (start != 0) return start;
      final end = a.windows.last.end.compareTo(b.windows.last.end);
      return end == 0 ? a.unplacedAwake.compareTo(b.unplacedAwake) : end;
    });
  }

  late final List<_Span> _known;
  late final List<_Span> _incomplete;
  final _uncertain = <_DiarySleep>[];
  final _missingDates = <DateTime>{};
  final _untimedNaps = <DateTime>{};
  final _cache = <DateTime, DailySleep>{};

  void _collectNap(SleepSession session, DateTime now, List<_Span> spans) {
    final minutes = session.napMinutes;
    final end = session.napEndAt;
    if (minutes == null || minutes <= 0) return;
    final amount = Duration(minutes: minutes);
    if (end != null) {
      if (!end.isAfter(now)) spans.add(_span(end.subtract(amount), end));
      return;
    }
    // A minutes-only nap can be placed on the diary date, but we cannot
    // tell whether another source already measured part or all of it.
    final date = pilotDate(session.sleepDate);
    if (date.isAfter(now)) return;
    final next = DateTime(date.year, date.month, date.day + 1);
    final window = _span(date, next.isAfter(now) ? now : next);
    final outsideNap = window.end - window.start - amount.inMicroseconds;
    if (outsideNap < 0) {
      _missingDates.add(date);
      return;
    }
    _untimedNaps.add(date);
    _uncertain.add(_DiarySleep([window], outsideNap));
  }

  DailySleep day(DateTime date) {
    final key = pilotDate(date);
    return _cache.putIfAbsent(key, () => _measure(key));
  }

  DailySleep _measure(DateTime date) {
    // Construct the next civil midnight: a local day can be 23 or 25 hours.
    final day = _span(date, DateTime(date.year, date.month, date.day + 1));
    final missing =
        _missingDates.contains(date) || _within(_incomplete, day).isNotEmpty;
    var possible = _within(_known, day);
    var canDraw = day.end - day.start == Duration.microsecondsPerDay;
    var covered = _length(possible);
    var minimum = covered;
    var maximum = covered;
    for (final diary in _uncertain) {
      final windows = _within(diary.windows, day);
      if (windows.isEmpty) continue;
      canDraw = false;
      final capacity = _length(windows);
      possible = _union([...possible, ...windows]);
      final combined = _length(possible);
      // Only the newly covered portion is guaranteed to add time. The
      // unlocated awake minutes could have occurred anywhere in the diary.
      final guaranteed = math.max(0, combined - covered - diary.unplacedAwake);
      minimum = math.max(minimum + guaranteed, capacity - diary.unplacedAwake);
      maximum = math.min(combined, maximum + math.min(capacity, diary.asleep));
      covered = combined;
    }
    return DailySleep._(
      Duration(microseconds: minimum),
      Duration(microseconds: maximum),
      possible.isNotEmpty,
      missing,
      _untimedNaps.contains(date),
      canDraw
          ? List.unmodifiable([
              for (final span in possible)
                (
                  start: Duration(microseconds: span.start - day.start),
                  end: Duration(microseconds: span.end - day.start),
                ),
            ])
          : const [],
    );
  }
}
