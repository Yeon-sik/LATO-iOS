import 'dart:convert';

import '../domain/sleep_date.dart';
import '../domain/sleep_session.dart';
import 'sleep_awakening_json_mapper.dart';
import '../domain/sleep_check_in.dart';
import 'sleep_check_in_json_mapper.dart';

class SleepSessionJsonMapper {
  const SleepSessionJsonMapper();

  static const schemaVersion = 7;

  Map<String, Object?> toJson(
    SleepSession session, {
    List<SleepCheckIn> checkIns = const [],
  }) {
    final sorted = sortSleepCheckIns(checkIns);
    final ids = <String>{};
    for (final checkIn in sorted) {
      if (checkIn.sleepSessionId != session.id || !ids.add(checkIn.id)) {
        throw const FormatException('Sleep check-in link or ID mismatch');
      }
    }
    return {
      'schema_version': schemaVersion,
      'id': session.id,
      'sleep_date': _formatDate(
        resolveSleepDate(
          temporaryDate: session.sleepDate,
          finalWakeAt: session.finalWakeAt,
          plannedWakeAt: session.plannedWakeAt,
          plannedWakeDate: session.plannedWakeDate,
        ),
      ),
      'bed_entered_at': _formatTimestamp(session.bedEnteredAt),
      'attempt_sleep_at': _formatTimestamp(session.attemptSleepAt),
      'sleep_latency_minutes': session.sleepLatencyMinutes,
      'first_morning_wake_at': _formatTimestamp(session.firstMorningWakeAt),
      'first_morning_wake_reason': session.firstMorningWakeReason,
      'final_wake_at': _formatTimestamp(session.finalWakeAt),
      'out_of_bed_at': _formatTimestamp(session.outOfBedAt),
      'planned_wake_at': _formatTimestamp(session.plannedWakeAt),
      'planned_wake_date': session.plannedWakeDate == null
          ? null
          : _formatDate(session.plannedWakeDate!),
      'melatonin_taken_at': _formatTimestamp(session.melatoninTakenAt),
      'melatonin_mg': session.melatoninMg,
      'awakening_count': session.awakeningCount,
      'awake_minutes_total': session.awakeMinutesTotal,
      'awakenings': const SleepAwakeningJsonMapper().toJson(session.awakenings),
      'nap_minutes': session.napMinutes,
      'nap_end_at': _formatTimestamp(session.napEndAt),
      'subjective_sleep_quality': session.subjectiveSleepQuality,
      'morning_refreshment': session.morningRefreshment,
      // Legacy session rating stays readable; new observations live in check_ins.
      'morning_sleepiness': session.morningSleepiness,
      'check_ins': sorted.map(const SleepCheckInJsonMapper().toJson).toList(),
      'disturbance_tags': session.disturbanceTags,
      'note': session.note,
      'created_at': _formatTimestamp(session.createdAt),
      'updated_at': _formatTimestamp(session.updatedAt),
    };
  }

  String encode(
    SleepSession session, {
    List<SleepCheckIn> checkIns = const [],
  }) =>
      const JsonEncoder.withIndent('  ')
          .convert(toJson(session, checkIns: checkIns));

  List<SleepCheckIn> checkInsFromJson(Map<String, dynamic> json) {
    // Validate the enclosing version, timestamps and ID before reading links.
    final session = fromJson(json);
    return const SleepCheckInJsonMapper().listFromJson(
      json['check_ins'],
      sessionId: session.id,
      includeKss: (json['schema_version'] as int) >= 7,
    );
  }

  /// Reads v1/v2 snapshots that used `logical_sleep_date` and v3 snapshots
  /// that use `sleep_date`, including v4 awakening intervals.
  SleepSession fromJson(Map<String, dynamic> json) {
    final version = json['schema_version'];
    if (version is! int || version < 1 || version > schemaVersion) {
      throw const FormatException('Unsupported sleep session schema version');
    }

    final id = json['id'];
    if (id is! String) {
      throw const FormatException('Sleep session id is required');
    }

    final createdAt = _parseTimestamp(json['created_at']);
    if (createdAt == null) {
      throw const FormatException('Sleep session created_at is required');
    }
    final updatedAt = _parseTimestamp(json['updated_at']) ?? createdAt;
    final finalWakeAt = _parseTimestamp(json['final_wake_at']);
    final plannedWakeAt = _parseTimestamp(json['planned_wake_at']);
    final plannedWakeDate = json['planned_wake_date'] is String
        ? DateTime.parse(json['planned_wake_date'] as String)
        : null;
    final rawSleepDate = json['sleep_date'] ?? json['logical_sleep_date'];
    final temporaryDate = rawSleepDate is String
        ? DateTime.parse(rawSleepDate).toLocal()
        : createdAt;

    return SleepSession(
      id: id,
      sleepDate: resolveSleepDate(
        temporaryDate: temporaryDate,
        finalWakeAt: finalWakeAt,
        plannedWakeAt: plannedWakeAt,
        plannedWakeDate: plannedWakeDate,
      ),
      bedEnteredAt: _parseTimestamp(json['bed_entered_at']),
      lightsOutAt: _parseTimestamp(json['lights_out_at']),
      estimatedSleepAt: _parseTimestamp(json['estimated_sleep_at']),
      attemptSleepAt: _parseTimestamp(json['attempt_sleep_at']),
      sleepLatencyMinutes: _parseInt(json['sleep_latency_minutes']),
      firstMorningWakeAt: _parseTimestamp(json['first_morning_wake_at']),
      firstMorningWakeReason: json['first_morning_wake_reason'] as String?,
      finalWakeAt: finalWakeAt,
      outOfBedAt: _parseTimestamp(json['out_of_bed_at']),
      plannedWakeAt: plannedWakeAt,
      plannedWakeDate: plannedWakeDate,
      melatoninTakenAt: _parseTimestamp(json['melatonin_taken_at']),
      melatoninMg: _parseDouble(json['melatonin_mg']),
      awakeningCount: _parseInt(json['awakening_count']),
      awakeMinutesTotal: _parseInt(json['awake_minutes_total']),
      awakenings: const SleepAwakeningJsonMapper().fromJson(json['awakenings']),
      napMinutes: _parseInt(json['nap_minutes']),
      napEndAt: _parseTimestamp(json['nap_end_at']),
      subjectiveSleepQuality: _parseInt(json['subjective_sleep_quality']),
      morningRefreshment: _parseInt(json['morning_refreshment']),
      morningSleepiness: _parseInt(json['morning_sleepiness']),
      disturbanceTags: (json['disturbance_tags'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList(growable: false),
      note: json['note'] as String?,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  String _formatDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  DateTime? _parseTimestamp(Object? value) => switch (value) {
    String timestamp => DateTime.parse(timestamp).toLocal(),
    _ => null,
  };

  int? _parseInt(Object? value) => switch (value) {
    num number => number.toInt(),
    _ => null,
  };

  double? _parseDouble(Object? value) => switch (value) {
    num number => number.toDouble(),
    _ => null,
  };

  String? _formatTimestamp(DateTime? dateTime) {
    if (dateTime == null) return null;
    if (dateTime.isUtc) return dateTime.toIso8601String();

    final offset = dateTime.timeZoneOffset;
    final sign = offset.isNegative ? '-' : '+';
    final absoluteMinutes = offset.inMinutes.abs();
    final hours = (absoluteMinutes ~/ 60).toString().padLeft(2, '0');
    final minutes = (absoluteMinutes % 60).toString().padLeft(2, '0');
    return '${dateTime.toIso8601String()}$sign$hours:$minutes';
  }
}
