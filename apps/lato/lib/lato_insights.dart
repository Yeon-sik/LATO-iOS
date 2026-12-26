import 'pilot_daily_model.dart';
import 'pilot_week.dart';
import 'sleep_evidence.dart';
import 'sleep_plan_store.dart';

enum SleepBand {
  underSix('6시간 미만'),
  six('6시간 이상 7시간 미만'),
  seven('7시간 이상 8시간 미만'),
  eightPlus('8시간 이상');

  const SleepBand(this.label);
  final String label;

  static SleepBand forDuration(Duration value) => switch (value.inHours) {
    < 6 => underSix,
    6 => six,
    7 => seven,
    _ => eightPlus,
  };
}

class FeelingSummary {
  FeelingSummary(List<DayReview> days)
    : morning = WeekMetricSummary(ReviewMetric.refreshment, days),
      daytime = WeekMetricSummary(ReviewMetric.comparable, days);

  final WeekMetricSummary morning;
  final WeekMetricSummary daytime;

  bool get ready => morning.median != null || daytime.median != null;

  bool comparableWith(FeelingSummary other) =>
      (morning.median != null && other.morning.median != null) ||
      (daytime.median != null && other.daytime.median != null);
}

typedef RoutineComparison = ({
  String title,
  FeelingSummary done,
  FeelingSummary skipped,
});

class LatoInsights {
  LatoInsights._(this.start, this.end, this.bands, this._days);

  final DateTime start;
  final DateTime end;
  final Map<SleepBand, FeelingSummary> bands;
  final Map<DateTime, DayReview> _days;

  factory LatoInsights.from(SleepEvidenceSnapshot snapshot, DateTime date) {
    final end = pilotDate(date);
    final start = pilotDate(reviewDate(end, -27));
    final byDate = <DateTime, List<PilotFeeling>>{};
    for (final feeling in snapshot.records.feelings) {
      if (feeling.metric != 'refreshment' && feeling.metric != 'sleepiness') {
        continue;
      }
      final day = pilotDate(feeling.date);
      if (day.isBefore(start) || day.isAfter(end)) continue;
      if (feeling.status != 'confirmed' && feeling.status != 'auto') continue;
      (byDate[day] ??= []).add(feeling);
    }

    final days = <DateTime, DayReview>{};
    final grouped = <SleepBand, List<DayReview>>{};
    for (final entry in byDate.entries) {
      final sleep = snapshot.day(entry.key);
      final total = sleep.representative?.total;
      if (total == null) continue;
      // A matching date alone cannot tie a nap or a second diary to main sleep.
      final linked = entry.value.where((feeling) {
        if (feeling.wakeAt == null ||
            feeling.observedAt?.isBefore(feeling.wakeAt!) == true) {
          return false;
        }
        return sleep.measurements.any(
          (source) =>
              (source.diary != null && source.diary!.id == feeling.sessionId) ||
              source.episode?.memberIds.contains(feeling.watchAnchor) == true,
        );
      }).toList();
      if (linked.isEmpty) continue;
      final review = DayReview.from(
        PilotDay(entry.key, const [], const [], linked, const []),
        snapshot.now,
      );
      if (review.metrics[ReviewMetric.refreshment]!.value == null &&
          review.metrics[ReviewMetric.comparable]!.value == null) {
        continue;
      }
      days[entry.key] = review;
      (grouped[SleepBand.forDuration(total)] ??= []).add(review);
    }
    return LatoInsights._(start, end, {
      for (final band in SleepBand.values)
        if (grouped[band] case final values?) band: FeelingSummary(values),
    }, days);
  }

  List<RoutineComparison> compareRoutines(List<RoutineAnswer> answers) {
    final groups = <(String, String), Map<bool, List<DayReview>>>{};
    for (final answer in answers) {
      final day = _days[pilotDate(answer.date)];
      if (day == null) continue;
      // A renamed routine may describe a different behavior.
      final group = groups[(answer.id, answer.title)] ??= {};
      (group[answer.done] ??= []).add(day);
    }
    final results = <RoutineComparison>[];
    for (final group in groups.entries) {
      final done = FeelingSummary(group.value[true] ?? const []);
      final skipped = FeelingSummary(group.value[false] ?? const []);
      if (done.comparableWith(skipped)) {
        results.add((title: group.key.$2, done: done, skipped: skipped));
      }
    }
    return results;
  }
}
