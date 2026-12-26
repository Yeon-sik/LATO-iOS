import '../domain/sleep_awakening.dart';
import 'sleep_awakening_json_mapper.dart';
import '../domain/sleep_check_in.dart';
import 'sleep_check_in_json_mapper.dart';

/// A new entry's unvalidated UI values. This is separate from SleepSession so
/// partially typed numbers and enabled but empty sections survive a restart.
class SleepEntryDraft {
  const SleepEntryDraft({
    required this.sessionId,
    required this.sleepDate,
    this.bedEnteredAt,
    this.attemptSleepAt,
    this.sleepLatencyMinutes,
    this.latencyText = '',
    this.latencyCustom = false,
    this.firstMorningWakeAt,
    this.firstMorningWakeReason,
    this.hasFirstWake = false,
    this.finalWakeAt,
    this.outOfBedAt,
    this.plannedWakeAt,
    this.plannedWakeDate,
    this.plannedWakeWasEntered = false,
    this.melatoninTakenAt,
    this.melatoninText = '',
    this.awakeningCount,
    this.awakeMinutesTotal,
    this.awakenings = const [],
    this.awakeText = '',
    this.awakeCustom = false,
    this.hasNap = false,
    this.napText = '',
    this.napEndAt,
    this.subjectiveSleepQuality,
    this.morningRefreshment,
    this.checkIns = const [],
    this.hasDisturbance = false,
    this.disturbanceTags = const [],
    this.note = '',
    this.submitted = false,
  });

  final String sessionId;
  final DateTime sleepDate;
  final DateTime? bedEnteredAt;
  final DateTime? attemptSleepAt;
  final int? sleepLatencyMinutes;
  final String latencyText;
  final bool latencyCustom;
  final DateTime? firstMorningWakeAt;
  final String? firstMorningWakeReason;
  final bool hasFirstWake;
  final DateTime? finalWakeAt;
  final DateTime? outOfBedAt;
  final DateTime? plannedWakeAt;
  final DateTime? plannedWakeDate;

  /// A reused target time alone does not start a recording session. Older
  /// drafts have no provenance for this default and leave this flag false.
  final bool plannedWakeWasEntered;
  final DateTime? melatoninTakenAt;
  final String melatoninText;
  final int? awakeningCount;
  final int? awakeMinutesTotal;
  final List<SleepAwakening> awakenings;
  final String awakeText;
  final bool awakeCustom;
  final bool hasNap;
  final String napText;
  final DateTime? napEndAt;
  final int? subjectiveSleepQuality;
  final int? morningRefreshment;
  final List<SleepCheckIn> checkIns;
  final bool hasDisturbance;
  final List<String> disturbanceTags;
  final String note;

  /// True only when these exact values have been copied into a local session.
  final bool submitted;

  /// Editor switches, blank rows and the suggested date are not entered values.
  bool get hasEnteredValues =>
      bedEnteredAt != null ||
      attemptSleepAt != null ||
      (latencyCustom
          ? latencyText.trim().isNotEmpty
          : sleepLatencyMinutes != null) ||
      (hasFirstWake &&
          (firstMorningWakeAt != null ||
              (firstMorningWakeReason?.trim().isNotEmpty ?? false))) ||
      finalWakeAt != null ||
      outOfBedAt != null ||
      (plannedWakeAt != null && plannedWakeWasEntered) ||
      plannedWakeDate != null ||
      melatoninTakenAt != null ||
      awakeningCount != null ||
      (awakeCustom ? awakeText.trim().isNotEmpty : awakeMinutesTotal != null) ||
      awakenings.any(
        (entry) =>
            entry.wokeAt != null ||
            entry.fellAsleepAt != null ||
            entry.sleepLatencyMinutes != null ||
            (entry.reason?.trim().isNotEmpty ?? false),
      ) ||
      (hasNap && (napText.trim().isNotEmpty || napEndAt != null)) ||
      subjectiveSleepQuality != null ||
      morningRefreshment != null ||
      checkIns.isNotEmpty ||
      (hasDisturbance && disturbanceTags.any((tag) => tag.trim().isNotEmpty)) ||
      note.trim().isNotEmpty;

  SleepEntryDraft copyWithSubmitted(bool value) =>
      SleepEntryDraft.fromJson({...toJson(), 'submitted': value});

