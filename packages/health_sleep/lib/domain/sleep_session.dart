import 'sleep_awakening.dart';

class SleepSession {
  const SleepSession({
    required this.id,
    required this.sleepDate,
    required this.createdAt,
    required this.updatedAt,
    this.bedEnteredAt,
    this.lightsOutAt,
    this.estimatedSleepAt,
    this.attemptSleepAt,
    this.sleepLatencyMinutes,
    this.firstMorningWakeAt,
    this.firstMorningWakeReason,
    this.finalWakeAt,
    this.outOfBedAt,
    this.plannedWakeAt,
    this.plannedWakeDate,
    this.melatoninTakenAt,
    this.melatoninMg,
    this.awakeningCount,
    this.awakeMinutesTotal,
    this.awakenings = const [],
    this.napMinutes,
    this.napEndAt,
    this.subjectiveSleepQuality,
    this.morningRefreshment,
    this.morningSleepiness,
    this.disturbanceTags = const [],
    this.note,
  });

  final String id;

  /// Local calendar date derived from final wake, planned wake, or a temporary date.
  final DateTime sleepDate;

  final DateTime? bedEnteredAt;
  final DateTime? lightsOutAt;
  final DateTime? estimatedSleepAt;
  final DateTime? attemptSleepAt;
  final int? sleepLatencyMinutes;
  final DateTime? firstMorningWakeAt;
  final String? firstMorningWakeReason;
  final DateTime? finalWakeAt;
  final DateTime? outOfBedAt;
  final DateTime? plannedWakeAt;

  /// An explicitly chosen local target date, even without a target time.
  final DateTime? plannedWakeDate;
  final DateTime? melatoninTakenAt;
  final double? melatoninMg;
  final int? awakeningCount;
  final int? awakeMinutesTotal;
  final List<SleepAwakening> awakenings;
  final int? napMinutes;
  final DateTime? napEndAt;
  final int? subjectiveSleepQuality;
  final int? morningRefreshment;
  final int? morningSleepiness;
  final List<String> disturbanceTags;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
}

class SleepDisturbanceTags {
  static const labels = <String, String>{
    'late_caffeine': '늦은 카페인',
    'alcohol': '음주',
    'late_meal': '늦은 식사',
    'stress': '스트레스',
    'pain_or_illness': '통증/몸상태',
    'late_exercise': '늦은 운동',
    'noise_or_light': '소음/빛',
    'late_device_use': '늦은 전자기기 사용',
    'other': '기타',
  };
}

class FirstMorningWakeReasons {
  static const labels = <String, String>{
    'alarm': '알람',
    'natural': '자연 기상',
    'bathroom': '화장실',
    'environment': '소음/환경',
    'other': '기타',
  };
}
