import '../domain/sleep_awakening.dart';

/// The same UTC representation is used by the local DB, Draft, and mirror.
class SleepAwakeningJsonMapper {
  const SleepAwakeningJsonMapper();

  List<Map<String, Object?>> toJson(List<SleepAwakening> awakenings) => [
    for (final awakening in awakenings)
      {
        'woke_at': awakening.wokeAt?.toUtc().toIso8601String(),
        'fell_asleep_at': awakening.fellAsleepAt?.toUtc().toIso8601String(),
        'sleep_latency_minutes': awakening.sleepLatencyMinutes,
        'reason': awakening.reason,
      },
  ];

  List<SleepAwakening> fromJson(Object? value) {
    if (value == null) return const [];
    if (value is! List) {
      throw const FormatException('Sleep awakenings must be a list');
    }
    return [for (final entry in value) _readEntry(entry)];
  }

  SleepAwakening _readEntry(Object? value) {
    if (value is! Map<String, dynamic>) {
      throw const FormatException('Sleep awakening must be an object');
    }
    final reason = value['reason'];
    final minutes = value['sleep_latency_minutes'];
    if (minutes != null && minutes is! int) {
      throw const FormatException('Sleep awakening minutes must be an integer');
    }
    if (reason != null && reason is! String) {
      throw const FormatException('Sleep awakening reason must be a string');
    }
    return SleepAwakening(
      wokeAt: _timestamp(value['woke_at']),
      fellAsleepAt: _timestamp(value['fell_asleep_at']),
      sleepLatencyMinutes: minutes as int?,
      reason: reason as String?,
    );
  }

  DateTime? _timestamp(Object? value) {
    if (value == null) return null;
    if (value is! String) {
      throw const FormatException('Sleep awakening timestamp must be a string');
    }
    return DateTime.parse(value).toLocal();
  }
}