  Map<String, Object?> toJson() => {
    'sessionId': sessionId,
    'sleepDate': _dateOnly(sleepDate),
    'bedEnteredAt': _instant(bedEnteredAt),
    'attemptSleepAt': _instant(attemptSleepAt),
    'sleepLatencyMinutes': sleepLatencyMinutes,
    'latencyText': latencyText,
    'latencyCustom': latencyCustom,
    'firstMorningWakeAt': _instant(firstMorningWakeAt),
    'firstMorningWakeReason': firstMorningWakeReason,
    'hasFirstWake': hasFirstWake,
    'finalWakeAt': _instant(finalWakeAt),
    'outOfBedAt': _instant(outOfBedAt),
    'plannedWakeAt': _instant(plannedWakeAt),
    'plannedWakeDate': plannedWakeDate == null
        ? null
        : _dateOnly(plannedWakeDate!),
    'plannedWakeWasEntered': plannedWakeWasEntered,
    'melatoninTakenAt': _instant(melatoninTakenAt),
    'melatoninText': melatoninText,
    'awakeningCount': awakeningCount,
    'awakeMinutesTotal': awakeMinutesTotal,
    'awakenings': const SleepAwakeningJsonMapper().toJson(awakenings),
    'awakeText': awakeText,
    'awakeCustom': awakeCustom,
    'hasNap': hasNap,
    'napText': napText,
    'napEndAt': _instant(napEndAt),
    'subjectiveSleepQuality': subjectiveSleepQuality,
    'morningRefreshment': morningRefreshment,
    'checkIns': checkIns.map(const SleepCheckInJsonMapper().toJson).toList(),
    'hasDisturbance': hasDisturbance,
    'disturbanceTags': disturbanceTags,
    'note': note,
    'submitted': submitted,
  };

  factory SleepEntryDraft.fromJson(Map<String, dynamic> json) {
    DateTime? date(String key) => switch (json[key]) {
      String value => DateTime.parse(value).toLocal(),
      _ => null,
    };
    int? number(String key) => switch (json[key]) {
      num value => value.toInt(),
      _ => null,
    };
    String text(String key) => json[key] as String? ?? '';
    bool flag(String key) => json[key] == true;

    return SleepEntryDraft(
      sessionId: json['sessionId'] as String,
      sleepDate: DateTime.parse(
        (json['sleepDate'] ?? json['logicalSleepDate']) as String,
      ),
      bedEnteredAt: date('bedEnteredAt'),
      attemptSleepAt: date('attemptSleepAt'),
      sleepLatencyMinutes: number('sleepLatencyMinutes'),
      latencyText: text('latencyText'),
      latencyCustom: flag('latencyCustom'),
      firstMorningWakeAt: date('firstMorningWakeAt'),
      firstMorningWakeReason: json['firstMorningWakeReason'] as String?,
      hasFirstWake: flag('hasFirstWake'),
      finalWakeAt: date('finalWakeAt'),
      outOfBedAt: date('outOfBedAt'),
      plannedWakeAt: date('plannedWakeAt'),
      plannedWakeDate: json['plannedWakeDate'] is String
          ? DateTime.parse(json['plannedWakeDate'] as String)
          : null,
      plannedWakeWasEntered: flag('plannedWakeWasEntered'),
      melatoninTakenAt: date('melatoninTakenAt'),
      melatoninText: text('melatoninText'),
      awakeningCount: number('awakeningCount'),
      awakeMinutesTotal: number('awakeMinutesTotal'),
      awakenings: const SleepAwakeningJsonMapper().fromJson(json['awakenings']),
      awakeText: text('awakeText'),
      awakeCustom: flag('awakeCustom'),
      hasNap: flag('hasNap'),
      napText: text('napText'),
      napEndAt: date('napEndAt'),
      subjectiveSleepQuality: number('subjectiveSleepQuality'),
      morningRefreshment: number('morningRefreshment'),
      checkIns: const SleepCheckInJsonMapper().listFromJson(
        json['checkIns'],
        sessionId: json['sessionId'] as String,
      ),
      hasDisturbance: flag('hasDisturbance'),
      disturbanceTags: (json['disturbanceTags'] as List<dynamic>? ?? const [])
          .cast<String>(),
      note: text('note'),
      submitted: flag('submitted'),
    );
  }

  static String _dateOnly(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  static String? _instant(DateTime? value) => value?.toUtc().toIso8601String();
}
