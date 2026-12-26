import 'package:health_sleep/health_sleep.dart';

class SleepRoutineItem {
  const SleepRoutineItem({
    required this.id,
    required this.title,
    this.minuteOfDay,
  });

  final String id;
  final String title;
  final int? minuteOfDay;

  factory SleepRoutineItem.fromJson(Map<String, Object?> json) =>
      SleepRoutineItem(
        id: json['id'] as String,
        title: json['title'] as String,
        minuteOfDay: json['minute_of_day'] as int?,
      );

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'minute_of_day': minuteOfDay,
  };
}

class SleepPlan {
  SleepPlan({
    required this.goalMinutes,
    required this.wakeMinuteOfDay,
    this.sleepLatencyMinutes,
    this.awakeMinutes,
    List<SleepRoutineItem> routines = const [],
  }) : routines = List.unmodifiable(routines) {
    final ids = <String>{};
    if (goalMinutes <= 0 ||
        !isClockMinute(goalMinutes) ||
        !isClockMinute(wakeMinuteOfDay) ||
        !isClockMinute(sleepLatencyMinutes ?? 0) ||
        !isClockMinute(awakeMinutes ?? 0) ||
        routines.any(
          (item) =>
              !ids.add(item.id) ||
              item.id.isEmpty ||
              item.title.trim().isEmpty ||
              !isClockMinute(item.minuteOfDay ?? 0),
        )) {
      throw const FormatException('Invalid sleep plan');
    }
  }

  static const minutesPerDay = 24 * 60;
  static bool isClockMinute(int minute) =>
      minute >= 0 && minute < minutesPerDay;

  final int goalMinutes;
  final int wakeMinuteOfDay;
  final int? sleepLatencyMinutes;
  final int? awakeMinutes;
  final List<SleepRoutineItem> routines;

  Duration get goal => Duration(minutes: goalMinutes);

  factory SleepPlan.fromJson(Map<String, Object?> json) {
    if (json['version'] != 1) {
      throw const FormatException('Unsupported sleep plan');
    }
    return SleepPlan(
      goalMinutes: json['goal_minutes'] as int,
      wakeMinuteOfDay: json['wake_minute_of_day'] as int,
      sleepLatencyMinutes: json['sleep_latency_minutes'] as int?,
      awakeMinutes: json['awake_minutes'] as int?,
      routines: (json['routines'] as List<Object?>)
          .map(
            (item) => SleepRoutineItem.fromJson(item as Map<String, Object?>),
          )
          .toList(),
    );
  }

  Map<String, Object?> toJson() => {
    'version': 1,
    'goal_minutes': goalMinutes,
    'wake_minute_of_day': wakeMinuteOfDay,
    'sleep_latency_minutes': sleepLatencyMinutes,
    'awake_minutes': awakeMinutes,
    'routines': routines.map((item) => item.toJson()).toList(),
  };

  DateTime nextWakeAfter(DateTime instant, {bool wokeToday = false}) {
    final now = instant.toLocal();
    DateTime onDay(int day) => DateTime(
      now.year,
      now.month,
      day,
      wakeMinuteOfDay ~/ 60,
      wakeMinuteOfDay % 60,
    );
    final today = onDay(now.day);
    return !wokeToday && today.isAfter(now) ? today : onDay(now.day + 1);
  }
}

typedef SleepPlanEstimate = ({int? minutes, int observedDays, bool manual});

class SleepPlanSchedule {
  SleepPlanSchedule._(this.wakeAt, this.latency, this.awake, this.goalMinutes);

  factory SleepPlanSchedule.resolve(
    SleepPlan plan,
    DateTime now,
    Iterable<SleepSession> records, {
    bool wokeToday = false,
  }) {
    final local = now.toLocal();
    final firstDay = DateTime(
      local.year,
      local.month,
      local.day - historyDays + 1,
    );
    final lastDay = DateTime(local.year, local.month, local.day);
    final dates = <DateTime, List<SleepSession>>{};
    for (final entry in records) {
      final wake = entry.finalWakeAt;
      final date = DateTime(
        entry.sleepDate.year,
        entry.sleepDate.month,
        entry.sleepDate.day,
      );
      if (wake == null ||
          wake.isAfter(now) ||
          date.isBefore(firstDay) ||
          date.isAfter(lastDay)) {
        continue;
      }
      (dates[date] ??= []).add(entry);
    }
    // Ambiguous days are excluded, so multiple entries cannot overcount a day.
    final nights = dates.values
        .where((entries) => entries.length == 1)
        .map((entries) => entries.single)
        .toList();
    final latency = _estimate(
      plan.sleepLatencyMinutes,
      nights.map((night) {
        final onset = calculateEstimatedSleepAt(night);
        return onset != null && !onset.isAfter(night.finalWakeAt!)
            ? calculateSleepLatency(night)
            : null;
      }),
    );
    final awake = _estimate(
      plan.awakeMinutes,
      nights.map(
        (night) => calculateEstimatedTotalSleepTime(night) != null
            ? calculateAwakeTime(night)
            : null,
      ),
    );
    return SleepPlanSchedule._(
      plan.nextWakeAfter(now, wokeToday: wokeToday),
      latency,
      awake,
      plan.goalMinutes,
    );
  }

  static const historyDays = 14;
  static const minimumObservedDays = 4;

  final DateTime wakeAt;
  final SleepPlanEstimate latency;
  final SleepPlanEstimate awake;
  final int goalMinutes;

  int? get _totalMinutes {
    final latencyMinutes = latency.minutes;
    final awakeMinutes = awake.minutes;
    if (latencyMinutes == null || awakeMinutes == null) return null;
    return goalMinutes + latencyMinutes + awakeMinutes;
  }

  bool get exceedsDay => (_totalMinutes ?? 0) >= SleepPlan.minutesPerDay;

  DateTime? get attemptAt {
    final minutes = _totalMinutes;
    if (minutes == null || minutes >= SleepPlan.minutesPerDay) return null;
    return wakeAt.subtract(Duration(minutes: minutes));
  }

  static SleepPlanEstimate _estimate(int? manual, Iterable<Duration?> values) {
    if (manual != null) return (minutes: manual, observedDays: 0, manual: true);
    var count = 0;
    var micros = 0;
    for (final value in values.whereType<Duration>()) {
      if (value.isNegative || value >= const Duration(days: 1)) continue;
      count++;
      micros += value.inMicroseconds;
    }
    return (
      minutes: count < minimumObservedDays
          ? null
          : (micros / count / Duration.microsecondsPerMinute).round(),
      observedDays: count,
      manual: false,
    );
  }
}
