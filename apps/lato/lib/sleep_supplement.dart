import 'package:drift/drift.dart';

import 'pilot_daily_model.dart';

/// Optional observations about the main sleep on a local wake date.
/// They remain the user's own data when a device or a source changes.
class SleepSupplement {
  const SleepSupplement({
    this.melatoninTakenAt,
    this.melatoninMg,
    this.bedEnteredAt,
    this.phoneOffAt,
    this.attemptSleepAt,
    this.outOfBedAt,
    this.note,
  });

  final DateTime? melatoninTakenAt;
  final double? melatoninMg;
  final DateTime? bedEnteredAt;
  final DateTime? phoneOffAt;
  final DateTime? attemptSleepAt;
  final DateTime? outOfBedAt;
  final String? note;

  bool get isEmpty =>
      melatoninTakenAt == null &&
      melatoninMg == null &&
      bedEnteredAt == null &&
      phoneOffAt == null &&
      attemptSleepAt == null &&
      outOfBedAt == null &&
      (note == null || note!.trim().isEmpty);

  void validate() {
    final dose = melatoninMg;
    if (dose != null) {
      if (melatoninTakenAt == null) {
        throw const FormatException('멜라토닌 복용 시각을 입력해 주세요.');
      }
      if (!dose.isFinite || dose <= 0) {
        throw const FormatException('멜라토닌 용량은 0보다 큰 숫자여야 해요.');
      }
    }
    final bed = bedEnteredAt;
    final attempt = attemptSleepAt;
    final out = outOfBedAt;
    if (bed != null && attempt != null && attempt.isBefore(bed)) {
      throw const FormatException('잠을 청한 시각이 침대에 들어간 시각보다 빠릅니다.');
    }
    final start = attempt ?? bed;
    if (start != null && out != null && out.isBefore(start)) {
      throw const FormatException('침대에서 나온 시각이 잠자리에 든 시각보다 빠릅니다.');
    }
  }

  // The local table and journal backup both use canonical UTC timestamps.
  factory SleepSupplement.fromRow(Map<String, Object?> row) {
    DateTime? instant(String key) {
      final value = row[key] as String?;
      if (value == null) return null;
      final date = DateTime.parse(value);
      if (!date.isUtc || date.toIso8601String() != value) {
        throw const FormatException('잘못된 수면 기록 시각입니다.');
      }
      return date.toLocal();
    }

    final value = SleepSupplement(
      melatoninTakenAt: instant('melatonin_taken_at_utc'),
      melatoninMg: (row['melatonin_mg'] as num?)?.toDouble(),
      bedEnteredAt: instant('bed_entered_at_utc'),
      phoneOffAt: instant('phone_off_at_utc'),
      attemptSleepAt: instant('attempt_sleep_at_utc'),
      outOfBedAt: instant('out_of_bed_at_utc'),
      note: row['note'] as String?,
    );
    value.validate();
    return value;
  }
}

class SleepSupplementStore {
  SleepSupplementStore(this.db);

  final GeneratedDatabase db;
  static const table = 'lato_sleep_supplements';

  static Future<void> createTable(GeneratedDatabase db) =>
      db.customStatement('''
    CREATE TABLE $table (
      wake_date TEXT PRIMARY KEY NOT NULL,
      melatonin_taken_at_utc TEXT,
      melatonin_mg REAL,
      bed_entered_at_utc TEXT,
      phone_off_at_utc TEXT,
      attempt_sleep_at_utc TEXT,
      out_of_bed_at_utc TEXT,
      note TEXT,
      CHECK (melatonin_mg IS NULL OR
             (melatonin_mg > 0 AND melatonin_taken_at_utc IS NOT NULL))
    )
  ''');

  Future<Set<DateTime>> recordedDates() async {
    final rows = await db.customSelect('SELECT wake_date FROM $table').get();
    return {
      for (final row in rows) DateTime.parse(row.read<String>('wake_date')),
    };
  }

  Future<SleepSupplement> read(DateTime wakeDate) async {
    final row = await db
        .customSelect(
          'SELECT * FROM $table WHERE wake_date = ?',
          variables: [Variable(pilotDateKey(wakeDate))],
        )
        .getSingleOrNull();
    return row == null
        ? const SleepSupplement()
        : SleepSupplement.fromRow(row.data);
  }

  Future<void> save(DateTime wakeDate, SleepSupplement value) async {
    final key = pilotDateKey(wakeDate);
    if (value.isEmpty) {
      await db.customStatement('DELETE FROM $table WHERE wake_date = ?', [key]);
      return;
    }
    value.validate();
    await db.customStatement(
      '''
      INSERT INTO $table (
        wake_date, melatonin_taken_at_utc, melatonin_mg, bed_entered_at_utc,
        phone_off_at_utc, attempt_sleep_at_utc, out_of_bed_at_utc, note
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
      ON CONFLICT(wake_date) DO UPDATE SET
        melatonin_taken_at_utc = excluded.melatonin_taken_at_utc,
        melatonin_mg = excluded.melatonin_mg,
        bed_entered_at_utc = excluded.bed_entered_at_utc,
        phone_off_at_utc = excluded.phone_off_at_utc,
        attempt_sleep_at_utc = excluded.attempt_sleep_at_utc,
        out_of_bed_at_utc = excluded.out_of_bed_at_utc,
        note = excluded.note
      ''',
      [
        key,
        value.melatoninTakenAt?.toUtc().toIso8601String(),
        value.melatoninMg,
        value.bedEnteredAt?.toUtc().toIso8601String(),
        value.phoneOffAt?.toUtc().toIso8601String(),
        value.attemptSleepAt?.toUtc().toIso8601String(),
        value.outOfBedAt?.toUtc().toIso8601String(),
        value.note?.trim().isEmpty == true ? null : value.note,
      ],
    );
  }
}
