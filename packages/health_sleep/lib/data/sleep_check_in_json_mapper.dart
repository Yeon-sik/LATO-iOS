import '../domain/sleep_check_in.dart';

class SleepCheckInJsonMapper {
  const SleepCheckInJsonMapper();

  Map<String, Object?> toJson(SleepCheckIn checkIn) {
    checkIn.validate();
    return {
      'id': checkIn.id,
      'sleep_session_id': checkIn.sleepSessionId,
      'type': checkIn.type.name,
      'recorded_at': checkIn.recordedAt.toUtc().toIso8601String(),
      'sleepiness': checkIn.sleepiness,
      'fatigue': checkIn.fatigue,
      'mental_clarity': checkIn.mentalClarity,
      'physical_fatigue': checkIn.physicalFatigue,
      'muscle_soreness': checkIn.muscleSoreness,
      'refreshment': checkIn.refreshment,
      'kss': checkIn.kss,
      'note': checkIn.note,
      'created_at': checkIn.createdAt.toUtc().toIso8601String(),
      'updated_at': checkIn.updatedAt.toUtc().toIso8601String(),
    };
  }

  SleepCheckIn fromJson(Map<String, dynamic> json, {bool includeKss = true}) {
    DateTime instant(Object? value) {
      if (value is! String ||
          !RegExp(r'(Z|[+-]\d{2}:\d{2})$').hasMatch(value)) {
        throw const FormatException(
          'Sleep check-in timestamp needs a timezone',
        );
      }
      return DateTime.parse(value).toLocal();
    }

    String requiredText(String key) {
      final value = json[key];
      if (value is! String) throw FormatException('Missing check-in $key');
      return value;
    }

    int? rating(String key) {
      final value = json[key];
      if (value == null || value is int) return value as int?;
      throw FormatException('Invalid check-in $key');
    }

    final recordedAt = instant(json['recorded_at']);
    final note = json['note'];
    if (note != null && note is! String) {
      throw const FormatException('Invalid check-in note');
    }
    final value = SleepCheckIn(
      id: requiredText('id'),
      sleepSessionId: requiredText('sleep_session_id'),
      type: SleepCheckInType.parse(requiredText('type')),
      recordedAt: recordedAt,
      sleepiness: rating('sleepiness'),
      fatigue: rating('fatigue'),
      mentalClarity: rating('mental_clarity'),
      physicalFatigue: rating('physical_fatigue'),
      muscleSoreness: rating('muscle_soreness'),
      refreshment: rating('refreshment'),
      kss: includeKss ? rating('kss') : null,
      note: note as String?,
      createdAt: json['created_at'] == null
          ? recordedAt
          : instant(json['created_at']),
      updatedAt: json['updated_at'] == null
          ? recordedAt
          : instant(json['updated_at']),
    );
    value.validate();
    return value;
  }

  List<SleepCheckIn> listFromJson(
    Object? json, {
    required String sessionId,
    bool includeKss = true,
  }) {
    if (json == null) return const [];
    if (json is! List) throw const FormatException('Invalid sleep check-ins');
    final result = <SleepCheckIn>[];
    final ids = <String>{};
    for (final entry in json) {
      if (entry is! Map<String, dynamic>) {
        throw const FormatException('Invalid sleep check-in object');
      }
      final value = fromJson(entry, includeKss: includeKss);
      if (value.sleepSessionId != sessionId || !ids.add(value.id)) {
        throw const FormatException('Sleep check-in link or ID mismatch');
      }
      result.add(value);
    }
    return sortSleepCheckIns(result);
  }
}
