// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_database.dart';

// ignore_for_file: type=lint
class $SleepSessionsTable extends SleepSessions
    with TableInfo<$SleepSessionsTable, SleepSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sleepDateMeta = const VerificationMeta(
    'sleepDate',
  );
  @override
  late final GeneratedColumn<String> sleepDate = GeneratedColumn<String>(
    'sleep_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bedEnteredAtMeta = const VerificationMeta(
    'bedEnteredAt',
  );
  @override
  late final GeneratedColumn<DateTime> bedEnteredAt = GeneratedColumn<DateTime>(
    'bed_entered_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lightsOutAtMeta = const VerificationMeta(
    'lightsOutAt',
  );
  @override
  late final GeneratedColumn<DateTime> lightsOutAt = GeneratedColumn<DateTime>(
    'lights_out_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedSleepAtMeta = const VerificationMeta(
    'estimatedSleepAt',
  );
  @override
  late final GeneratedColumn<DateTime> estimatedSleepAt =
      GeneratedColumn<DateTime>(
        'estimated_sleep_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _attemptSleepAtMeta = const VerificationMeta(
    'attemptSleepAt',
  );
  @override
  late final GeneratedColumn<DateTime> attemptSleepAt =
      GeneratedColumn<DateTime>(
        'attempt_sleep_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sleepLatencyMinutesMeta =
      const VerificationMeta('sleepLatencyMinutes');
  @override
  late final GeneratedColumn<int> sleepLatencyMinutes = GeneratedColumn<int>(
    'sleep_latency_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firstMorningWakeAtMeta =
      const VerificationMeta('firstMorningWakeAt');
  @override
  late final GeneratedColumn<DateTime> firstMorningWakeAt =
      GeneratedColumn<DateTime>(
        'first_morning_wake_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _firstMorningWakeReasonMeta =
      const VerificationMeta('firstMorningWakeReason');
  @override
  late final GeneratedColumn<String> firstMorningWakeReason =
      GeneratedColumn<String>(
        'first_morning_wake_reason',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _finalWakeAtMeta = const VerificationMeta(
    'finalWakeAt',
  );
  @override
  late final GeneratedColumn<DateTime> finalWakeAt = GeneratedColumn<DateTime>(
    'final_wake_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _outOfBedAtMeta = const VerificationMeta(
    'outOfBedAt',
  );
  @override
  late final GeneratedColumn<DateTime> outOfBedAt = GeneratedColumn<DateTime>(
    'out_of_bed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plannedWakeAtMeta = const VerificationMeta(
    'plannedWakeAt',
  );
  @override
  late final GeneratedColumn<DateTime> plannedWakeAt =
      GeneratedColumn<DateTime>(
        'planned_wake_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _plannedWakeDateMeta = const VerificationMeta(
    'plannedWakeDate',
  );
  @override
  late final GeneratedColumn<String> plannedWakeDate = GeneratedColumn<String>(
    'planned_wake_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _melatoninTakenAtMeta = const VerificationMeta(
    'melatoninTakenAt',
  );
  @override
  late final GeneratedColumn<DateTime> melatoninTakenAt =
      GeneratedColumn<DateTime>(
        'melatonin_taken_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _melatoninMgMeta = const VerificationMeta(
    'melatoninMg',
  );
  @override
  late final GeneratedColumn<double> melatoninMg = GeneratedColumn<double>(
    'melatonin_mg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _awakeningCountMeta = const VerificationMeta(
    'awakeningCount',
  );
  @override
  late final GeneratedColumn<int> awakeningCount = GeneratedColumn<int>(
    'awakening_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _awakeMinutesTotalMeta = const VerificationMeta(
    'awakeMinutesTotal',
  );
  @override
  late final GeneratedColumn<int> awakeMinutesTotal = GeneratedColumn<int>(
    'awake_minutes_total',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _awakeningsJsonMeta = const VerificationMeta(
    'awakeningsJson',
  );
  @override
  late final GeneratedColumn<String> awakeningsJson = GeneratedColumn<String>(
    'awakenings_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _napMinutesMeta = const VerificationMeta(
    'napMinutes',
  );
  @override
  late final GeneratedColumn<int> napMinutes = GeneratedColumn<int>(
    'nap_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _napEndAtMeta = const VerificationMeta(
    'napEndAt',
  );
  @override
  late final GeneratedColumn<DateTime> napEndAt = GeneratedColumn<DateTime>(
    'nap_end_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subjectiveSleepQualityMeta =
      const VerificationMeta('subjectiveSleepQuality');
  @override
  late final GeneratedColumn<int> subjectiveSleepQuality = GeneratedColumn<int>(
    'subjective_sleep_quality',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _morningRefreshmentMeta =
      const VerificationMeta('morningRefreshment');
  @override
  late final GeneratedColumn<int> morningRefreshment = GeneratedColumn<int>(
    'morning_refreshment',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _morningSleepinessMeta = const VerificationMeta(
    'morningSleepiness',
  );
  @override
  late final GeneratedColumn<int> morningSleepiness = GeneratedColumn<int>(
    'morning_sleepiness',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _disturbanceTagsMeta = const VerificationMeta(
    'disturbanceTags',
  );
  @override
  late final GeneratedColumn<String> disturbanceTags = GeneratedColumn<String>(
    'disturbance_tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sleepDate,
    bedEnteredAt,
    lightsOutAt,
    estimatedSleepAt,
    attemptSleepAt,
    sleepLatencyMinutes,
    firstMorningWakeAt,
    firstMorningWakeReason,
    finalWakeAt,
    outOfBedAt,
    plannedWakeAt,
    plannedWakeDate,
    melatoninTakenAt,
    melatoninMg,
    awakeningCount,
    awakeMinutesTotal,
    awakeningsJson,
    napMinutes,
    napEndAt,
    subjectiveSleepQuality,
    morningRefreshment,
    morningSleepiness,
    disturbanceTags,
    note,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sleep_date')) {
      context.handle(
        _sleepDateMeta,
        sleepDate.isAcceptableOrUnknown(data['sleep_date']!, _sleepDateMeta),
      );
    } else if (isInserting) {
      context.missing(_sleepDateMeta);
    }
    if (data.containsKey('bed_entered_at')) {
      context.handle(
        _bedEnteredAtMeta,
        bedEnteredAt.isAcceptableOrUnknown(
          data['bed_entered_at']!,
          _bedEnteredAtMeta,
        ),
      );
    }
    if (data.containsKey('lights_out_at')) {
      context.handle(
        _lightsOutAtMeta,
        lightsOutAt.isAcceptableOrUnknown(
          data['lights_out_at']!,
          _lightsOutAtMeta,
        ),
      );
    }
    if (data.containsKey('estimated_sleep_at')) {
      context.handle(
        _estimatedSleepAtMeta,
        estimatedSleepAt.isAcceptableOrUnknown(
          data['estimated_sleep_at']!,
          _estimatedSleepAtMeta,
        ),
      );
    }
    if (data.containsKey('attempt_sleep_at')) {
      context.handle(
        _attemptSleepAtMeta,
        attemptSleepAt.isAcceptableOrUnknown(
          data['attempt_sleep_at']!,
          _attemptSleepAtMeta,
        ),
      );
    }
    if (data.containsKey('sleep_latency_minutes')) {
      context.handle(
        _sleepLatencyMinutesMeta,
        sleepLatencyMinutes.isAcceptableOrUnknown(
          data['sleep_latency_minutes']!,
          _sleepLatencyMinutesMeta,
        ),
      );
    }
    if (data.containsKey('first_morning_wake_at')) {
      context.handle(
        _firstMorningWakeAtMeta,
        firstMorningWakeAt.isAcceptableOrUnknown(
          data['first_morning_wake_at']!,
          _firstMorningWakeAtMeta,
        ),
      );
    }
    if (data.containsKey('first_morning_wake_reason')) {
      context.handle(
        _firstMorningWakeReasonMeta,
        firstMorningWakeReason.isAcceptableOrUnknown(
          data['first_morning_wake_reason']!,
          _firstMorningWakeReasonMeta,
        ),
      );
    }
    if (data.containsKey('final_wake_at')) {
      context.handle(
        _finalWakeAtMeta,
        finalWakeAt.isAcceptableOrUnknown(
          data['final_wake_at']!,
          _finalWakeAtMeta,
        ),
      );
    }
    if (data.containsKey('out_of_bed_at')) {
      context.handle(
        _outOfBedAtMeta,
        outOfBedAt.isAcceptableOrUnknown(
          data['out_of_bed_at']!,
          _outOfBedAtMeta,
        ),
      );
    }
    if (data.containsKey('planned_wake_at')) {
      context.handle(
        _plannedWakeAtMeta,
        plannedWakeAt.isAcceptableOrUnknown(
          data['planned_wake_at']!,
          _plannedWakeAtMeta,
        ),
      );
    }
    if (data.containsKey('planned_wake_date')) {
      context.handle(
        _plannedWakeDateMeta,
        plannedWakeDate.isAcceptableOrUnknown(
          data['planned_wake_date']!,
          _plannedWakeDateMeta,
        ),
      );
    }
    if (data.containsKey('melatonin_taken_at')) {
      context.handle(
        _melatoninTakenAtMeta,
        melatoninTakenAt.isAcceptableOrUnknown(
          data['melatonin_taken_at']!,
          _melatoninTakenAtMeta,
        ),
      );
    }
    if (data.containsKey('melatonin_mg')) {
      context.handle(
        _melatoninMgMeta,
        melatoninMg.isAcceptableOrUnknown(
          data['melatonin_mg']!,
          _melatoninMgMeta,
        ),
      );
    }
    if (data.containsKey('awakening_count')) {
      context.handle(
        _awakeningCountMeta,
        awakeningCount.isAcceptableOrUnknown(
          data['awakening_count']!,
          _awakeningCountMeta,
        ),
      );
    }
    if (data.containsKey('awake_minutes_total')) {
      context.handle(
        _awakeMinutesTotalMeta,
        awakeMinutesTotal.isAcceptableOrUnknown(
          data['awake_minutes_total']!,
          _awakeMinutesTotalMeta,
        ),
      );
    }
    if (data.containsKey('awakenings_json')) {
      context.handle(
        _awakeningsJsonMeta,
        awakeningsJson.isAcceptableOrUnknown(
          data['awakenings_json']!,
          _awakeningsJsonMeta,
        ),
      );
    }
    if (data.containsKey('nap_minutes')) {
      context.handle(
        _napMinutesMeta,
        napMinutes.isAcceptableOrUnknown(data['nap_minutes']!, _napMinutesMeta),
      );
    }
    if (data.containsKey('nap_end_at')) {
      context.handle(
        _napEndAtMeta,
        napEndAt.isAcceptableOrUnknown(data['nap_end_at']!, _napEndAtMeta),
      );
    }
    if (data.containsKey('subjective_sleep_quality')) {
      context.handle(
        _subjectiveSleepQualityMeta,
        subjectiveSleepQuality.isAcceptableOrUnknown(
          data['subjective_sleep_quality']!,
          _subjectiveSleepQualityMeta,
        ),
      );
    }
    if (data.containsKey('morning_refreshment')) {
      context.handle(
        _morningRefreshmentMeta,
        morningRefreshment.isAcceptableOrUnknown(
          data['morning_refreshment']!,
          _morningRefreshmentMeta,
        ),
      );
    }
    if (data.containsKey('morning_sleepiness')) {
      context.handle(
        _morningSleepinessMeta,
        morningSleepiness.isAcceptableOrUnknown(
          data['morning_sleepiness']!,
          _morningSleepinessMeta,
        ),
      );
    }
    if (data.containsKey('disturbance_tags')) {
      context.handle(
        _disturbanceTagsMeta,
        disturbanceTags.isAcceptableOrUnknown(
          data['disturbance_tags']!,
          _disturbanceTagsMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sleepDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sleep_date'],
      )!,
      bedEnteredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}bed_entered_at'],
      ),
      lightsOutAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}lights_out_at'],
      ),
      estimatedSleepAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}estimated_sleep_at'],
      ),
      attemptSleepAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}attempt_sleep_at'],
      ),
      sleepLatencyMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_latency_minutes'],
      ),
      firstMorningWakeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}first_morning_wake_at'],
      ),
      firstMorningWakeReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_morning_wake_reason'],
      ),
      finalWakeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}final_wake_at'],
      ),
      outOfBedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}out_of_bed_at'],
      ),
      plannedWakeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}planned_wake_at'],
      ),
      plannedWakeDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}planned_wake_date'],
      ),
      melatoninTakenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}melatonin_taken_at'],
      ),
      melatoninMg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}melatonin_mg'],
      ),
      awakeningCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}awakening_count'],
      ),
      awakeMinutesTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}awake_minutes_total'],
      ),
      awakeningsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}awakenings_json'],
      )!,
      napMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nap_minutes'],
      ),
      napEndAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}nap_end_at'],
      ),
      subjectiveSleepQuality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subjective_sleep_quality'],
      ),
      morningRefreshment: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}morning_refreshment'],
      ),
      morningSleepiness: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}morning_sleepiness'],
      ),
      disturbanceTags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disturbance_tags'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SleepSessionsTable createAlias(String alias) {
    return $SleepSessionsTable(attachedDatabase, alias);
  }
}

class SleepSession extends DataClass implements Insertable<SleepSession> {
  final String id;
  final String sleepDate;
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
  final String? plannedWakeDate;
  final DateTime? melatoninTakenAt;
  final double? melatoninMg;
  final int? awakeningCount;
  final int? awakeMinutesTotal;
  final String awakeningsJson;
  final int? napMinutes;
  final DateTime? napEndAt;
  final int? subjectiveSleepQuality;
  final int? morningRefreshment;
  final int? morningSleepiness;
  final String disturbanceTags;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SleepSession({
    required this.id,
    required this.sleepDate,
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
    required this.awakeningsJson,
    this.napMinutes,
    this.napEndAt,
    this.subjectiveSleepQuality,
    this.morningRefreshment,
    this.morningSleepiness,
    required this.disturbanceTags,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sleep_date'] = Variable<String>(sleepDate);
    if (!nullToAbsent || bedEnteredAt != null) {
      map['bed_entered_at'] = Variable<DateTime>(bedEnteredAt);
    }
    if (!nullToAbsent || lightsOutAt != null) {
      map['lights_out_at'] = Variable<DateTime>(lightsOutAt);
    }
    if (!nullToAbsent || estimatedSleepAt != null) {
      map['estimated_sleep_at'] = Variable<DateTime>(estimatedSleepAt);
    }
    if (!nullToAbsent || attemptSleepAt != null) {
      map['attempt_sleep_at'] = Variable<DateTime>(attemptSleepAt);
    }
    if (!nullToAbsent || sleepLatencyMinutes != null) {
      map['sleep_latency_minutes'] = Variable<int>(sleepLatencyMinutes);
    }
    if (!nullToAbsent || firstMorningWakeAt != null) {
      map['first_morning_wake_at'] = Variable<DateTime>(firstMorningWakeAt);
    }
    if (!nullToAbsent || firstMorningWakeReason != null) {
      map['first_morning_wake_reason'] = Variable<String>(
        firstMorningWakeReason,
      );
    }
    if (!nullToAbsent || finalWakeAt != null) {
      map['final_wake_at'] = Variable<DateTime>(finalWakeAt);
    }
    if (!nullToAbsent || outOfBedAt != null) {
      map['out_of_bed_at'] = Variable<DateTime>(outOfBedAt);
    }
    if (!nullToAbsent || plannedWakeAt != null) {
      map['planned_wake_at'] = Variable<DateTime>(plannedWakeAt);
    }
    if (!nullToAbsent || plannedWakeDate != null) {
      map['planned_wake_date'] = Variable<String>(plannedWakeDate);
    }
    if (!nullToAbsent || melatoninTakenAt != null) {
      map['melatonin_taken_at'] = Variable<DateTime>(melatoninTakenAt);
    }
    if (!nullToAbsent || melatoninMg != null) {
      map['melatonin_mg'] = Variable<double>(melatoninMg);
    }
    if (!nullToAbsent || awakeningCount != null) {
      map['awakening_count'] = Variable<int>(awakeningCount);
    }
    if (!nullToAbsent || awakeMinutesTotal != null) {
      map['awake_minutes_total'] = Variable<int>(awakeMinutesTotal);
    }
    map['awakenings_json'] = Variable<String>(awakeningsJson);
    if (!nullToAbsent || napMinutes != null) {
      map['nap_minutes'] = Variable<int>(napMinutes);
    }
    if (!nullToAbsent || napEndAt != null) {
      map['nap_end_at'] = Variable<DateTime>(napEndAt);
    }
    if (!nullToAbsent || subjectiveSleepQuality != null) {
      map['subjective_sleep_quality'] = Variable<int>(subjectiveSleepQuality);
    }
    if (!nullToAbsent || morningRefreshment != null) {
      map['morning_refreshment'] = Variable<int>(morningRefreshment);
    }
    if (!nullToAbsent || morningSleepiness != null) {
      map['morning_sleepiness'] = Variable<int>(morningSleepiness);
    }
    map['disturbance_tags'] = Variable<String>(disturbanceTags);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SleepSessionsCompanion toCompanion(bool nullToAbsent) {
    return SleepSessionsCompanion(
      id: Value(id),
      sleepDate: Value(sleepDate),
      bedEnteredAt: bedEnteredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(bedEnteredAt),
      lightsOutAt: lightsOutAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lightsOutAt),
      estimatedSleepAt: estimatedSleepAt == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedSleepAt),
      attemptSleepAt: attemptSleepAt == null && nullToAbsent
          ? const Value.absent()
          : Value(attemptSleepAt),
      sleepLatencyMinutes: sleepLatencyMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepLatencyMinutes),
      firstMorningWakeAt: firstMorningWakeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(firstMorningWakeAt),
      firstMorningWakeReason: firstMorningWakeReason == null && nullToAbsent
          ? const Value.absent()
          : Value(firstMorningWakeReason),
      finalWakeAt: finalWakeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finalWakeAt),
      outOfBedAt: outOfBedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(outOfBedAt),
      plannedWakeAt: plannedWakeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(plannedWakeAt),
      plannedWakeDate: plannedWakeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(plannedWakeDate),
      melatoninTakenAt: melatoninTakenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(melatoninTakenAt),
      melatoninMg: melatoninMg == null && nullToAbsent
          ? const Value.absent()
          : Value(melatoninMg),
      awakeningCount: awakeningCount == null && nullToAbsent
          ? const Value.absent()
          : Value(awakeningCount),
      awakeMinutesTotal: awakeMinutesTotal == null && nullToAbsent
          ? const Value.absent()
          : Value(awakeMinutesTotal),
      awakeningsJson: Value(awakeningsJson),
      napMinutes: napMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(napMinutes),
      napEndAt: napEndAt == null && nullToAbsent
          ? const Value.absent()
          : Value(napEndAt),
      subjectiveSleepQuality: subjectiveSleepQuality == null && nullToAbsent
          ? const Value.absent()
          : Value(subjectiveSleepQuality),
      morningRefreshment: morningRefreshment == null && nullToAbsent
          ? const Value.absent()
          : Value(morningRefreshment),
      morningSleepiness: morningSleepiness == null && nullToAbsent
          ? const Value.absent()
          : Value(morningSleepiness),
      disturbanceTags: Value(disturbanceTags),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SleepSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepSession(
      id: serializer.fromJson<String>(json['id']),
      sleepDate: serializer.fromJson<String>(json['sleepDate']),
      bedEnteredAt: serializer.fromJson<DateTime?>(json['bedEnteredAt']),
      lightsOutAt: serializer.fromJson<DateTime?>(json['lightsOutAt']),
      estimatedSleepAt: serializer.fromJson<DateTime?>(
        json['estimatedSleepAt'],
      ),
      attemptSleepAt: serializer.fromJson<DateTime?>(json['attemptSleepAt']),
      sleepLatencyMinutes: serializer.fromJson<int?>(
        json['sleepLatencyMinutes'],
      ),
      firstMorningWakeAt: serializer.fromJson<DateTime?>(
        json['firstMorningWakeAt'],
      ),
      firstMorningWakeReason: serializer.fromJson<String?>(
        json['firstMorningWakeReason'],
      ),
      finalWakeAt: serializer.fromJson<DateTime?>(json['finalWakeAt']),
      outOfBedAt: serializer.fromJson<DateTime?>(json['outOfBedAt']),
      plannedWakeAt: serializer.fromJson<DateTime?>(json['plannedWakeAt']),
      plannedWakeDate: serializer.fromJson<String?>(json['plannedWakeDate']),
      melatoninTakenAt: serializer.fromJson<DateTime?>(
        json['melatoninTakenAt'],
      ),
      melatoninMg: serializer.fromJson<double?>(json['melatoninMg']),
      awakeningCount: serializer.fromJson<int?>(json['awakeningCount']),
      awakeMinutesTotal: serializer.fromJson<int?>(json['awakeMinutesTotal']),
      awakeningsJson: serializer.fromJson<String>(json['awakeningsJson']),
      napMinutes: serializer.fromJson<int?>(json['napMinutes']),
      napEndAt: serializer.fromJson<DateTime?>(json['napEndAt']),
      subjectiveSleepQuality: serializer.fromJson<int?>(
        json['subjectiveSleepQuality'],
      ),
      morningRefreshment: serializer.fromJson<int?>(json['morningRefreshment']),
      morningSleepiness: serializer.fromJson<int?>(json['morningSleepiness']),
      disturbanceTags: serializer.fromJson<String>(json['disturbanceTags']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sleepDate': serializer.toJson<String>(sleepDate),
      'bedEnteredAt': serializer.toJson<DateTime?>(bedEnteredAt),
      'lightsOutAt': serializer.toJson<DateTime?>(lightsOutAt),
      'estimatedSleepAt': serializer.toJson<DateTime?>(estimatedSleepAt),
      'attemptSleepAt': serializer.toJson<DateTime?>(attemptSleepAt),
      'sleepLatencyMinutes': serializer.toJson<int?>(sleepLatencyMinutes),
      'firstMorningWakeAt': serializer.toJson<DateTime?>(firstMorningWakeAt),
      'firstMorningWakeReason': serializer.toJson<String?>(
        firstMorningWakeReason,
      ),
      'finalWakeAt': serializer.toJson<DateTime?>(finalWakeAt),
      'outOfBedAt': serializer.toJson<DateTime?>(outOfBedAt),
      'plannedWakeAt': serializer.toJson<DateTime?>(plannedWakeAt),
      'plannedWakeDate': serializer.toJson<String?>(plannedWakeDate),
      'melatoninTakenAt': serializer.toJson<DateTime?>(melatoninTakenAt),
      'melatoninMg': serializer.toJson<double?>(melatoninMg),
      'awakeningCount': serializer.toJson<int?>(awakeningCount),
      'awakeMinutesTotal': serializer.toJson<int?>(awakeMinutesTotal),
      'awakeningsJson': serializer.toJson<String>(awakeningsJson),
      'napMinutes': serializer.toJson<int?>(napMinutes),
      'napEndAt': serializer.toJson<DateTime?>(napEndAt),
      'subjectiveSleepQuality': serializer.toJson<int?>(subjectiveSleepQuality),
      'morningRefreshment': serializer.toJson<int?>(morningRefreshment),
      'morningSleepiness': serializer.toJson<int?>(morningSleepiness),
      'disturbanceTags': serializer.toJson<String>(disturbanceTags),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SleepSession copyWith({
    String? id,
    String? sleepDate,
    Value<DateTime?> bedEnteredAt = const Value.absent(),
    Value<DateTime?> lightsOutAt = const Value.absent(),
    Value<DateTime?> estimatedSleepAt = const Value.absent(),
    Value<DateTime?> attemptSleepAt = const Value.absent(),
    Value<int?> sleepLatencyMinutes = const Value.absent(),
    Value<DateTime?> firstMorningWakeAt = const Value.absent(),
    Value<String?> firstMorningWakeReason = const Value.absent(),
    Value<DateTime?> finalWakeAt = const Value.absent(),
    Value<DateTime?> outOfBedAt = const Value.absent(),
    Value<DateTime?> plannedWakeAt = const Value.absent(),
    Value<String?> plannedWakeDate = const Value.absent(),
    Value<DateTime?> melatoninTakenAt = const Value.absent(),
    Value<double?> melatoninMg = const Value.absent(),
    Value<int?> awakeningCount = const Value.absent(),
    Value<int?> awakeMinutesTotal = const Value.absent(),
    String? awakeningsJson,
    Value<int?> napMinutes = const Value.absent(),
    Value<DateTime?> napEndAt = const Value.absent(),
    Value<int?> subjectiveSleepQuality = const Value.absent(),
    Value<int?> morningRefreshment = const Value.absent(),
    Value<int?> morningSleepiness = const Value.absent(),
    String? disturbanceTags,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SleepSession(
    id: id ?? this.id,
    sleepDate: sleepDate ?? this.sleepDate,
    bedEnteredAt: bedEnteredAt.present ? bedEnteredAt.value : this.bedEnteredAt,
    lightsOutAt: lightsOutAt.present ? lightsOutAt.value : this.lightsOutAt,
    estimatedSleepAt: estimatedSleepAt.present
        ? estimatedSleepAt.value
        : this.estimatedSleepAt,
    attemptSleepAt: attemptSleepAt.present
        ? attemptSleepAt.value
        : this.attemptSleepAt,
    sleepLatencyMinutes: sleepLatencyMinutes.present
        ? sleepLatencyMinutes.value
        : this.sleepLatencyMinutes,
    firstMorningWakeAt: firstMorningWakeAt.present
        ? firstMorningWakeAt.value
        : this.firstMorningWakeAt,
    firstMorningWakeReason: firstMorningWakeReason.present
        ? firstMorningWakeReason.value
        : this.firstMorningWakeReason,
    finalWakeAt: finalWakeAt.present ? finalWakeAt.value : this.finalWakeAt,
    outOfBedAt: outOfBedAt.present ? outOfBedAt.value : this.outOfBedAt,
    plannedWakeAt: plannedWakeAt.present
        ? plannedWakeAt.value
        : this.plannedWakeAt,
    plannedWakeDate: plannedWakeDate.present
        ? plannedWakeDate.value
        : this.plannedWakeDate,
    melatoninTakenAt: melatoninTakenAt.present
        ? melatoninTakenAt.value
        : this.melatoninTakenAt,
    melatoninMg: melatoninMg.present ? melatoninMg.value : this.melatoninMg,
    awakeningCount: awakeningCount.present
        ? awakeningCount.value
        : this.awakeningCount,
    awakeMinutesTotal: awakeMinutesTotal.present
        ? awakeMinutesTotal.value
        : this.awakeMinutesTotal,
    awakeningsJson: awakeningsJson ?? this.awakeningsJson,
    napMinutes: napMinutes.present ? napMinutes.value : this.napMinutes,
    napEndAt: napEndAt.present ? napEndAt.value : this.napEndAt,
    subjectiveSleepQuality: subjectiveSleepQuality.present
        ? subjectiveSleepQuality.value
        : this.subjectiveSleepQuality,
    morningRefreshment: morningRefreshment.present
        ? morningRefreshment.value
        : this.morningRefreshment,
    morningSleepiness: morningSleepiness.present
        ? morningSleepiness.value
        : this.morningSleepiness,
    disturbanceTags: disturbanceTags ?? this.disturbanceTags,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SleepSession copyWithCompanion(SleepSessionsCompanion data) {
    return SleepSession(
      id: data.id.present ? data.id.value : this.id,
      sleepDate: data.sleepDate.present ? data.sleepDate.value : this.sleepDate,
      bedEnteredAt: data.bedEnteredAt.present
          ? data.bedEnteredAt.value
          : this.bedEnteredAt,
      lightsOutAt: data.lightsOutAt.present
          ? data.lightsOutAt.value
          : this.lightsOutAt,
      estimatedSleepAt: data.estimatedSleepAt.present
          ? data.estimatedSleepAt.value
          : this.estimatedSleepAt,
      attemptSleepAt: data.attemptSleepAt.present
          ? data.attemptSleepAt.value
          : this.attemptSleepAt,
      sleepLatencyMinutes: data.sleepLatencyMinutes.present
          ? data.sleepLatencyMinutes.value
          : this.sleepLatencyMinutes,
      firstMorningWakeAt: data.firstMorningWakeAt.present
          ? data.firstMorningWakeAt.value
          : this.firstMorningWakeAt,
      firstMorningWakeReason: data.firstMorningWakeReason.present
          ? data.firstMorningWakeReason.value
          : this.firstMorningWakeReason,
      finalWakeAt: data.finalWakeAt.present
          ? data.finalWakeAt.value
          : this.finalWakeAt,
      outOfBedAt: data.outOfBedAt.present
          ? data.outOfBedAt.value
          : this.outOfBedAt,
      plannedWakeAt: data.plannedWakeAt.present
          ? data.plannedWakeAt.value
          : this.plannedWakeAt,
      plannedWakeDate: data.plannedWakeDate.present
          ? data.plannedWakeDate.value
          : this.plannedWakeDate,
      melatoninTakenAt: data.melatoninTakenAt.present
          ? data.melatoninTakenAt.value
          : this.melatoninTakenAt,
      melatoninMg: data.melatoninMg.present
          ? data.melatoninMg.value
          : this.melatoninMg,
      awakeningCount: data.awakeningCount.present
          ? data.awakeningCount.value
          : this.awakeningCount,
      awakeMinutesTotal: data.awakeMinutesTotal.present
          ? data.awakeMinutesTotal.value
          : this.awakeMinutesTotal,
      awakeningsJson: data.awakeningsJson.present
          ? data.awakeningsJson.value
          : this.awakeningsJson,
      napMinutes: data.napMinutes.present
          ? data.napMinutes.value
          : this.napMinutes,
      napEndAt: data.napEndAt.present ? data.napEndAt.value : this.napEndAt,
      subjectiveSleepQuality: data.subjectiveSleepQuality.present
          ? data.subjectiveSleepQuality.value
          : this.subjectiveSleepQuality,
      morningRefreshment: data.morningRefreshment.present
          ? data.morningRefreshment.value
          : this.morningRefreshment,
      morningSleepiness: data.morningSleepiness.present
          ? data.morningSleepiness.value
          : this.morningSleepiness,
      disturbanceTags: data.disturbanceTags.present
          ? data.disturbanceTags.value
          : this.disturbanceTags,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepSession(')
          ..write('id: $id, ')
          ..write('sleepDate: $sleepDate, ')
          ..write('bedEnteredAt: $bedEnteredAt, ')
          ..write('lightsOutAt: $lightsOutAt, ')
          ..write('estimatedSleepAt: $estimatedSleepAt, ')
          ..write('attemptSleepAt: $attemptSleepAt, ')
          ..write('sleepLatencyMinutes: $sleepLatencyMinutes, ')
          ..write('firstMorningWakeAt: $firstMorningWakeAt, ')
          ..write('firstMorningWakeReason: $firstMorningWakeReason, ')
          ..write('finalWakeAt: $finalWakeAt, ')
          ..write('outOfBedAt: $outOfBedAt, ')
          ..write('plannedWakeAt: $plannedWakeAt, ')
          ..write('plannedWakeDate: $plannedWakeDate, ')
          ..write('melatoninTakenAt: $melatoninTakenAt, ')
          ..write('melatoninMg: $melatoninMg, ')
          ..write('awakeningCount: $awakeningCount, ')
          ..write('awakeMinutesTotal: $awakeMinutesTotal, ')
          ..write('awakeningsJson: $awakeningsJson, ')
          ..write('napMinutes: $napMinutes, ')
          ..write('napEndAt: $napEndAt, ')
          ..write('subjectiveSleepQuality: $subjectiveSleepQuality, ')
          ..write('morningRefreshment: $morningRefreshment, ')
          ..write('morningSleepiness: $morningSleepiness, ')
          ..write('disturbanceTags: $disturbanceTags, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    sleepDate,
    bedEnteredAt,
    lightsOutAt,
    estimatedSleepAt,
    attemptSleepAt,
    sleepLatencyMinutes,
    firstMorningWakeAt,
    firstMorningWakeReason,
    finalWakeAt,
    outOfBedAt,
    plannedWakeAt,
    plannedWakeDate,
    melatoninTakenAt,
    melatoninMg,
    awakeningCount,
    awakeMinutesTotal,
    awakeningsJson,
    napMinutes,
    napEndAt,
    subjectiveSleepQuality,
    morningRefreshment,
    morningSleepiness,
    disturbanceTags,
    note,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepSession &&
          other.id == this.id &&
          other.sleepDate == this.sleepDate &&
          other.bedEnteredAt == this.bedEnteredAt &&
          other.lightsOutAt == this.lightsOutAt &&
          other.estimatedSleepAt == this.estimatedSleepAt &&
          other.attemptSleepAt == this.attemptSleepAt &&
          other.sleepLatencyMinutes == this.sleepLatencyMinutes &&
          other.firstMorningWakeAt == this.firstMorningWakeAt &&
          other.firstMorningWakeReason == this.firstMorningWakeReason &&
          other.finalWakeAt == this.finalWakeAt &&
          other.outOfBedAt == this.outOfBedAt &&
          other.plannedWakeAt == this.plannedWakeAt &&
          other.plannedWakeDate == this.plannedWakeDate &&
          other.melatoninTakenAt == this.melatoninTakenAt &&
          other.melatoninMg == this.melatoninMg &&
          other.awakeningCount == this.awakeningCount &&
          other.awakeMinutesTotal == this.awakeMinutesTotal &&
          other.awakeningsJson == this.awakeningsJson &&
          other.napMinutes == this.napMinutes &&
          other.napEndAt == this.napEndAt &&
          other.subjectiveSleepQuality == this.subjectiveSleepQuality &&
          other.morningRefreshment == this.morningRefreshment &&
          other.morningSleepiness == this.morningSleepiness &&
          other.disturbanceTags == this.disturbanceTags &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SleepSessionsCompanion extends UpdateCompanion<SleepSession> {
  final Value<String> id;
  final Value<String> sleepDate;
  final Value<DateTime?> bedEnteredAt;
  final Value<DateTime?> lightsOutAt;
  final Value<DateTime?> estimatedSleepAt;
  final Value<DateTime?> attemptSleepAt;
  final Value<int?> sleepLatencyMinutes;
  final Value<DateTime?> firstMorningWakeAt;
  final Value<String?> firstMorningWakeReason;
  final Value<DateTime?> finalWakeAt;
  final Value<DateTime?> outOfBedAt;
  final Value<DateTime?> plannedWakeAt;
  final Value<String?> plannedWakeDate;
  final Value<DateTime?> melatoninTakenAt;
  final Value<double?> melatoninMg;
  final Value<int?> awakeningCount;
  final Value<int?> awakeMinutesTotal;
  final Value<String> awakeningsJson;
  final Value<int?> napMinutes;
  final Value<DateTime?> napEndAt;
  final Value<int?> subjectiveSleepQuality;
  final Value<int?> morningRefreshment;
  final Value<int?> morningSleepiness;
  final Value<String> disturbanceTags;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SleepSessionsCompanion({
    this.id = const Value.absent(),
    this.sleepDate = const Value.absent(),
    this.bedEnteredAt = const Value.absent(),
    this.lightsOutAt = const Value.absent(),
    this.estimatedSleepAt = const Value.absent(),
    this.attemptSleepAt = const Value.absent(),
    this.sleepLatencyMinutes = const Value.absent(),
    this.firstMorningWakeAt = const Value.absent(),
    this.firstMorningWakeReason = const Value.absent(),
    this.finalWakeAt = const Value.absent(),
    this.outOfBedAt = const Value.absent(),
    this.plannedWakeAt = const Value.absent(),
    this.plannedWakeDate = const Value.absent(),
    this.melatoninTakenAt = const Value.absent(),
    this.melatoninMg = const Value.absent(),
    this.awakeningCount = const Value.absent(),
    this.awakeMinutesTotal = const Value.absent(),
    this.awakeningsJson = const Value.absent(),
    this.napMinutes = const Value.absent(),
    this.napEndAt = const Value.absent(),
    this.subjectiveSleepQuality = const Value.absent(),
    this.morningRefreshment = const Value.absent(),
    this.morningSleepiness = const Value.absent(),
    this.disturbanceTags = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepSessionsCompanion.insert({
    required String id,
    required String sleepDate,
    this.bedEnteredAt = const Value.absent(),
    this.lightsOutAt = const Value.absent(),
    this.estimatedSleepAt = const Value.absent(),
    this.attemptSleepAt = const Value.absent(),
    this.sleepLatencyMinutes = const Value.absent(),
    this.firstMorningWakeAt = const Value.absent(),
    this.firstMorningWakeReason = const Value.absent(),
    this.finalWakeAt = const Value.absent(),
    this.outOfBedAt = const Value.absent(),
    this.plannedWakeAt = const Value.absent(),
    this.plannedWakeDate = const Value.absent(),
    this.melatoninTakenAt = const Value.absent(),
    this.melatoninMg = const Value.absent(),
    this.awakeningCount = const Value.absent(),
    this.awakeMinutesTotal = const Value.absent(),
    this.awakeningsJson = const Value.absent(),
    this.napMinutes = const Value.absent(),
    this.napEndAt = const Value.absent(),
    this.subjectiveSleepQuality = const Value.absent(),
    this.morningRefreshment = const Value.absent(),
    this.morningSleepiness = const Value.absent(),
    this.disturbanceTags = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sleepDate = Value(sleepDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SleepSession> custom({
    Expression<String>? id,
    Expression<String>? sleepDate,
    Expression<DateTime>? bedEnteredAt,
    Expression<DateTime>? lightsOutAt,
    Expression<DateTime>? estimatedSleepAt,
    Expression<DateTime>? attemptSleepAt,
    Expression<int>? sleepLatencyMinutes,
    Expression<DateTime>? firstMorningWakeAt,
    Expression<String>? firstMorningWakeReason,
    Expression<DateTime>? finalWakeAt,
    Expression<DateTime>? outOfBedAt,
    Expression<DateTime>? plannedWakeAt,
    Expression<String>? plannedWakeDate,
    Expression<DateTime>? melatoninTakenAt,
    Expression<double>? melatoninMg,
    Expression<int>? awakeningCount,
    Expression<int>? awakeMinutesTotal,
    Expression<String>? awakeningsJson,
    Expression<int>? napMinutes,
    Expression<DateTime>? napEndAt,
    Expression<int>? subjectiveSleepQuality,
    Expression<int>? morningRefreshment,
    Expression<int>? morningSleepiness,
    Expression<String>? disturbanceTags,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sleepDate != null) 'sleep_date': sleepDate,
      if (bedEnteredAt != null) 'bed_entered_at': bedEnteredAt,
      if (lightsOutAt != null) 'lights_out_at': lightsOutAt,
      if (estimatedSleepAt != null) 'estimated_sleep_at': estimatedSleepAt,
      if (attemptSleepAt != null) 'attempt_sleep_at': attemptSleepAt,
      if (sleepLatencyMinutes != null)
        'sleep_latency_minutes': sleepLatencyMinutes,
      if (firstMorningWakeAt != null)
        'first_morning_wake_at': firstMorningWakeAt,
      if (firstMorningWakeReason != null)
        'first_morning_wake_reason': firstMorningWakeReason,
      if (finalWakeAt != null) 'final_wake_at': finalWakeAt,
      if (outOfBedAt != null) 'out_of_bed_at': outOfBedAt,
      if (plannedWakeAt != null) 'planned_wake_at': plannedWakeAt,
      if (plannedWakeDate != null) 'planned_wake_date': plannedWakeDate,
      if (melatoninTakenAt != null) 'melatonin_taken_at': melatoninTakenAt,
      if (melatoninMg != null) 'melatonin_mg': melatoninMg,
      if (awakeningCount != null) 'awakening_count': awakeningCount,
      if (awakeMinutesTotal != null) 'awake_minutes_total': awakeMinutesTotal,
      if (awakeningsJson != null) 'awakenings_json': awakeningsJson,
      if (napMinutes != null) 'nap_minutes': napMinutes,
      if (napEndAt != null) 'nap_end_at': napEndAt,
      if (subjectiveSleepQuality != null)
        'subjective_sleep_quality': subjectiveSleepQuality,
      if (morningRefreshment != null) 'morning_refreshment': morningRefreshment,
      if (morningSleepiness != null) 'morning_sleepiness': morningSleepiness,
      if (disturbanceTags != null) 'disturbance_tags': disturbanceTags,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? sleepDate,
    Value<DateTime?>? bedEnteredAt,
    Value<DateTime?>? lightsOutAt,
    Value<DateTime?>? estimatedSleepAt,
    Value<DateTime?>? attemptSleepAt,
    Value<int?>? sleepLatencyMinutes,
    Value<DateTime?>? firstMorningWakeAt,
    Value<String?>? firstMorningWakeReason,
    Value<DateTime?>? finalWakeAt,
    Value<DateTime?>? outOfBedAt,
    Value<DateTime?>? plannedWakeAt,
    Value<String?>? plannedWakeDate,
    Value<DateTime?>? melatoninTakenAt,
    Value<double?>? melatoninMg,
    Value<int?>? awakeningCount,
    Value<int?>? awakeMinutesTotal,
    Value<String>? awakeningsJson,
    Value<int?>? napMinutes,
    Value<DateTime?>? napEndAt,
    Value<int?>? subjectiveSleepQuality,
    Value<int?>? morningRefreshment,
    Value<int?>? morningSleepiness,
    Value<String>? disturbanceTags,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SleepSessionsCompanion(
      id: id ?? this.id,
      sleepDate: sleepDate ?? this.sleepDate,
      bedEnteredAt: bedEnteredAt ?? this.bedEnteredAt,
      lightsOutAt: lightsOutAt ?? this.lightsOutAt,
      estimatedSleepAt: estimatedSleepAt ?? this.estimatedSleepAt,
      attemptSleepAt: attemptSleepAt ?? this.attemptSleepAt,
      sleepLatencyMinutes: sleepLatencyMinutes ?? this.sleepLatencyMinutes,
      firstMorningWakeAt: firstMorningWakeAt ?? this.firstMorningWakeAt,
      firstMorningWakeReason:
          firstMorningWakeReason ?? this.firstMorningWakeReason,
      finalWakeAt: finalWakeAt ?? this.finalWakeAt,
      outOfBedAt: outOfBedAt ?? this.outOfBedAt,
      plannedWakeAt: plannedWakeAt ?? this.plannedWakeAt,
      plannedWakeDate: plannedWakeDate ?? this.plannedWakeDate,
      melatoninTakenAt: melatoninTakenAt ?? this.melatoninTakenAt,
      melatoninMg: melatoninMg ?? this.melatoninMg,
      awakeningCount: awakeningCount ?? this.awakeningCount,
      awakeMinutesTotal: awakeMinutesTotal ?? this.awakeMinutesTotal,
      awakeningsJson: awakeningsJson ?? this.awakeningsJson,
      napMinutes: napMinutes ?? this.napMinutes,
      napEndAt: napEndAt ?? this.napEndAt,
      subjectiveSleepQuality:
          subjectiveSleepQuality ?? this.subjectiveSleepQuality,
      morningRefreshment: morningRefreshment ?? this.morningRefreshment,
      morningSleepiness: morningSleepiness ?? this.morningSleepiness,
      disturbanceTags: disturbanceTags ?? this.disturbanceTags,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sleepDate.present) {
      map['sleep_date'] = Variable<String>(sleepDate.value);
    }
    if (bedEnteredAt.present) {
      map['bed_entered_at'] = Variable<DateTime>(bedEnteredAt.value);
    }
    if (lightsOutAt.present) {
      map['lights_out_at'] = Variable<DateTime>(lightsOutAt.value);
    }
    if (estimatedSleepAt.present) {
      map['estimated_sleep_at'] = Variable<DateTime>(estimatedSleepAt.value);
    }
    if (attemptSleepAt.present) {
      map['attempt_sleep_at'] = Variable<DateTime>(attemptSleepAt.value);
    }
    if (sleepLatencyMinutes.present) {
      map['sleep_latency_minutes'] = Variable<int>(sleepLatencyMinutes.value);
    }
    if (firstMorningWakeAt.present) {
      map['first_morning_wake_at'] = Variable<DateTime>(
        firstMorningWakeAt.value,
      );
    }
    if (firstMorningWakeReason.present) {
      map['first_morning_wake_reason'] = Variable<String>(
        firstMorningWakeReason.value,
      );
    }
    if (finalWakeAt.present) {
      map['final_wake_at'] = Variable<DateTime>(finalWakeAt.value);
    }
    if (outOfBedAt.present) {
      map['out_of_bed_at'] = Variable<DateTime>(outOfBedAt.value);
    }
    if (plannedWakeAt.present) {
      map['planned_wake_at'] = Variable<DateTime>(plannedWakeAt.value);
    }
    if (plannedWakeDate.present) {
      map['planned_wake_date'] = Variable<String>(plannedWakeDate.value);
    }
    if (melatoninTakenAt.present) {
      map['melatonin_taken_at'] = Variable<DateTime>(melatoninTakenAt.value);
    }
    if (melatoninMg.present) {
      map['melatonin_mg'] = Variable<double>(melatoninMg.value);
    }
    if (awakeningCount.present) {
      map['awakening_count'] = Variable<int>(awakeningCount.value);
    }
    if (awakeMinutesTotal.present) {
      map['awake_minutes_total'] = Variable<int>(awakeMinutesTotal.value);
    }
    if (awakeningsJson.present) {
      map['awakenings_json'] = Variable<String>(awakeningsJson.value);
    }
    if (napMinutes.present) {
      map['nap_minutes'] = Variable<int>(napMinutes.value);
    }
    if (napEndAt.present) {
      map['nap_end_at'] = Variable<DateTime>(napEndAt.value);
    }
    if (subjectiveSleepQuality.present) {
      map['subjective_sleep_quality'] = Variable<int>(
        subjectiveSleepQuality.value,
      );
    }
    if (morningRefreshment.present) {
      map['morning_refreshment'] = Variable<int>(morningRefreshment.value);
    }
    if (morningSleepiness.present) {
      map['morning_sleepiness'] = Variable<int>(morningSleepiness.value);
    }
    if (disturbanceTags.present) {
      map['disturbance_tags'] = Variable<String>(disturbanceTags.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepSessionsCompanion(')
          ..write('id: $id, ')
          ..write('sleepDate: $sleepDate, ')
          ..write('bedEnteredAt: $bedEnteredAt, ')
          ..write('lightsOutAt: $lightsOutAt, ')
          ..write('estimatedSleepAt: $estimatedSleepAt, ')
          ..write('attemptSleepAt: $attemptSleepAt, ')
          ..write('sleepLatencyMinutes: $sleepLatencyMinutes, ')
          ..write('firstMorningWakeAt: $firstMorningWakeAt, ')
          ..write('firstMorningWakeReason: $firstMorningWakeReason, ')
          ..write('finalWakeAt: $finalWakeAt, ')
          ..write('outOfBedAt: $outOfBedAt, ')
          ..write('plannedWakeAt: $plannedWakeAt, ')
          ..write('plannedWakeDate: $plannedWakeDate, ')
          ..write('melatoninTakenAt: $melatoninTakenAt, ')
          ..write('melatoninMg: $melatoninMg, ')
          ..write('awakeningCount: $awakeningCount, ')
          ..write('awakeMinutesTotal: $awakeMinutesTotal, ')
          ..write('awakeningsJson: $awakeningsJson, ')
          ..write('napMinutes: $napMinutes, ')
          ..write('napEndAt: $napEndAt, ')
          ..write('subjectiveSleepQuality: $subjectiveSleepQuality, ')
          ..write('morningRefreshment: $morningRefreshment, ')
          ..write('morningSleepiness: $morningSleepiness, ')
          ..write('disturbanceTags: $disturbanceTags, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepCheckInsTable extends SleepCheckIns
    with TableInfo<$SleepCheckInsTable, SleepCheckIn> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepCheckInsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sleepSessionIdMeta = const VerificationMeta(
    'sleepSessionId',
  );
  @override
  late final GeneratedColumn<String> sleepSessionId = GeneratedColumn<String>(
    'sleep_session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sleep_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sleepinessMeta = const VerificationMeta(
    'sleepiness',
  );
  @override
  late final GeneratedColumn<int> sleepiness = GeneratedColumn<int>(
    'sleepiness',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatigueMeta = const VerificationMeta(
    'fatigue',
  );
  @override
  late final GeneratedColumn<int> fatigue = GeneratedColumn<int>(
    'fatigue',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mentalClarityMeta = const VerificationMeta(
    'mentalClarity',
  );
  @override
  late final GeneratedColumn<int> mentalClarity = GeneratedColumn<int>(
    'mental_clarity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _physicalFatigueMeta = const VerificationMeta(
    'physicalFatigue',
  );
  @override
  late final GeneratedColumn<int> physicalFatigue = GeneratedColumn<int>(
    'physical_fatigue',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _muscleSorenessMeta = const VerificationMeta(
    'muscleSoreness',
  );
  @override
  late final GeneratedColumn<int> muscleSoreness = GeneratedColumn<int>(
    'muscle_soreness',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _refreshmentMeta = const VerificationMeta(
    'refreshment',
  );
  @override
  late final GeneratedColumn<int> refreshment = GeneratedColumn<int>(
    'refreshment',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kssMeta = const VerificationMeta('kss');
  @override
  late final GeneratedColumn<int> kss = GeneratedColumn<int>(
    'kss',
    aliasedName,
    true,
    check: () => ComparableExpr(kss).isBetweenValues(1, 9),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sleepSessionId,
    type,
    recordedAt,
    sleepiness,
    fatigue,
    mentalClarity,
    physicalFatigue,
    muscleSoreness,
    refreshment,
    note,
    createdAt,
    updatedAt,
    kss,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_check_ins';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepCheckIn> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sleep_session_id')) {
      context.handle(
        _sleepSessionIdMeta,
        sleepSessionId.isAcceptableOrUnknown(
          data['sleep_session_id']!,
          _sleepSessionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sleepSessionIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('sleepiness')) {
      context.handle(
        _sleepinessMeta,
        sleepiness.isAcceptableOrUnknown(data['sleepiness']!, _sleepinessMeta),
      );
    }
    if (data.containsKey('fatigue')) {
      context.handle(
        _fatigueMeta,
        fatigue.isAcceptableOrUnknown(data['fatigue']!, _fatigueMeta),
      );
    }
    if (data.containsKey('mental_clarity')) {
      context.handle(
        _mentalClarityMeta,
        mentalClarity.isAcceptableOrUnknown(
          data['mental_clarity']!,
          _mentalClarityMeta,
        ),
      );
    }
    if (data.containsKey('physical_fatigue')) {
      context.handle(
        _physicalFatigueMeta,
        physicalFatigue.isAcceptableOrUnknown(
          data['physical_fatigue']!,
          _physicalFatigueMeta,
        ),
      );
    }
    if (data.containsKey('muscle_soreness')) {
      context.handle(
        _muscleSorenessMeta,
        muscleSoreness.isAcceptableOrUnknown(
          data['muscle_soreness']!,
          _muscleSorenessMeta,
        ),
      );
    }
    if (data.containsKey('refreshment')) {
      context.handle(
        _refreshmentMeta,
        refreshment.isAcceptableOrUnknown(
          data['refreshment']!,
          _refreshmentMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('kss')) {
      context.handle(
        _kssMeta,
        kss.isAcceptableOrUnknown(data['kss']!, _kssMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepCheckIn map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepCheckIn(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sleepSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sleep_session_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
      sleepiness: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleepiness'],
      ),
      fatigue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fatigue'],
      ),
      mentalClarity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mental_clarity'],
      ),
      physicalFatigue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}physical_fatigue'],
      ),
      muscleSoreness: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}muscle_soreness'],
      ),
      refreshment: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}refreshment'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      kss: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kss'],
      ),
    );
  }

  @override
  $SleepCheckInsTable createAlias(String alias) {
    return $SleepCheckInsTable(attachedDatabase, alias);
  }
}

class SleepCheckIn extends DataClass implements Insertable<SleepCheckIn> {
  final String id;
  final String sleepSessionId;
  final String type;
  final DateTime recordedAt;
  final int? sleepiness;
  final int? fatigue;
  final int? mentalClarity;
  final int? physicalFatigue;
  final int? muscleSoreness;
  final int? refreshment;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int? kss;
  const SleepCheckIn({
    required this.id,
    required this.sleepSessionId,
    required this.type,
    required this.recordedAt,
    this.sleepiness,
    this.fatigue,
    this.mentalClarity,
    this.physicalFatigue,
    this.muscleSoreness,
    this.refreshment,
    this.note,
    required this.createdAt,
    required this.updatedAt,
    this.kss,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sleep_session_id'] = Variable<String>(sleepSessionId);
    map['type'] = Variable<String>(type);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    if (!nullToAbsent || sleepiness != null) {
      map['sleepiness'] = Variable<int>(sleepiness);
    }
    if (!nullToAbsent || fatigue != null) {
      map['fatigue'] = Variable<int>(fatigue);
    }
    if (!nullToAbsent || mentalClarity != null) {
      map['mental_clarity'] = Variable<int>(mentalClarity);
    }
    if (!nullToAbsent || physicalFatigue != null) {
      map['physical_fatigue'] = Variable<int>(physicalFatigue);
    }
    if (!nullToAbsent || muscleSoreness != null) {
      map['muscle_soreness'] = Variable<int>(muscleSoreness);
    }
    if (!nullToAbsent || refreshment != null) {
      map['refreshment'] = Variable<int>(refreshment);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || kss != null) {
      map['kss'] = Variable<int>(kss);
    }
    return map;
  }

  SleepCheckInsCompanion toCompanion(bool nullToAbsent) {
    return SleepCheckInsCompanion(
      id: Value(id),
      sleepSessionId: Value(sleepSessionId),
      type: Value(type),
      recordedAt: Value(recordedAt),
      sleepiness: sleepiness == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepiness),
      fatigue: fatigue == null && nullToAbsent
          ? const Value.absent()
          : Value(fatigue),
      mentalClarity: mentalClarity == null && nullToAbsent
          ? const Value.absent()
          : Value(mentalClarity),
      physicalFatigue: physicalFatigue == null && nullToAbsent
          ? const Value.absent()
          : Value(physicalFatigue),
      muscleSoreness: muscleSoreness == null && nullToAbsent
          ? const Value.absent()
          : Value(muscleSoreness),
      refreshment: refreshment == null && nullToAbsent
          ? const Value.absent()
          : Value(refreshment),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      kss: kss == null && nullToAbsent ? const Value.absent() : Value(kss),
    );
  }

  factory SleepCheckIn.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepCheckIn(
      id: serializer.fromJson<String>(json['id']),
      sleepSessionId: serializer.fromJson<String>(json['sleepSessionId']),
      type: serializer.fromJson<String>(json['type']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      sleepiness: serializer.fromJson<int?>(json['sleepiness']),
      fatigue: serializer.fromJson<int?>(json['fatigue']),
      mentalClarity: serializer.fromJson<int?>(json['mentalClarity']),
      physicalFatigue: serializer.fromJson<int?>(json['physicalFatigue']),
      muscleSoreness: serializer.fromJson<int?>(json['muscleSoreness']),
      refreshment: serializer.fromJson<int?>(json['refreshment']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      kss: serializer.fromJson<int?>(json['kss']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sleepSessionId': serializer.toJson<String>(sleepSessionId),
      'type': serializer.toJson<String>(type),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'sleepiness': serializer.toJson<int?>(sleepiness),
      'fatigue': serializer.toJson<int?>(fatigue),
      'mentalClarity': serializer.toJson<int?>(mentalClarity),
      'physicalFatigue': serializer.toJson<int?>(physicalFatigue),
      'muscleSoreness': serializer.toJson<int?>(muscleSoreness),
      'refreshment': serializer.toJson<int?>(refreshment),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'kss': serializer.toJson<int?>(kss),
    };
  }

  SleepCheckIn copyWith({
    String? id,
    String? sleepSessionId,
    String? type,
    DateTime? recordedAt,
    Value<int?> sleepiness = const Value.absent(),
    Value<int?> fatigue = const Value.absent(),
    Value<int?> mentalClarity = const Value.absent(),
    Value<int?> physicalFatigue = const Value.absent(),
    Value<int?> muscleSoreness = const Value.absent(),
    Value<int?> refreshment = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<int?> kss = const Value.absent(),
  }) => SleepCheckIn(
    id: id ?? this.id,
    sleepSessionId: sleepSessionId ?? this.sleepSessionId,
    type: type ?? this.type,
    recordedAt: recordedAt ?? this.recordedAt,
    sleepiness: sleepiness.present ? sleepiness.value : this.sleepiness,
    fatigue: fatigue.present ? fatigue.value : this.fatigue,
    mentalClarity: mentalClarity.present
        ? mentalClarity.value
        : this.mentalClarity,
    physicalFatigue: physicalFatigue.present
        ? physicalFatigue.value
        : this.physicalFatigue,
    muscleSoreness: muscleSoreness.present
        ? muscleSoreness.value
        : this.muscleSoreness,
    refreshment: refreshment.present ? refreshment.value : this.refreshment,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    kss: kss.present ? kss.value : this.kss,
  );
  SleepCheckIn copyWithCompanion(SleepCheckInsCompanion data) {
    return SleepCheckIn(
      id: data.id.present ? data.id.value : this.id,
      sleepSessionId: data.sleepSessionId.present
          ? data.sleepSessionId.value
          : this.sleepSessionId,
      type: data.type.present ? data.type.value : this.type,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      sleepiness: data.sleepiness.present
          ? data.sleepiness.value
          : this.sleepiness,
      fatigue: data.fatigue.present ? data.fatigue.value : this.fatigue,
      mentalClarity: data.mentalClarity.present
          ? data.mentalClarity.value
          : this.mentalClarity,
      physicalFatigue: data.physicalFatigue.present
          ? data.physicalFatigue.value
          : this.physicalFatigue,
      muscleSoreness: data.muscleSoreness.present
          ? data.muscleSoreness.value
          : this.muscleSoreness,
      refreshment: data.refreshment.present
          ? data.refreshment.value
          : this.refreshment,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      kss: data.kss.present ? data.kss.value : this.kss,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepCheckIn(')
          ..write('id: $id, ')
          ..write('sleepSessionId: $sleepSessionId, ')
          ..write('type: $type, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('sleepiness: $sleepiness, ')
          ..write('fatigue: $fatigue, ')
          ..write('mentalClarity: $mentalClarity, ')
          ..write('physicalFatigue: $physicalFatigue, ')
          ..write('muscleSoreness: $muscleSoreness, ')
          ..write('refreshment: $refreshment, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('kss: $kss')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sleepSessionId,
    type,
    recordedAt,
    sleepiness,
    fatigue,
    mentalClarity,
    physicalFatigue,
    muscleSoreness,
    refreshment,
    note,
    createdAt,
    updatedAt,
    kss,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepCheckIn &&
          other.id == this.id &&
          other.sleepSessionId == this.sleepSessionId &&
          other.type == this.type &&
          other.recordedAt == this.recordedAt &&
          other.sleepiness == this.sleepiness &&
          other.fatigue == this.fatigue &&
          other.mentalClarity == this.mentalClarity &&
          other.physicalFatigue == this.physicalFatigue &&
          other.muscleSoreness == this.muscleSoreness &&
          other.refreshment == this.refreshment &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.kss == this.kss);
}

class SleepCheckInsCompanion extends UpdateCompanion<SleepCheckIn> {
  final Value<String> id;
  final Value<String> sleepSessionId;
  final Value<String> type;
  final Value<DateTime> recordedAt;
  final Value<int?> sleepiness;
  final Value<int?> fatigue;
  final Value<int?> mentalClarity;
  final Value<int?> physicalFatigue;
  final Value<int?> muscleSoreness;
  final Value<int?> refreshment;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int?> kss;
  final Value<int> rowid;
  const SleepCheckInsCompanion({
    this.id = const Value.absent(),
    this.sleepSessionId = const Value.absent(),
    this.type = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.sleepiness = const Value.absent(),
    this.fatigue = const Value.absent(),
    this.mentalClarity = const Value.absent(),
    this.physicalFatigue = const Value.absent(),
    this.muscleSoreness = const Value.absent(),
    this.refreshment = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.kss = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepCheckInsCompanion.insert({
    required String id,
    required String sleepSessionId,
    required String type,
    required DateTime recordedAt,
    this.sleepiness = const Value.absent(),
    this.fatigue = const Value.absent(),
    this.mentalClarity = const Value.absent(),
    this.physicalFatigue = const Value.absent(),
    this.muscleSoreness = const Value.absent(),
    this.refreshment = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.kss = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sleepSessionId = Value(sleepSessionId),
       type = Value(type),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SleepCheckIn> custom({
    Expression<String>? id,
    Expression<String>? sleepSessionId,
    Expression<String>? type,
    Expression<DateTime>? recordedAt,
    Expression<int>? sleepiness,
    Expression<int>? fatigue,
    Expression<int>? mentalClarity,
    Expression<int>? physicalFatigue,
    Expression<int>? muscleSoreness,
    Expression<int>? refreshment,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? kss,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sleepSessionId != null) 'sleep_session_id': sleepSessionId,
      if (type != null) 'type': type,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (sleepiness != null) 'sleepiness': sleepiness,
      if (fatigue != null) 'fatigue': fatigue,
      if (mentalClarity != null) 'mental_clarity': mentalClarity,
      if (physicalFatigue != null) 'physical_fatigue': physicalFatigue,
      if (muscleSoreness != null) 'muscle_soreness': muscleSoreness,
      if (refreshment != null) 'refreshment': refreshment,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (kss != null) 'kss': kss,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepCheckInsCompanion copyWith({
    Value<String>? id,
    Value<String>? sleepSessionId,
    Value<String>? type,
    Value<DateTime>? recordedAt,
    Value<int?>? sleepiness,
    Value<int?>? fatigue,
    Value<int?>? mentalClarity,
    Value<int?>? physicalFatigue,
    Value<int?>? muscleSoreness,
    Value<int?>? refreshment,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int?>? kss,
    Value<int>? rowid,
  }) {
    return SleepCheckInsCompanion(
      id: id ?? this.id,
      sleepSessionId: sleepSessionId ?? this.sleepSessionId,
      type: type ?? this.type,
      recordedAt: recordedAt ?? this.recordedAt,
      sleepiness: sleepiness ?? this.sleepiness,
      fatigue: fatigue ?? this.fatigue,
      mentalClarity: mentalClarity ?? this.mentalClarity,
      physicalFatigue: physicalFatigue ?? this.physicalFatigue,
      muscleSoreness: muscleSoreness ?? this.muscleSoreness,
      refreshment: refreshment ?? this.refreshment,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      kss: kss ?? this.kss,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sleepSessionId.present) {
      map['sleep_session_id'] = Variable<String>(sleepSessionId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (sleepiness.present) {
      map['sleepiness'] = Variable<int>(sleepiness.value);
    }
    if (fatigue.present) {
      map['fatigue'] = Variable<int>(fatigue.value);
    }
    if (mentalClarity.present) {
      map['mental_clarity'] = Variable<int>(mentalClarity.value);
    }
    if (physicalFatigue.present) {
      map['physical_fatigue'] = Variable<int>(physicalFatigue.value);
    }
    if (muscleSoreness.present) {
      map['muscle_soreness'] = Variable<int>(muscleSoreness.value);
    }
    if (refreshment.present) {
      map['refreshment'] = Variable<int>(refreshment.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (kss.present) {
      map['kss'] = Variable<int>(kss.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepCheckInsCompanion(')
          ..write('id: $id, ')
          ..write('sleepSessionId: $sleepSessionId, ')
          ..write('type: $type, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('sleepiness: $sleepiness, ')
          ..write('fatigue: $fatigue, ')
          ..write('mentalClarity: $mentalClarity, ')
          ..write('physicalFatigue: $physicalFatigue, ')
          ..write('muscleSoreness: $muscleSoreness, ')
          ..write('refreshment: $refreshment, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('kss: $kss, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GithubSyncJobsTable extends GithubSyncJobs
    with TableInfo<$GithubSyncJobsTable, GithubSyncJob> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GithubSyncJobsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _attemptCountMeta = const VerificationMeta(
    'attemptCount',
  );
  @override
  late final GeneratedColumn<int> attemptCount = GeneratedColumn<int>(
    'attempt_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityId,
    entityType,
    operation,
    status,
    attemptCount,
    lastError,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'github_sync_jobs';
  @override
  VerificationContext validateIntegrity(
    Insertable<GithubSyncJob> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('attempt_count')) {
      context.handle(
        _attemptCountMeta,
        attemptCount.isAcceptableOrUnknown(
          data['attempt_count']!,
          _attemptCountMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {entityId, entityType},
  ];
  @override
  GithubSyncJob map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GithubSyncJob(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      attemptCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt_count'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $GithubSyncJobsTable createAlias(String alias) {
    return $GithubSyncJobsTable(attachedDatabase, alias);
  }
}

class GithubSyncJob extends DataClass implements Insertable<GithubSyncJob> {
  final int id;
  final String entityId;
  final String entityType;
  final String operation;
  final String status;
  final int attemptCount;
  final String? lastError;
  final DateTime createdAt;
  final DateTime updatedAt;
  const GithubSyncJob({
    required this.id,
    required this.entityId,
    required this.entityType,
    required this.operation,
    required this.status,
    required this.attemptCount,
    this.lastError,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_id'] = Variable<String>(entityId);
    map['entity_type'] = Variable<String>(entityType);
    map['operation'] = Variable<String>(operation);
    map['status'] = Variable<String>(status);
    map['attempt_count'] = Variable<int>(attemptCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  GithubSyncJobsCompanion toCompanion(bool nullToAbsent) {
    return GithubSyncJobsCompanion(
      id: Value(id),
      entityId: Value(entityId),
      entityType: Value(entityType),
      operation: Value(operation),
      status: Value(status),
      attemptCount: Value(attemptCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory GithubSyncJob.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GithubSyncJob(
      id: serializer.fromJson<int>(json['id']),
      entityId: serializer.fromJson<String>(json['entityId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      operation: serializer.fromJson<String>(json['operation']),
      status: serializer.fromJson<String>(json['status']),
      attemptCount: serializer.fromJson<int>(json['attemptCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityId': serializer.toJson<String>(entityId),
      'entityType': serializer.toJson<String>(entityType),
      'operation': serializer.toJson<String>(operation),
      'status': serializer.toJson<String>(status),
      'attemptCount': serializer.toJson<int>(attemptCount),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  GithubSyncJob copyWith({
    int? id,
    String? entityId,
    String? entityType,
    String? operation,
    String? status,
    int? attemptCount,
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => GithubSyncJob(
    id: id ?? this.id,
    entityId: entityId ?? this.entityId,
    entityType: entityType ?? this.entityType,
    operation: operation ?? this.operation,
    status: status ?? this.status,
    attemptCount: attemptCount ?? this.attemptCount,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  GithubSyncJob copyWithCompanion(GithubSyncJobsCompanion data) {
    return GithubSyncJob(
      id: data.id.present ? data.id.value : this.id,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      operation: data.operation.present ? data.operation.value : this.operation,
      status: data.status.present ? data.status.value : this.status,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GithubSyncJob(')
          ..write('id: $id, ')
          ..write('entityId: $entityId, ')
          ..write('entityType: $entityType, ')
          ..write('operation: $operation, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entityId,
    entityType,
    operation,
    status,
    attemptCount,
    lastError,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GithubSyncJob &&
          other.id == this.id &&
          other.entityId == this.entityId &&
          other.entityType == this.entityType &&
          other.operation == this.operation &&
          other.status == this.status &&
          other.attemptCount == this.attemptCount &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GithubSyncJobsCompanion extends UpdateCompanion<GithubSyncJob> {
  final Value<int> id;
  final Value<String> entityId;
  final Value<String> entityType;
  final Value<String> operation;
  final Value<String> status;
  final Value<int> attemptCount;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const GithubSyncJobsCompanion({
    this.id = const Value.absent(),
    this.entityId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.operation = const Value.absent(),
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  GithubSyncJobsCompanion.insert({
    this.id = const Value.absent(),
    required String entityId,
    required String entityType,
    required String operation,
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : entityId = Value(entityId),
       entityType = Value(entityType),
       operation = Value(operation),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<GithubSyncJob> custom({
    Expression<int>? id,
    Expression<String>? entityId,
    Expression<String>? entityType,
    Expression<String>? operation,
    Expression<String>? status,
    Expression<int>? attemptCount,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityId != null) 'entity_id': entityId,
      if (entityType != null) 'entity_type': entityType,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  GithubSyncJobsCompanion copyWith({
    Value<int>? id,
    Value<String>? entityId,
    Value<String>? entityType,
    Value<String>? operation,
    Value<String>? status,
    Value<int>? attemptCount,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return GithubSyncJobsCompanion(
      id: id ?? this.id,
      entityId: entityId ?? this.entityId,
      entityType: entityType ?? this.entityType,
      operation: operation ?? this.operation,
      status: status ?? this.status,
      attemptCount: attemptCount ?? this.attemptCount,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attemptCount.present) {
      map['attempt_count'] = Variable<int>(attemptCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GithubSyncJobsCompanion(')
          ..write('id: $id, ')
          ..write('entityId: $entityId, ')
          ..write('entityType: $entityType, ')
          ..write('operation: $operation, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SleepEntryDraftsTable extends SleepEntryDrafts
    with TableInfo<$SleepEntryDraftsTable, SleepEntryDraft> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepEntryDraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, payloadJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_entry_drafts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepEntryDraft> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepEntryDraft map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepEntryDraft(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SleepEntryDraftsTable createAlias(String alias) {
    return $SleepEntryDraftsTable(attachedDatabase, alias);
  }
}

class SleepEntryDraft extends DataClass implements Insertable<SleepEntryDraft> {
  final String id;
  final String payloadJson;
  final DateTime updatedAt;
  const SleepEntryDraft({
    required this.id,
    required this.payloadJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SleepEntryDraftsCompanion toCompanion(bool nullToAbsent) {
    return SleepEntryDraftsCompanion(
      id: Value(id),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory SleepEntryDraft.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepEntryDraft(
      id: serializer.fromJson<String>(json['id']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SleepEntryDraft copyWith({
    String? id,
    String? payloadJson,
    DateTime? updatedAt,
  }) => SleepEntryDraft(
    id: id ?? this.id,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SleepEntryDraft copyWithCompanion(SleepEntryDraftsCompanion data) {
    return SleepEntryDraft(
      id: data.id.present ? data.id.value : this.id,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepEntryDraft(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payloadJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepEntryDraft &&
          other.id == this.id &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt);
}

class SleepEntryDraftsCompanion extends UpdateCompanion<SleepEntryDraft> {
  final Value<String> id;
  final Value<String> payloadJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SleepEntryDraftsCompanion({
    this.id = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepEntryDraftsCompanion.insert({
    required String id,
    required String payloadJson,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payloadJson = Value(payloadJson),
       updatedAt = Value(updatedAt);
  static Insertable<SleepEntryDraft> custom({
    Expression<String>? id,
    Expression<String>? payloadJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepEntryDraftsCompanion copyWith({
    Value<String>? id,
    Value<String>? payloadJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SleepEntryDraftsCompanion(
      id: id ?? this.id,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepEntryDraftsCompanion(')
          ..write('id: $id, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepNotificationActionReceiptsTable
    extends SleepNotificationActionReceipts
    with
        TableInfo<
          $SleepNotificationActionReceiptsTable,
          SleepNotificationActionReceipt
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepNotificationActionReceiptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _processedAtMeta = const VerificationMeta(
    'processedAt',
  );
  @override
  late final GeneratedColumn<DateTime> processedAt = GeneratedColumn<DateTime>(
    'processed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, processedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_notification_action_receipts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepNotificationActionReceipt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('processed_at')) {
      context.handle(
        _processedAtMeta,
        processedAt.isAcceptableOrUnknown(
          data['processed_at']!,
          _processedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_processedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepNotificationActionReceipt map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepNotificationActionReceipt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      processedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}processed_at'],
      )!,
    );
  }

  @override
  $SleepNotificationActionReceiptsTable createAlias(String alias) {
    return $SleepNotificationActionReceiptsTable(attachedDatabase, alias);
  }
}

class SleepNotificationActionReceipt extends DataClass
    implements Insertable<SleepNotificationActionReceipt> {
  final String id;
  final DateTime processedAt;
  const SleepNotificationActionReceipt({
    required this.id,
    required this.processedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['processed_at'] = Variable<DateTime>(processedAt);
    return map;
  }

  SleepNotificationActionReceiptsCompanion toCompanion(bool nullToAbsent) {
    return SleepNotificationActionReceiptsCompanion(
      id: Value(id),
      processedAt: Value(processedAt),
    );
  }

  factory SleepNotificationActionReceipt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepNotificationActionReceipt(
      id: serializer.fromJson<String>(json['id']),
      processedAt: serializer.fromJson<DateTime>(json['processedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'processedAt': serializer.toJson<DateTime>(processedAt),
    };
  }

  SleepNotificationActionReceipt copyWith({
    String? id,
    DateTime? processedAt,
  }) => SleepNotificationActionReceipt(
    id: id ?? this.id,
    processedAt: processedAt ?? this.processedAt,
  );
  SleepNotificationActionReceipt copyWithCompanion(
    SleepNotificationActionReceiptsCompanion data,
  ) {
    return SleepNotificationActionReceipt(
      id: data.id.present ? data.id.value : this.id,
      processedAt: data.processedAt.present
          ? data.processedAt.value
          : this.processedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepNotificationActionReceipt(')
          ..write('id: $id, ')
          ..write('processedAt: $processedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, processedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepNotificationActionReceipt &&
          other.id == this.id &&
          other.processedAt == this.processedAt);
}

class SleepNotificationActionReceiptsCompanion
    extends UpdateCompanion<SleepNotificationActionReceipt> {
  final Value<String> id;
  final Value<DateTime> processedAt;
  final Value<int> rowid;
  const SleepNotificationActionReceiptsCompanion({
    this.id = const Value.absent(),
    this.processedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepNotificationActionReceiptsCompanion.insert({
    required String id,
    required DateTime processedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       processedAt = Value(processedAt);
  static Insertable<SleepNotificationActionReceipt> custom({
    Expression<String>? id,
    Expression<DateTime>? processedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (processedAt != null) 'processed_at': processedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepNotificationActionReceiptsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? processedAt,
    Value<int>? rowid,
  }) {
    return SleepNotificationActionReceiptsCompanion(
      id: id ?? this.id,
      processedAt: processedAt ?? this.processedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (processedAt.present) {
      map['processed_at'] = Variable<DateTime>(processedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepNotificationActionReceiptsCompanion(')
          ..write('id: $id, ')
          ..write('processedAt: $processedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExternalSleepRecordsTable extends ExternalSleepRecords
    with TableInfo<$ExternalSleepRecordsTable, ExternalSleepRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExternalSleepRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transportMeta = const VerificationMeta(
    'transport',
  );
  @override
  late final GeneratedColumn<String> transport = GeneratedColumn<String>(
    'transport',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerRecordIdMeta = const VerificationMeta(
    'providerRecordId',
  );
  @override
  late final GeneratedColumn<String> providerRecordId = GeneratedColumn<String>(
    'provider_record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originPackageMeta = const VerificationMeta(
    'originPackage',
  );
  @override
  late final GeneratedColumn<String> originPackage = GeneratedColumn<String>(
    'origin_package',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordingMethodMeta = const VerificationMeta(
    'recordingMethod',
  );
  @override
  late final GeneratedColumn<int> recordingMethod = GeneratedColumn<int>(
    'recording_method',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceTypeMeta = const VerificationMeta(
    'deviceType',
  );
  @override
  late final GeneratedColumn<String> deviceType = GeneratedColumn<String>(
    'device_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceModelMeta = const VerificationMeta(
    'deviceModel',
  );
  @override
  late final GeneratedColumn<String> deviceModel = GeneratedColumn<String>(
    'device_model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> startAt =
      GeneratedColumn<int>(
        'start_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ExternalSleepRecordsTable.$converterstartAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> endAt =
      GeneratedColumn<int>(
        'end_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ExternalSleepRecordsTable.$converterendAt);
  static const VerificationMeta _startZoneOffsetSecondsMeta =
      const VerificationMeta('startZoneOffsetSeconds');
  @override
  late final GeneratedColumn<int> startZoneOffsetSeconds = GeneratedColumn<int>(
    'start_zone_offset_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endZoneOffsetSecondsMeta =
      const VerificationMeta('endZoneOffsetSeconds');
  @override
  late final GeneratedColumn<int> endZoneOffsetSeconds = GeneratedColumn<int>(
    'end_zone_offset_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vendorSleepDurationSecondsMeta =
      const VerificationMeta('vendorSleepDurationSeconds');
  @override
  late final GeneratedColumn<int> vendorSleepDurationSeconds =
      GeneratedColumn<int>(
        'vendor_sleep_duration_seconds',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _vendorSleepScoreMeta = const VerificationMeta(
    'vendorSleepScore',
  );
  @override
  late final GeneratedColumn<int> vendorSleepScore = GeneratedColumn<int>(
    'vendor_sleep_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> sourceUpdatedAt =
      GeneratedColumn<int>(
        'source_updated_at',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $ExternalSleepRecordsTable.$convertersourceUpdatedAtn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> importedAt =
      GeneratedColumn<int>(
        'imported_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $ExternalSleepRecordsTable.$converterimportedAt,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ExternalSleepRecordsTable.$converterupdatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> deletedAt =
      GeneratedColumn<int>(
        'deleted_at',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $ExternalSleepRecordsTable.$converterdeletedAtn,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    transport,
    providerRecordId,
    originPackage,
    recordingMethod,
    deviceId,
    deviceType,
    deviceModel,
    startAt,
    endAt,
    startZoneOffsetSeconds,
    endZoneOffsetSeconds,
    vendorSleepDurationSeconds,
    vendorSleepScore,
    sourceUpdatedAt,
    importedAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'external_sleep_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExternalSleepRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('transport')) {
      context.handle(
        _transportMeta,
        transport.isAcceptableOrUnknown(data['transport']!, _transportMeta),
      );
    } else if (isInserting) {
      context.missing(_transportMeta);
    }
    if (data.containsKey('provider_record_id')) {
      context.handle(
        _providerRecordIdMeta,
        providerRecordId.isAcceptableOrUnknown(
          data['provider_record_id']!,
          _providerRecordIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_providerRecordIdMeta);
    }
    if (data.containsKey('origin_package')) {
      context.handle(
        _originPackageMeta,
        originPackage.isAcceptableOrUnknown(
          data['origin_package']!,
          _originPackageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originPackageMeta);
    }
    if (data.containsKey('recording_method')) {
      context.handle(
        _recordingMethodMeta,
        recordingMethod.isAcceptableOrUnknown(
          data['recording_method']!,
          _recordingMethodMeta,
        ),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('device_type')) {
      context.handle(
        _deviceTypeMeta,
        deviceType.isAcceptableOrUnknown(data['device_type']!, _deviceTypeMeta),
      );
    }
    if (data.containsKey('device_model')) {
      context.handle(
        _deviceModelMeta,
        deviceModel.isAcceptableOrUnknown(
          data['device_model']!,
          _deviceModelMeta,
        ),
      );
    }
    if (data.containsKey('start_zone_offset_seconds')) {
      context.handle(
        _startZoneOffsetSecondsMeta,
        startZoneOffsetSeconds.isAcceptableOrUnknown(
          data['start_zone_offset_seconds']!,
          _startZoneOffsetSecondsMeta,
        ),
      );
    }
    if (data.containsKey('end_zone_offset_seconds')) {
      context.handle(
        _endZoneOffsetSecondsMeta,
        endZoneOffsetSeconds.isAcceptableOrUnknown(
          data['end_zone_offset_seconds']!,
          _endZoneOffsetSecondsMeta,
        ),
      );
    }
    if (data.containsKey('vendor_sleep_duration_seconds')) {
      context.handle(
        _vendorSleepDurationSecondsMeta,
        vendorSleepDurationSeconds.isAcceptableOrUnknown(
          data['vendor_sleep_duration_seconds']!,
          _vendorSleepDurationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('vendor_sleep_score')) {
      context.handle(
        _vendorSleepScoreMeta,
        vendorSleepScore.isAcceptableOrUnknown(
          data['vendor_sleep_score']!,
          _vendorSleepScoreMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {transport, providerRecordId},
  ];
  @override
  ExternalSleepRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExternalSleepRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      transport: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transport'],
      )!,
      providerRecordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_record_id'],
      )!,
      originPackage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_package'],
      )!,
      recordingMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recording_method'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      deviceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_type'],
      ),
      deviceModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_model'],
      ),
      startAt: $ExternalSleepRecordsTable.$converterstartAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}start_at'],
        )!,
      ),
      endAt: $ExternalSleepRecordsTable.$converterendAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}end_at'],
        )!,
      ),
      startZoneOffsetSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_zone_offset_seconds'],
      ),
      endZoneOffsetSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_zone_offset_seconds'],
      ),
      vendorSleepDurationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vendor_sleep_duration_seconds'],
      ),
      vendorSleepScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vendor_sleep_score'],
      ),
      sourceUpdatedAt: $ExternalSleepRecordsTable.$convertersourceUpdatedAtn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}source_updated_at'],
            ),
          ),
      importedAt: $ExternalSleepRecordsTable.$converterimportedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}imported_at'],
        )!,
      ),
      updatedAt: $ExternalSleepRecordsTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
      deletedAt: $ExternalSleepRecordsTable.$converterdeletedAtn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}deleted_at'],
        ),
      ),
    );
  }

  @override
  $ExternalSleepRecordsTable createAlias(String alias) {
    return $ExternalSleepRecordsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterstartAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime, int> $converterendAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime, int> $convertersourceUpdatedAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime?, int?> $convertersourceUpdatedAtn =
      NullAwareTypeConverter.wrap($convertersourceUpdatedAt);
  static TypeConverter<DateTime, int> $converterimportedAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime, int> $converterdeletedAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime?, int?> $converterdeletedAtn =
      NullAwareTypeConverter.wrap($converterdeletedAt);
}

class ExternalSleepRecordRow extends DataClass
    implements Insertable<ExternalSleepRecordRow> {
  final String id;
  final String transport;
  final String providerRecordId;
  final String originPackage;
  final int? recordingMethod;
  final String? deviceId;
  final String? deviceType;
  final String? deviceModel;
  final DateTime startAt;
  final DateTime endAt;
  final int? startZoneOffsetSeconds;
  final int? endZoneOffsetSeconds;
  final int? vendorSleepDurationSeconds;
  final int? vendorSleepScore;
  final DateTime? sourceUpdatedAt;
  final DateTime importedAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const ExternalSleepRecordRow({
    required this.id,
    required this.transport,
    required this.providerRecordId,
    required this.originPackage,
    this.recordingMethod,
    this.deviceId,
    this.deviceType,
    this.deviceModel,
    required this.startAt,
    required this.endAt,
    this.startZoneOffsetSeconds,
    this.endZoneOffsetSeconds,
    this.vendorSleepDurationSeconds,
    this.vendorSleepScore,
    this.sourceUpdatedAt,
    required this.importedAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['transport'] = Variable<String>(transport);
    map['provider_record_id'] = Variable<String>(providerRecordId);
    map['origin_package'] = Variable<String>(originPackage);
    if (!nullToAbsent || recordingMethod != null) {
      map['recording_method'] = Variable<int>(recordingMethod);
    }
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    if (!nullToAbsent || deviceType != null) {
      map['device_type'] = Variable<String>(deviceType);
    }
    if (!nullToAbsent || deviceModel != null) {
      map['device_model'] = Variable<String>(deviceModel);
    }
    {
      map['start_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterstartAt.toSql(startAt),
      );
    }
    {
      map['end_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterendAt.toSql(endAt),
      );
    }
    if (!nullToAbsent || startZoneOffsetSeconds != null) {
      map['start_zone_offset_seconds'] = Variable<int>(startZoneOffsetSeconds);
    }
    if (!nullToAbsent || endZoneOffsetSeconds != null) {
      map['end_zone_offset_seconds'] = Variable<int>(endZoneOffsetSeconds);
    }
    if (!nullToAbsent || vendorSleepDurationSeconds != null) {
      map['vendor_sleep_duration_seconds'] = Variable<int>(
        vendorSleepDurationSeconds,
      );
    }
    if (!nullToAbsent || vendorSleepScore != null) {
      map['vendor_sleep_score'] = Variable<int>(vendorSleepScore);
    }
    if (!nullToAbsent || sourceUpdatedAt != null) {
      map['source_updated_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$convertersourceUpdatedAtn.toSql(
          sourceUpdatedAt,
        ),
      );
    }
    {
      map['imported_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterimportedAt.toSql(importedAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterdeletedAtn.toSql(deletedAt),
      );
    }
    return map;
  }

  ExternalSleepRecordsCompanion toCompanion(bool nullToAbsent) {
    return ExternalSleepRecordsCompanion(
      id: Value(id),
      transport: Value(transport),
      providerRecordId: Value(providerRecordId),
      originPackage: Value(originPackage),
      recordingMethod: recordingMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(recordingMethod),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      deviceType: deviceType == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceType),
      deviceModel: deviceModel == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceModel),
      startAt: Value(startAt),
      endAt: Value(endAt),
      startZoneOffsetSeconds: startZoneOffsetSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(startZoneOffsetSeconds),
      endZoneOffsetSeconds: endZoneOffsetSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(endZoneOffsetSeconds),
      vendorSleepDurationSeconds:
          vendorSleepDurationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(vendorSleepDurationSeconds),
      vendorSleepScore: vendorSleepScore == null && nullToAbsent
          ? const Value.absent()
          : Value(vendorSleepScore),
      sourceUpdatedAt: sourceUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUpdatedAt),
      importedAt: Value(importedAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ExternalSleepRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExternalSleepRecordRow(
      id: serializer.fromJson<String>(json['id']),
      transport: serializer.fromJson<String>(json['transport']),
      providerRecordId: serializer.fromJson<String>(json['providerRecordId']),
      originPackage: serializer.fromJson<String>(json['originPackage']),
      recordingMethod: serializer.fromJson<int?>(json['recordingMethod']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      deviceType: serializer.fromJson<String?>(json['deviceType']),
      deviceModel: serializer.fromJson<String?>(json['deviceModel']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      endAt: serializer.fromJson<DateTime>(json['endAt']),
      startZoneOffsetSeconds: serializer.fromJson<int?>(
        json['startZoneOffsetSeconds'],
      ),
      endZoneOffsetSeconds: serializer.fromJson<int?>(
        json['endZoneOffsetSeconds'],
      ),
      vendorSleepDurationSeconds: serializer.fromJson<int?>(
        json['vendorSleepDurationSeconds'],
      ),
      vendorSleepScore: serializer.fromJson<int?>(json['vendorSleepScore']),
      sourceUpdatedAt: serializer.fromJson<DateTime?>(json['sourceUpdatedAt']),
      importedAt: serializer.fromJson<DateTime>(json['importedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'transport': serializer.toJson<String>(transport),
      'providerRecordId': serializer.toJson<String>(providerRecordId),
      'originPackage': serializer.toJson<String>(originPackage),
      'recordingMethod': serializer.toJson<int?>(recordingMethod),
      'deviceId': serializer.toJson<String?>(deviceId),
      'deviceType': serializer.toJson<String?>(deviceType),
      'deviceModel': serializer.toJson<String?>(deviceModel),
      'startAt': serializer.toJson<DateTime>(startAt),
      'endAt': serializer.toJson<DateTime>(endAt),
      'startZoneOffsetSeconds': serializer.toJson<int?>(startZoneOffsetSeconds),
      'endZoneOffsetSeconds': serializer.toJson<int?>(endZoneOffsetSeconds),
      'vendorSleepDurationSeconds': serializer.toJson<int?>(
        vendorSleepDurationSeconds,
      ),
      'vendorSleepScore': serializer.toJson<int?>(vendorSleepScore),
      'sourceUpdatedAt': serializer.toJson<DateTime?>(sourceUpdatedAt),
      'importedAt': serializer.toJson<DateTime>(importedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ExternalSleepRecordRow copyWith({
    String? id,
    String? transport,
    String? providerRecordId,
    String? originPackage,
    Value<int?> recordingMethod = const Value.absent(),
    Value<String?> deviceId = const Value.absent(),
    Value<String?> deviceType = const Value.absent(),
    Value<String?> deviceModel = const Value.absent(),
    DateTime? startAt,
    DateTime? endAt,
    Value<int?> startZoneOffsetSeconds = const Value.absent(),
    Value<int?> endZoneOffsetSeconds = const Value.absent(),
    Value<int?> vendorSleepDurationSeconds = const Value.absent(),
    Value<int?> vendorSleepScore = const Value.absent(),
    Value<DateTime?> sourceUpdatedAt = const Value.absent(),
    DateTime? importedAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ExternalSleepRecordRow(
    id: id ?? this.id,
    transport: transport ?? this.transport,
    providerRecordId: providerRecordId ?? this.providerRecordId,
    originPackage: originPackage ?? this.originPackage,
    recordingMethod: recordingMethod.present
        ? recordingMethod.value
        : this.recordingMethod,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    deviceType: deviceType.present ? deviceType.value : this.deviceType,
    deviceModel: deviceModel.present ? deviceModel.value : this.deviceModel,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    startZoneOffsetSeconds: startZoneOffsetSeconds.present
        ? startZoneOffsetSeconds.value
        : this.startZoneOffsetSeconds,
    endZoneOffsetSeconds: endZoneOffsetSeconds.present
        ? endZoneOffsetSeconds.value
        : this.endZoneOffsetSeconds,
    vendorSleepDurationSeconds: vendorSleepDurationSeconds.present
        ? vendorSleepDurationSeconds.value
        : this.vendorSleepDurationSeconds,
    vendorSleepScore: vendorSleepScore.present
        ? vendorSleepScore.value
        : this.vendorSleepScore,
    sourceUpdatedAt: sourceUpdatedAt.present
        ? sourceUpdatedAt.value
        : this.sourceUpdatedAt,
    importedAt: importedAt ?? this.importedAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ExternalSleepRecordRow copyWithCompanion(ExternalSleepRecordsCompanion data) {
    return ExternalSleepRecordRow(
      id: data.id.present ? data.id.value : this.id,
      transport: data.transport.present ? data.transport.value : this.transport,
      providerRecordId: data.providerRecordId.present
          ? data.providerRecordId.value
          : this.providerRecordId,
      originPackage: data.originPackage.present
          ? data.originPackage.value
          : this.originPackage,
      recordingMethod: data.recordingMethod.present
          ? data.recordingMethod.value
          : this.recordingMethod,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      deviceType: data.deviceType.present
          ? data.deviceType.value
          : this.deviceType,
      deviceModel: data.deviceModel.present
          ? data.deviceModel.value
          : this.deviceModel,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      startZoneOffsetSeconds: data.startZoneOffsetSeconds.present
          ? data.startZoneOffsetSeconds.value
          : this.startZoneOffsetSeconds,
      endZoneOffsetSeconds: data.endZoneOffsetSeconds.present
          ? data.endZoneOffsetSeconds.value
          : this.endZoneOffsetSeconds,
      vendorSleepDurationSeconds: data.vendorSleepDurationSeconds.present
          ? data.vendorSleepDurationSeconds.value
          : this.vendorSleepDurationSeconds,
      vendorSleepScore: data.vendorSleepScore.present
          ? data.vendorSleepScore.value
          : this.vendorSleepScore,
      sourceUpdatedAt: data.sourceUpdatedAt.present
          ? data.sourceUpdatedAt.value
          : this.sourceUpdatedAt,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExternalSleepRecordRow(')
          ..write('id: $id, ')
          ..write('transport: $transport, ')
          ..write('providerRecordId: $providerRecordId, ')
          ..write('originPackage: $originPackage, ')
          ..write('recordingMethod: $recordingMethod, ')
          ..write('deviceId: $deviceId, ')
          ..write('deviceType: $deviceType, ')
          ..write('deviceModel: $deviceModel, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('startZoneOffsetSeconds: $startZoneOffsetSeconds, ')
          ..write('endZoneOffsetSeconds: $endZoneOffsetSeconds, ')
          ..write('vendorSleepDurationSeconds: $vendorSleepDurationSeconds, ')
          ..write('vendorSleepScore: $vendorSleepScore, ')
          ..write('sourceUpdatedAt: $sourceUpdatedAt, ')
          ..write('importedAt: $importedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    transport,
    providerRecordId,
    originPackage,
    recordingMethod,
    deviceId,
    deviceType,
    deviceModel,
    startAt,
    endAt,
    startZoneOffsetSeconds,
    endZoneOffsetSeconds,
    vendorSleepDurationSeconds,
    vendorSleepScore,
    sourceUpdatedAt,
    importedAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExternalSleepRecordRow &&
          other.id == this.id &&
          other.transport == this.transport &&
          other.providerRecordId == this.providerRecordId &&
          other.originPackage == this.originPackage &&
          other.recordingMethod == this.recordingMethod &&
          other.deviceId == this.deviceId &&
          other.deviceType == this.deviceType &&
          other.deviceModel == this.deviceModel &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.startZoneOffsetSeconds == this.startZoneOffsetSeconds &&
          other.endZoneOffsetSeconds == this.endZoneOffsetSeconds &&
          other.vendorSleepDurationSeconds == this.vendorSleepDurationSeconds &&
          other.vendorSleepScore == this.vendorSleepScore &&
          other.sourceUpdatedAt == this.sourceUpdatedAt &&
          other.importedAt == this.importedAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class ExternalSleepRecordsCompanion
    extends UpdateCompanion<ExternalSleepRecordRow> {
  final Value<String> id;
  final Value<String> transport;
  final Value<String> providerRecordId;
  final Value<String> originPackage;
  final Value<int?> recordingMethod;
  final Value<String?> deviceId;
  final Value<String?> deviceType;
  final Value<String?> deviceModel;
  final Value<DateTime> startAt;
  final Value<DateTime> endAt;
  final Value<int?> startZoneOffsetSeconds;
  final Value<int?> endZoneOffsetSeconds;
  final Value<int?> vendorSleepDurationSeconds;
  final Value<int?> vendorSleepScore;
  final Value<DateTime?> sourceUpdatedAt;
  final Value<DateTime> importedAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ExternalSleepRecordsCompanion({
    this.id = const Value.absent(),
    this.transport = const Value.absent(),
    this.providerRecordId = const Value.absent(),
    this.originPackage = const Value.absent(),
    this.recordingMethod = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.deviceType = const Value.absent(),
    this.deviceModel = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.startZoneOffsetSeconds = const Value.absent(),
    this.endZoneOffsetSeconds = const Value.absent(),
    this.vendorSleepDurationSeconds = const Value.absent(),
    this.vendorSleepScore = const Value.absent(),
    this.sourceUpdatedAt = const Value.absent(),
    this.importedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExternalSleepRecordsCompanion.insert({
    required String id,
    required String transport,
    required String providerRecordId,
    required String originPackage,
    this.recordingMethod = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.deviceType = const Value.absent(),
    this.deviceModel = const Value.absent(),
    required DateTime startAt,
    required DateTime endAt,
    this.startZoneOffsetSeconds = const Value.absent(),
    this.endZoneOffsetSeconds = const Value.absent(),
    this.vendorSleepDurationSeconds = const Value.absent(),
    this.vendorSleepScore = const Value.absent(),
    this.sourceUpdatedAt = const Value.absent(),
    required DateTime importedAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       transport = Value(transport),
       providerRecordId = Value(providerRecordId),
       originPackage = Value(originPackage),
       startAt = Value(startAt),
       endAt = Value(endAt),
       importedAt = Value(importedAt),
       updatedAt = Value(updatedAt);
  static Insertable<ExternalSleepRecordRow> custom({
    Expression<String>? id,
    Expression<String>? transport,
    Expression<String>? providerRecordId,
    Expression<String>? originPackage,
    Expression<int>? recordingMethod,
    Expression<String>? deviceId,
    Expression<String>? deviceType,
    Expression<String>? deviceModel,
    Expression<int>? startAt,
    Expression<int>? endAt,
    Expression<int>? startZoneOffsetSeconds,
    Expression<int>? endZoneOffsetSeconds,
    Expression<int>? vendorSleepDurationSeconds,
    Expression<int>? vendorSleepScore,
    Expression<int>? sourceUpdatedAt,
    Expression<int>? importedAt,
    Expression<int>? updatedAt,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transport != null) 'transport': transport,
      if (providerRecordId != null) 'provider_record_id': providerRecordId,
      if (originPackage != null) 'origin_package': originPackage,
      if (recordingMethod != null) 'recording_method': recordingMethod,
      if (deviceId != null) 'device_id': deviceId,
      if (deviceType != null) 'device_type': deviceType,
      if (deviceModel != null) 'device_model': deviceModel,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (startZoneOffsetSeconds != null)
        'start_zone_offset_seconds': startZoneOffsetSeconds,
      if (endZoneOffsetSeconds != null)
        'end_zone_offset_seconds': endZoneOffsetSeconds,
      if (vendorSleepDurationSeconds != null)
        'vendor_sleep_duration_seconds': vendorSleepDurationSeconds,
      if (vendorSleepScore != null) 'vendor_sleep_score': vendorSleepScore,
      if (sourceUpdatedAt != null) 'source_updated_at': sourceUpdatedAt,
      if (importedAt != null) 'imported_at': importedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExternalSleepRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? transport,
    Value<String>? providerRecordId,
    Value<String>? originPackage,
    Value<int?>? recordingMethod,
    Value<String?>? deviceId,
    Value<String?>? deviceType,
    Value<String?>? deviceModel,
    Value<DateTime>? startAt,
    Value<DateTime>? endAt,
    Value<int?>? startZoneOffsetSeconds,
    Value<int?>? endZoneOffsetSeconds,
    Value<int?>? vendorSleepDurationSeconds,
    Value<int?>? vendorSleepScore,
    Value<DateTime?>? sourceUpdatedAt,
    Value<DateTime>? importedAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ExternalSleepRecordsCompanion(
      id: id ?? this.id,
      transport: transport ?? this.transport,
      providerRecordId: providerRecordId ?? this.providerRecordId,
      originPackage: originPackage ?? this.originPackage,
      recordingMethod: recordingMethod ?? this.recordingMethod,
      deviceId: deviceId ?? this.deviceId,
      deviceType: deviceType ?? this.deviceType,
      deviceModel: deviceModel ?? this.deviceModel,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      startZoneOffsetSeconds:
          startZoneOffsetSeconds ?? this.startZoneOffsetSeconds,
      endZoneOffsetSeconds: endZoneOffsetSeconds ?? this.endZoneOffsetSeconds,
      vendorSleepDurationSeconds:
          vendorSleepDurationSeconds ?? this.vendorSleepDurationSeconds,
      vendorSleepScore: vendorSleepScore ?? this.vendorSleepScore,
      sourceUpdatedAt: sourceUpdatedAt ?? this.sourceUpdatedAt,
      importedAt: importedAt ?? this.importedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (transport.present) {
      map['transport'] = Variable<String>(transport.value);
    }
    if (providerRecordId.present) {
      map['provider_record_id'] = Variable<String>(providerRecordId.value);
    }
    if (originPackage.present) {
      map['origin_package'] = Variable<String>(originPackage.value);
    }
    if (recordingMethod.present) {
      map['recording_method'] = Variable<int>(recordingMethod.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (deviceType.present) {
      map['device_type'] = Variable<String>(deviceType.value);
    }
    if (deviceModel.present) {
      map['device_model'] = Variable<String>(deviceModel.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterstartAt.toSql(startAt.value),
      );
    }
    if (endAt.present) {
      map['end_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterendAt.toSql(endAt.value),
      );
    }
    if (startZoneOffsetSeconds.present) {
      map['start_zone_offset_seconds'] = Variable<int>(
        startZoneOffsetSeconds.value,
      );
    }
    if (endZoneOffsetSeconds.present) {
      map['end_zone_offset_seconds'] = Variable<int>(
        endZoneOffsetSeconds.value,
      );
    }
    if (vendorSleepDurationSeconds.present) {
      map['vendor_sleep_duration_seconds'] = Variable<int>(
        vendorSleepDurationSeconds.value,
      );
    }
    if (vendorSleepScore.present) {
      map['vendor_sleep_score'] = Variable<int>(vendorSleepScore.value);
    }
    if (sourceUpdatedAt.present) {
      map['source_updated_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$convertersourceUpdatedAtn.toSql(
          sourceUpdatedAt.value,
        ),
      );
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterimportedAt.toSql(importedAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(
        $ExternalSleepRecordsTable.$converterdeletedAtn.toSql(deletedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExternalSleepRecordsCompanion(')
          ..write('id: $id, ')
          ..write('transport: $transport, ')
          ..write('providerRecordId: $providerRecordId, ')
          ..write('originPackage: $originPackage, ')
          ..write('recordingMethod: $recordingMethod, ')
          ..write('deviceId: $deviceId, ')
          ..write('deviceType: $deviceType, ')
          ..write('deviceModel: $deviceModel, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('startZoneOffsetSeconds: $startZoneOffsetSeconds, ')
          ..write('endZoneOffsetSeconds: $endZoneOffsetSeconds, ')
          ..write('vendorSleepDurationSeconds: $vendorSleepDurationSeconds, ')
          ..write('vendorSleepScore: $vendorSleepScore, ')
          ..write('sourceUpdatedAt: $sourceUpdatedAt, ')
          ..write('importedAt: $importedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExternalSleepSessionsTable extends ExternalSleepSessions
    with TableInfo<$ExternalSleepSessionsTable, ExternalSleepSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExternalSleepSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _externalSleepRecordIdMeta =
      const VerificationMeta('externalSleepRecordId');
  @override
  late final GeneratedColumn<String> externalSleepRecordId =
      GeneratedColumn<String>(
        'external_sleep_record_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES external_sleep_records (id) ON DELETE CASCADE',
        ),
      );
  static const VerificationMeta _sourceSessionIndexMeta =
      const VerificationMeta('sourceSessionIndex');
  @override
  late final GeneratedColumn<int> sourceSessionIndex = GeneratedColumn<int>(
    'source_session_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> startAt =
      GeneratedColumn<int>(
        'start_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ExternalSleepSessionsTable.$converterstartAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> endAt =
      GeneratedColumn<int>(
        'end_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ExternalSleepSessionsTable.$converterendAt);
  static const VerificationMeta _startZoneOffsetSecondsMeta =
      const VerificationMeta('startZoneOffsetSeconds');
  @override
  late final GeneratedColumn<int> startZoneOffsetSeconds = GeneratedColumn<int>(
    'start_zone_offset_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endZoneOffsetSecondsMeta =
      const VerificationMeta('endZoneOffsetSeconds');
  @override
  late final GeneratedColumn<int> endZoneOffsetSeconds = GeneratedColumn<int>(
    'end_zone_offset_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vendorDurationSecondsMeta =
      const VerificationMeta('vendorDurationSeconds');
  @override
  late final GeneratedColumn<int> vendorDurationSeconds = GeneratedColumn<int>(
    'vendor_duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    externalSleepRecordId,
    sourceSessionIndex,
    startAt,
    endAt,
    startZoneOffsetSeconds,
    endZoneOffsetSeconds,
    vendorDurationSeconds,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'external_sleep_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExternalSleepSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('external_sleep_record_id')) {
      context.handle(
        _externalSleepRecordIdMeta,
        externalSleepRecordId.isAcceptableOrUnknown(
          data['external_sleep_record_id']!,
          _externalSleepRecordIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_externalSleepRecordIdMeta);
    }
    if (data.containsKey('source_session_index')) {
      context.handle(
        _sourceSessionIndexMeta,
        sourceSessionIndex.isAcceptableOrUnknown(
          data['source_session_index']!,
          _sourceSessionIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceSessionIndexMeta);
    }
    if (data.containsKey('start_zone_offset_seconds')) {
      context.handle(
        _startZoneOffsetSecondsMeta,
        startZoneOffsetSeconds.isAcceptableOrUnknown(
          data['start_zone_offset_seconds']!,
          _startZoneOffsetSecondsMeta,
        ),
      );
    }
    if (data.containsKey('end_zone_offset_seconds')) {
      context.handle(
        _endZoneOffsetSecondsMeta,
        endZoneOffsetSeconds.isAcceptableOrUnknown(
          data['end_zone_offset_seconds']!,
          _endZoneOffsetSecondsMeta,
        ),
      );
    }
    if (data.containsKey('vendor_duration_seconds')) {
      context.handle(
        _vendorDurationSecondsMeta,
        vendorDurationSeconds.isAcceptableOrUnknown(
          data['vendor_duration_seconds']!,
          _vendorDurationSecondsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {externalSleepRecordId, sourceSessionIndex},
  ];
  @override
  ExternalSleepSessionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExternalSleepSessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      externalSleepRecordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_sleep_record_id'],
      )!,
      sourceSessionIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_session_index'],
      )!,
      startAt: $ExternalSleepSessionsTable.$converterstartAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}start_at'],
        )!,
      ),
      endAt: $ExternalSleepSessionsTable.$converterendAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}end_at'],
        )!,
      ),
      startZoneOffsetSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_zone_offset_seconds'],
      ),
      endZoneOffsetSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_zone_offset_seconds'],
      ),
      vendorDurationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vendor_duration_seconds'],
      ),
    );
  }

  @override
  $ExternalSleepSessionsTable createAlias(String alias) {
    return $ExternalSleepSessionsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterstartAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime, int> $converterendAt =
      const _UtcEpochMillisConverter();
}

class ExternalSleepSessionRow extends DataClass
    implements Insertable<ExternalSleepSessionRow> {
  final String id;
  final String externalSleepRecordId;
  final int sourceSessionIndex;
  final DateTime startAt;
  final DateTime endAt;
  final int? startZoneOffsetSeconds;
  final int? endZoneOffsetSeconds;
  final int? vendorDurationSeconds;
  const ExternalSleepSessionRow({
    required this.id,
    required this.externalSleepRecordId,
    required this.sourceSessionIndex,
    required this.startAt,
    required this.endAt,
    this.startZoneOffsetSeconds,
    this.endZoneOffsetSeconds,
    this.vendorDurationSeconds,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['external_sleep_record_id'] = Variable<String>(externalSleepRecordId);
    map['source_session_index'] = Variable<int>(sourceSessionIndex);
    {
      map['start_at'] = Variable<int>(
        $ExternalSleepSessionsTable.$converterstartAt.toSql(startAt),
      );
    }
    {
      map['end_at'] = Variable<int>(
        $ExternalSleepSessionsTable.$converterendAt.toSql(endAt),
      );
    }
    if (!nullToAbsent || startZoneOffsetSeconds != null) {
      map['start_zone_offset_seconds'] = Variable<int>(startZoneOffsetSeconds);
    }
    if (!nullToAbsent || endZoneOffsetSeconds != null) {
      map['end_zone_offset_seconds'] = Variable<int>(endZoneOffsetSeconds);
    }
    if (!nullToAbsent || vendorDurationSeconds != null) {
      map['vendor_duration_seconds'] = Variable<int>(vendorDurationSeconds);
    }
    return map;
  }

  ExternalSleepSessionsCompanion toCompanion(bool nullToAbsent) {
    return ExternalSleepSessionsCompanion(
      id: Value(id),
      externalSleepRecordId: Value(externalSleepRecordId),
      sourceSessionIndex: Value(sourceSessionIndex),
      startAt: Value(startAt),
      endAt: Value(endAt),
      startZoneOffsetSeconds: startZoneOffsetSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(startZoneOffsetSeconds),
      endZoneOffsetSeconds: endZoneOffsetSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(endZoneOffsetSeconds),
      vendorDurationSeconds: vendorDurationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(vendorDurationSeconds),
    );
  }

  factory ExternalSleepSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExternalSleepSessionRow(
      id: serializer.fromJson<String>(json['id']),
      externalSleepRecordId: serializer.fromJson<String>(
        json['externalSleepRecordId'],
      ),
      sourceSessionIndex: serializer.fromJson<int>(json['sourceSessionIndex']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      endAt: serializer.fromJson<DateTime>(json['endAt']),
      startZoneOffsetSeconds: serializer.fromJson<int?>(
        json['startZoneOffsetSeconds'],
      ),
      endZoneOffsetSeconds: serializer.fromJson<int?>(
        json['endZoneOffsetSeconds'],
      ),
      vendorDurationSeconds: serializer.fromJson<int?>(
        json['vendorDurationSeconds'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'externalSleepRecordId': serializer.toJson<String>(externalSleepRecordId),
      'sourceSessionIndex': serializer.toJson<int>(sourceSessionIndex),
      'startAt': serializer.toJson<DateTime>(startAt),
      'endAt': serializer.toJson<DateTime>(endAt),
      'startZoneOffsetSeconds': serializer.toJson<int?>(startZoneOffsetSeconds),
      'endZoneOffsetSeconds': serializer.toJson<int?>(endZoneOffsetSeconds),
      'vendorDurationSeconds': serializer.toJson<int?>(vendorDurationSeconds),
    };
  }

  ExternalSleepSessionRow copyWith({
    String? id,
    String? externalSleepRecordId,
    int? sourceSessionIndex,
    DateTime? startAt,
    DateTime? endAt,
    Value<int?> startZoneOffsetSeconds = const Value.absent(),
    Value<int?> endZoneOffsetSeconds = const Value.absent(),
    Value<int?> vendorDurationSeconds = const Value.absent(),
  }) => ExternalSleepSessionRow(
    id: id ?? this.id,
    externalSleepRecordId: externalSleepRecordId ?? this.externalSleepRecordId,
    sourceSessionIndex: sourceSessionIndex ?? this.sourceSessionIndex,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    startZoneOffsetSeconds: startZoneOffsetSeconds.present
        ? startZoneOffsetSeconds.value
        : this.startZoneOffsetSeconds,
    endZoneOffsetSeconds: endZoneOffsetSeconds.present
        ? endZoneOffsetSeconds.value
        : this.endZoneOffsetSeconds,
    vendorDurationSeconds: vendorDurationSeconds.present
        ? vendorDurationSeconds.value
        : this.vendorDurationSeconds,
  );
  ExternalSleepSessionRow copyWithCompanion(
    ExternalSleepSessionsCompanion data,
  ) {
    return ExternalSleepSessionRow(
      id: data.id.present ? data.id.value : this.id,
      externalSleepRecordId: data.externalSleepRecordId.present
          ? data.externalSleepRecordId.value
          : this.externalSleepRecordId,
      sourceSessionIndex: data.sourceSessionIndex.present
          ? data.sourceSessionIndex.value
          : this.sourceSessionIndex,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      startZoneOffsetSeconds: data.startZoneOffsetSeconds.present
          ? data.startZoneOffsetSeconds.value
          : this.startZoneOffsetSeconds,
      endZoneOffsetSeconds: data.endZoneOffsetSeconds.present
          ? data.endZoneOffsetSeconds.value
          : this.endZoneOffsetSeconds,
      vendorDurationSeconds: data.vendorDurationSeconds.present
          ? data.vendorDurationSeconds.value
          : this.vendorDurationSeconds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExternalSleepSessionRow(')
          ..write('id: $id, ')
          ..write('externalSleepRecordId: $externalSleepRecordId, ')
          ..write('sourceSessionIndex: $sourceSessionIndex, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('startZoneOffsetSeconds: $startZoneOffsetSeconds, ')
          ..write('endZoneOffsetSeconds: $endZoneOffsetSeconds, ')
          ..write('vendorDurationSeconds: $vendorDurationSeconds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    externalSleepRecordId,
    sourceSessionIndex,
    startAt,
    endAt,
    startZoneOffsetSeconds,
    endZoneOffsetSeconds,
    vendorDurationSeconds,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExternalSleepSessionRow &&
          other.id == this.id &&
          other.externalSleepRecordId == this.externalSleepRecordId &&
          other.sourceSessionIndex == this.sourceSessionIndex &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.startZoneOffsetSeconds == this.startZoneOffsetSeconds &&
          other.endZoneOffsetSeconds == this.endZoneOffsetSeconds &&
          other.vendorDurationSeconds == this.vendorDurationSeconds);
}

class ExternalSleepSessionsCompanion
    extends UpdateCompanion<ExternalSleepSessionRow> {
  final Value<String> id;
  final Value<String> externalSleepRecordId;
  final Value<int> sourceSessionIndex;
  final Value<DateTime> startAt;
  final Value<DateTime> endAt;
  final Value<int?> startZoneOffsetSeconds;
  final Value<int?> endZoneOffsetSeconds;
  final Value<int?> vendorDurationSeconds;
  final Value<int> rowid;
  const ExternalSleepSessionsCompanion({
    this.id = const Value.absent(),
    this.externalSleepRecordId = const Value.absent(),
    this.sourceSessionIndex = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.startZoneOffsetSeconds = const Value.absent(),
    this.endZoneOffsetSeconds = const Value.absent(),
    this.vendorDurationSeconds = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExternalSleepSessionsCompanion.insert({
    required String id,
    required String externalSleepRecordId,
    required int sourceSessionIndex,
    required DateTime startAt,
    required DateTime endAt,
    this.startZoneOffsetSeconds = const Value.absent(),
    this.endZoneOffsetSeconds = const Value.absent(),
    this.vendorDurationSeconds = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       externalSleepRecordId = Value(externalSleepRecordId),
       sourceSessionIndex = Value(sourceSessionIndex),
       startAt = Value(startAt),
       endAt = Value(endAt);
  static Insertable<ExternalSleepSessionRow> custom({
    Expression<String>? id,
    Expression<String>? externalSleepRecordId,
    Expression<int>? sourceSessionIndex,
    Expression<int>? startAt,
    Expression<int>? endAt,
    Expression<int>? startZoneOffsetSeconds,
    Expression<int>? endZoneOffsetSeconds,
    Expression<int>? vendorDurationSeconds,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (externalSleepRecordId != null)
        'external_sleep_record_id': externalSleepRecordId,
      if (sourceSessionIndex != null)
        'source_session_index': sourceSessionIndex,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (startZoneOffsetSeconds != null)
        'start_zone_offset_seconds': startZoneOffsetSeconds,
      if (endZoneOffsetSeconds != null)
        'end_zone_offset_seconds': endZoneOffsetSeconds,
      if (vendorDurationSeconds != null)
        'vendor_duration_seconds': vendorDurationSeconds,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExternalSleepSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? externalSleepRecordId,
    Value<int>? sourceSessionIndex,
    Value<DateTime>? startAt,
    Value<DateTime>? endAt,
    Value<int?>? startZoneOffsetSeconds,
    Value<int?>? endZoneOffsetSeconds,
    Value<int?>? vendorDurationSeconds,
    Value<int>? rowid,
  }) {
    return ExternalSleepSessionsCompanion(
      id: id ?? this.id,
      externalSleepRecordId:
          externalSleepRecordId ?? this.externalSleepRecordId,
      sourceSessionIndex: sourceSessionIndex ?? this.sourceSessionIndex,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      startZoneOffsetSeconds:
          startZoneOffsetSeconds ?? this.startZoneOffsetSeconds,
      endZoneOffsetSeconds: endZoneOffsetSeconds ?? this.endZoneOffsetSeconds,
      vendorDurationSeconds:
          vendorDurationSeconds ?? this.vendorDurationSeconds,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (externalSleepRecordId.present) {
      map['external_sleep_record_id'] = Variable<String>(
        externalSleepRecordId.value,
      );
    }
    if (sourceSessionIndex.present) {
      map['source_session_index'] = Variable<int>(sourceSessionIndex.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<int>(
        $ExternalSleepSessionsTable.$converterstartAt.toSql(startAt.value),
      );
    }
    if (endAt.present) {
      map['end_at'] = Variable<int>(
        $ExternalSleepSessionsTable.$converterendAt.toSql(endAt.value),
      );
    }
    if (startZoneOffsetSeconds.present) {
      map['start_zone_offset_seconds'] = Variable<int>(
        startZoneOffsetSeconds.value,
      );
    }
    if (endZoneOffsetSeconds.present) {
      map['end_zone_offset_seconds'] = Variable<int>(
        endZoneOffsetSeconds.value,
      );
    }
    if (vendorDurationSeconds.present) {
      map['vendor_duration_seconds'] = Variable<int>(
        vendorDurationSeconds.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExternalSleepSessionsCompanion(')
          ..write('id: $id, ')
          ..write('externalSleepRecordId: $externalSleepRecordId, ')
          ..write('sourceSessionIndex: $sourceSessionIndex, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('startZoneOffsetSeconds: $startZoneOffsetSeconds, ')
          ..write('endZoneOffsetSeconds: $endZoneOffsetSeconds, ')
          ..write('vendorDurationSeconds: $vendorDurationSeconds, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExternalSleepStagesTable extends ExternalSleepStages
    with TableInfo<$ExternalSleepStagesTable, ExternalSleepStageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExternalSleepStagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _externalSleepSessionIdMeta =
      const VerificationMeta('externalSleepSessionId');
  @override
  late final GeneratedColumn<String> externalSleepSessionId =
      GeneratedColumn<String>(
        'external_sleep_session_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES external_sleep_sessions (id) ON DELETE CASCADE',
        ),
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> startAt =
      GeneratedColumn<int>(
        'start_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ExternalSleepStagesTable.$converterstartAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> endAt =
      GeneratedColumn<int>(
        'end_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ExternalSleepStagesTable.$converterendAt);
  static const VerificationMeta _stageTypeMeta = const VerificationMeta(
    'stageType',
  );
  @override
  late final GeneratedColumn<String> stageType = GeneratedColumn<String>(
    'stage_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rawStageCodeMeta = const VerificationMeta(
    'rawStageCode',
  );
  @override
  late final GeneratedColumn<String> rawStageCode = GeneratedColumn<String>(
    'raw_stage_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    externalSleepSessionId,
    startAt,
    endAt,
    stageType,
    rawStageCode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'external_sleep_stages';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExternalSleepStageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('external_sleep_session_id')) {
      context.handle(
        _externalSleepSessionIdMeta,
        externalSleepSessionId.isAcceptableOrUnknown(
          data['external_sleep_session_id']!,
          _externalSleepSessionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_externalSleepSessionIdMeta);
    }
    if (data.containsKey('stage_type')) {
      context.handle(
        _stageTypeMeta,
        stageType.isAcceptableOrUnknown(data['stage_type']!, _stageTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_stageTypeMeta);
    }
    if (data.containsKey('raw_stage_code')) {
      context.handle(
        _rawStageCodeMeta,
        rawStageCode.isAcceptableOrUnknown(
          data['raw_stage_code']!,
          _rawStageCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rawStageCodeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExternalSleepStageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExternalSleepStageRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      externalSleepSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_sleep_session_id'],
      )!,
      startAt: $ExternalSleepStagesTable.$converterstartAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}start_at'],
        )!,
      ),
      endAt: $ExternalSleepStagesTable.$converterendAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}end_at'],
        )!,
      ),
      stageType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stage_type'],
      )!,
      rawStageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_stage_code'],
      )!,
    );
  }

  @override
  $ExternalSleepStagesTable createAlias(String alias) {
    return $ExternalSleepStagesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterstartAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime, int> $converterendAt =
      const _UtcEpochMillisConverter();
}

class ExternalSleepStageRow extends DataClass
    implements Insertable<ExternalSleepStageRow> {
  final String id;
  final String externalSleepSessionId;
  final DateTime startAt;
  final DateTime endAt;
  final String stageType;
  final String rawStageCode;
  const ExternalSleepStageRow({
    required this.id,
    required this.externalSleepSessionId,
    required this.startAt,
    required this.endAt,
    required this.stageType,
    required this.rawStageCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['external_sleep_session_id'] = Variable<String>(externalSleepSessionId);
    {
      map['start_at'] = Variable<int>(
        $ExternalSleepStagesTable.$converterstartAt.toSql(startAt),
      );
    }
    {
      map['end_at'] = Variable<int>(
        $ExternalSleepStagesTable.$converterendAt.toSql(endAt),
      );
    }
    map['stage_type'] = Variable<String>(stageType);
    map['raw_stage_code'] = Variable<String>(rawStageCode);
    return map;
  }

  ExternalSleepStagesCompanion toCompanion(bool nullToAbsent) {
    return ExternalSleepStagesCompanion(
      id: Value(id),
      externalSleepSessionId: Value(externalSleepSessionId),
      startAt: Value(startAt),
      endAt: Value(endAt),
      stageType: Value(stageType),
      rawStageCode: Value(rawStageCode),
    );
  }

  factory ExternalSleepStageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExternalSleepStageRow(
      id: serializer.fromJson<String>(json['id']),
      externalSleepSessionId: serializer.fromJson<String>(
        json['externalSleepSessionId'],
      ),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      endAt: serializer.fromJson<DateTime>(json['endAt']),
      stageType: serializer.fromJson<String>(json['stageType']),
      rawStageCode: serializer.fromJson<String>(json['rawStageCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'externalSleepSessionId': serializer.toJson<String>(
        externalSleepSessionId,
      ),
      'startAt': serializer.toJson<DateTime>(startAt),
      'endAt': serializer.toJson<DateTime>(endAt),
      'stageType': serializer.toJson<String>(stageType),
      'rawStageCode': serializer.toJson<String>(rawStageCode),
    };
  }

  ExternalSleepStageRow copyWith({
    String? id,
    String? externalSleepSessionId,
    DateTime? startAt,
    DateTime? endAt,
    String? stageType,
    String? rawStageCode,
  }) => ExternalSleepStageRow(
    id: id ?? this.id,
    externalSleepSessionId:
        externalSleepSessionId ?? this.externalSleepSessionId,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    stageType: stageType ?? this.stageType,
    rawStageCode: rawStageCode ?? this.rawStageCode,
  );
  ExternalSleepStageRow copyWithCompanion(ExternalSleepStagesCompanion data) {
    return ExternalSleepStageRow(
      id: data.id.present ? data.id.value : this.id,
      externalSleepSessionId: data.externalSleepSessionId.present
          ? data.externalSleepSessionId.value
          : this.externalSleepSessionId,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      stageType: data.stageType.present ? data.stageType.value : this.stageType,
      rawStageCode: data.rawStageCode.present
          ? data.rawStageCode.value
          : this.rawStageCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExternalSleepStageRow(')
          ..write('id: $id, ')
          ..write('externalSleepSessionId: $externalSleepSessionId, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('stageType: $stageType, ')
          ..write('rawStageCode: $rawStageCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    externalSleepSessionId,
    startAt,
    endAt,
    stageType,
    rawStageCode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExternalSleepStageRow &&
          other.id == this.id &&
          other.externalSleepSessionId == this.externalSleepSessionId &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.stageType == this.stageType &&
          other.rawStageCode == this.rawStageCode);
}

class ExternalSleepStagesCompanion
    extends UpdateCompanion<ExternalSleepStageRow> {
  final Value<String> id;
  final Value<String> externalSleepSessionId;
  final Value<DateTime> startAt;
  final Value<DateTime> endAt;
  final Value<String> stageType;
  final Value<String> rawStageCode;
  final Value<int> rowid;
  const ExternalSleepStagesCompanion({
    this.id = const Value.absent(),
    this.externalSleepSessionId = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.stageType = const Value.absent(),
    this.rawStageCode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExternalSleepStagesCompanion.insert({
    required String id,
    required String externalSleepSessionId,
    required DateTime startAt,
    required DateTime endAt,
    required String stageType,
    required String rawStageCode,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       externalSleepSessionId = Value(externalSleepSessionId),
       startAt = Value(startAt),
       endAt = Value(endAt),
       stageType = Value(stageType),
       rawStageCode = Value(rawStageCode);
  static Insertable<ExternalSleepStageRow> custom({
    Expression<String>? id,
    Expression<String>? externalSleepSessionId,
    Expression<int>? startAt,
    Expression<int>? endAt,
    Expression<String>? stageType,
    Expression<String>? rawStageCode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (externalSleepSessionId != null)
        'external_sleep_session_id': externalSleepSessionId,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (stageType != null) 'stage_type': stageType,
      if (rawStageCode != null) 'raw_stage_code': rawStageCode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExternalSleepStagesCompanion copyWith({
    Value<String>? id,
    Value<String>? externalSleepSessionId,
    Value<DateTime>? startAt,
    Value<DateTime>? endAt,
    Value<String>? stageType,
    Value<String>? rawStageCode,
    Value<int>? rowid,
  }) {
    return ExternalSleepStagesCompanion(
      id: id ?? this.id,
      externalSleepSessionId:
          externalSleepSessionId ?? this.externalSleepSessionId,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      stageType: stageType ?? this.stageType,
      rawStageCode: rawStageCode ?? this.rawStageCode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (externalSleepSessionId.present) {
      map['external_sleep_session_id'] = Variable<String>(
        externalSleepSessionId.value,
      );
    }
    if (startAt.present) {
      map['start_at'] = Variable<int>(
        $ExternalSleepStagesTable.$converterstartAt.toSql(startAt.value),
      );
    }
    if (endAt.present) {
      map['end_at'] = Variable<int>(
        $ExternalSleepStagesTable.$converterendAt.toSql(endAt.value),
      );
    }
    if (stageType.present) {
      map['stage_type'] = Variable<String>(stageType.value);
    }
    if (rawStageCode.present) {
      map['raw_stage_code'] = Variable<String>(rawStageCode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExternalSleepStagesCompanion(')
          ..write('id: $id, ')
          ..write('externalSleepSessionId: $externalSleepSessionId, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('stageType: $stageType, ')
          ..write('rawStageCode: $rawStageCode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepSessionLinksTable extends SleepSessionLinks
    with TableInfo<$SleepSessionLinksTable, SleepSessionLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepSessionLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sleepSessionIdMeta = const VerificationMeta(
    'sleepSessionId',
  );
  @override
  late final GeneratedColumn<String> sleepSessionId = GeneratedColumn<String>(
    'sleep_session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sleep_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _externalSleepRecordIdMeta =
      const VerificationMeta('externalSleepRecordId');
  @override
  late final GeneratedColumn<String> externalSleepRecordId =
      GeneratedColumn<String>(
        'external_sleep_record_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES external_sleep_records (id) ON DELETE CASCADE',
        ),
      );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ruleVersionMeta = const VerificationMeta(
    'ruleVersion',
  );
  @override
  late final GeneratedColumn<int> ruleVersion = GeneratedColumn<int>(
    'rule_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> decidedAt =
      GeneratedColumn<int>(
        'decided_at',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($SleepSessionLinksTable.$converterdecidedAtn);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($SleepSessionLinksTable.$convertercreatedAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($SleepSessionLinksTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sleepSessionId,
    externalSleepRecordId,
    state,
    ruleVersion,
    decidedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_session_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepSessionLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sleep_session_id')) {
      context.handle(
        _sleepSessionIdMeta,
        sleepSessionId.isAcceptableOrUnknown(
          data['sleep_session_id']!,
          _sleepSessionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sleepSessionIdMeta);
    }
    if (data.containsKey('external_sleep_record_id')) {
      context.handle(
        _externalSleepRecordIdMeta,
        externalSleepRecordId.isAcceptableOrUnknown(
          data['external_sleep_record_id']!,
          _externalSleepRecordIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_externalSleepRecordIdMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('rule_version')) {
      context.handle(
        _ruleVersionMeta,
        ruleVersion.isAcceptableOrUnknown(
          data['rule_version']!,
          _ruleVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ruleVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {sleepSessionId, externalSleepRecordId},
  ];
  @override
  SleepSessionLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepSessionLink(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sleepSessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sleep_session_id'],
      )!,
      externalSleepRecordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_sleep_record_id'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      ruleVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rule_version'],
      )!,
      decidedAt: $SleepSessionLinksTable.$converterdecidedAtn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}decided_at'],
        ),
      ),
      createdAt: $SleepSessionLinksTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
      updatedAt: $SleepSessionLinksTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $SleepSessionLinksTable createAlias(String alias) {
    return $SleepSessionLinksTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterdecidedAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime?, int?> $converterdecidedAtn =
      NullAwareTypeConverter.wrap($converterdecidedAt);
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const _UtcEpochMillisConverter();
}

class SleepSessionLink extends DataClass
    implements Insertable<SleepSessionLink> {
  final String id;
  final String sleepSessionId;
  final String externalSleepRecordId;
  final String state;
  final int ruleVersion;
  final DateTime? decidedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SleepSessionLink({
    required this.id,
    required this.sleepSessionId,
    required this.externalSleepRecordId,
    required this.state,
    required this.ruleVersion,
    this.decidedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sleep_session_id'] = Variable<String>(sleepSessionId);
    map['external_sleep_record_id'] = Variable<String>(externalSleepRecordId);
    map['state'] = Variable<String>(state);
    map['rule_version'] = Variable<int>(ruleVersion);
    if (!nullToAbsent || decidedAt != null) {
      map['decided_at'] = Variable<int>(
        $SleepSessionLinksTable.$converterdecidedAtn.toSql(decidedAt),
      );
    }
    {
      map['created_at'] = Variable<int>(
        $SleepSessionLinksTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    {
      map['updated_at'] = Variable<int>(
        $SleepSessionLinksTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  SleepSessionLinksCompanion toCompanion(bool nullToAbsent) {
    return SleepSessionLinksCompanion(
      id: Value(id),
      sleepSessionId: Value(sleepSessionId),
      externalSleepRecordId: Value(externalSleepRecordId),
      state: Value(state),
      ruleVersion: Value(ruleVersion),
      decidedAt: decidedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(decidedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SleepSessionLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepSessionLink(
      id: serializer.fromJson<String>(json['id']),
      sleepSessionId: serializer.fromJson<String>(json['sleepSessionId']),
      externalSleepRecordId: serializer.fromJson<String>(
        json['externalSleepRecordId'],
      ),
      state: serializer.fromJson<String>(json['state']),
      ruleVersion: serializer.fromJson<int>(json['ruleVersion']),
      decidedAt: serializer.fromJson<DateTime?>(json['decidedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sleepSessionId': serializer.toJson<String>(sleepSessionId),
      'externalSleepRecordId': serializer.toJson<String>(externalSleepRecordId),
      'state': serializer.toJson<String>(state),
      'ruleVersion': serializer.toJson<int>(ruleVersion),
      'decidedAt': serializer.toJson<DateTime?>(decidedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SleepSessionLink copyWith({
    String? id,
    String? sleepSessionId,
    String? externalSleepRecordId,
    String? state,
    int? ruleVersion,
    Value<DateTime?> decidedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SleepSessionLink(
    id: id ?? this.id,
    sleepSessionId: sleepSessionId ?? this.sleepSessionId,
    externalSleepRecordId: externalSleepRecordId ?? this.externalSleepRecordId,
    state: state ?? this.state,
    ruleVersion: ruleVersion ?? this.ruleVersion,
    decidedAt: decidedAt.present ? decidedAt.value : this.decidedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SleepSessionLink copyWithCompanion(SleepSessionLinksCompanion data) {
    return SleepSessionLink(
      id: data.id.present ? data.id.value : this.id,
      sleepSessionId: data.sleepSessionId.present
          ? data.sleepSessionId.value
          : this.sleepSessionId,
      externalSleepRecordId: data.externalSleepRecordId.present
          ? data.externalSleepRecordId.value
          : this.externalSleepRecordId,
      state: data.state.present ? data.state.value : this.state,
      ruleVersion: data.ruleVersion.present
          ? data.ruleVersion.value
          : this.ruleVersion,
      decidedAt: data.decidedAt.present ? data.decidedAt.value : this.decidedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepSessionLink(')
          ..write('id: $id, ')
          ..write('sleepSessionId: $sleepSessionId, ')
          ..write('externalSleepRecordId: $externalSleepRecordId, ')
          ..write('state: $state, ')
          ..write('ruleVersion: $ruleVersion, ')
          ..write('decidedAt: $decidedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sleepSessionId,
    externalSleepRecordId,
    state,
    ruleVersion,
    decidedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepSessionLink &&
          other.id == this.id &&
          other.sleepSessionId == this.sleepSessionId &&
          other.externalSleepRecordId == this.externalSleepRecordId &&
          other.state == this.state &&
          other.ruleVersion == this.ruleVersion &&
          other.decidedAt == this.decidedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SleepSessionLinksCompanion extends UpdateCompanion<SleepSessionLink> {
  final Value<String> id;
  final Value<String> sleepSessionId;
  final Value<String> externalSleepRecordId;
  final Value<String> state;
  final Value<int> ruleVersion;
  final Value<DateTime?> decidedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SleepSessionLinksCompanion({
    this.id = const Value.absent(),
    this.sleepSessionId = const Value.absent(),
    this.externalSleepRecordId = const Value.absent(),
    this.state = const Value.absent(),
    this.ruleVersion = const Value.absent(),
    this.decidedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepSessionLinksCompanion.insert({
    required String id,
    required String sleepSessionId,
    required String externalSleepRecordId,
    required String state,
    required int ruleVersion,
    this.decidedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sleepSessionId = Value(sleepSessionId),
       externalSleepRecordId = Value(externalSleepRecordId),
       state = Value(state),
       ruleVersion = Value(ruleVersion),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SleepSessionLink> custom({
    Expression<String>? id,
    Expression<String>? sleepSessionId,
    Expression<String>? externalSleepRecordId,
    Expression<String>? state,
    Expression<int>? ruleVersion,
    Expression<int>? decidedAt,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sleepSessionId != null) 'sleep_session_id': sleepSessionId,
      if (externalSleepRecordId != null)
        'external_sleep_record_id': externalSleepRecordId,
      if (state != null) 'state': state,
      if (ruleVersion != null) 'rule_version': ruleVersion,
      if (decidedAt != null) 'decided_at': decidedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepSessionLinksCompanion copyWith({
    Value<String>? id,
    Value<String>? sleepSessionId,
    Value<String>? externalSleepRecordId,
    Value<String>? state,
    Value<int>? ruleVersion,
    Value<DateTime?>? decidedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SleepSessionLinksCompanion(
      id: id ?? this.id,
      sleepSessionId: sleepSessionId ?? this.sleepSessionId,
      externalSleepRecordId:
          externalSleepRecordId ?? this.externalSleepRecordId,
      state: state ?? this.state,
      ruleVersion: ruleVersion ?? this.ruleVersion,
      decidedAt: decidedAt ?? this.decidedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sleepSessionId.present) {
      map['sleep_session_id'] = Variable<String>(sleepSessionId.value);
    }
    if (externalSleepRecordId.present) {
      map['external_sleep_record_id'] = Variable<String>(
        externalSleepRecordId.value,
      );
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (ruleVersion.present) {
      map['rule_version'] = Variable<int>(ruleVersion.value);
    }
    if (decidedAt.present) {
      map['decided_at'] = Variable<int>(
        $SleepSessionLinksTable.$converterdecidedAtn.toSql(decidedAt.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $SleepSessionLinksTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $SleepSessionLinksTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepSessionLinksCompanion(')
          ..write('id: $id, ')
          ..write('sleepSessionId: $sleepSessionId, ')
          ..write('externalSleepRecordId: $externalSleepRecordId, ')
          ..write('state: $state, ')
          ..write('ruleVersion: $ruleVersion, ')
          ..write('decidedAt: $decidedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WearableSyncStatesTable extends WearableSyncStates
    with TableInfo<$WearableSyncStatesTable, WearableSyncState> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WearableSyncStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _transportMeta = const VerificationMeta(
    'transport',
  );
  @override
  late final GeneratedColumn<String> transport = GeneratedColumn<String>(
    'transport',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataTypeMeta = const VerificationMeta(
    'dataType',
  );
  @override
  late final GeneratedColumn<String> dataType = GeneratedColumn<String>(
    'data_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changesTokenMeta = const VerificationMeta(
    'changesToken',
  );
  @override
  late final GeneratedColumn<String> changesToken = GeneratedColumn<String>(
    'changes_token',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int>
  changeWatermarkAt =
      GeneratedColumn<int>(
        'change_watermark_at',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $WearableSyncStatesTable.$converterchangeWatermarkAtn,
      );
  static const VerificationMeta _bootstrapStateMeta = const VerificationMeta(
    'bootstrapState',
  );
  @override
  late final GeneratedColumn<String> bootstrapState = GeneratedColumn<String>(
    'bootstrap_state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bootstrapCursorMeta = const VerificationMeta(
    'bootstrapCursor',
  );
  @override
  late final GeneratedColumn<String> bootstrapCursor = GeneratedColumn<String>(
    'bootstrap_cursor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, int> lastSuccessAt =
      GeneratedColumn<int>(
        'last_success_at',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $WearableSyncStatesTable.$converterlastSuccessAtn,
      );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> updatedAt =
      GeneratedColumn<int>(
        'updated_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($WearableSyncStatesTable.$converterupdatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    transport,
    dataType,
    changesToken,
    changeWatermarkAt,
    bootstrapState,
    bootstrapCursor,
    lastSuccessAt,
    lastError,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wearable_sync_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<WearableSyncState> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('transport')) {
      context.handle(
        _transportMeta,
        transport.isAcceptableOrUnknown(data['transport']!, _transportMeta),
      );
    } else if (isInserting) {
      context.missing(_transportMeta);
    }
    if (data.containsKey('data_type')) {
      context.handle(
        _dataTypeMeta,
        dataType.isAcceptableOrUnknown(data['data_type']!, _dataTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_dataTypeMeta);
    }
    if (data.containsKey('changes_token')) {
      context.handle(
        _changesTokenMeta,
        changesToken.isAcceptableOrUnknown(
          data['changes_token']!,
          _changesTokenMeta,
        ),
      );
    }
    if (data.containsKey('bootstrap_state')) {
      context.handle(
        _bootstrapStateMeta,
        bootstrapState.isAcceptableOrUnknown(
          data['bootstrap_state']!,
          _bootstrapStateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bootstrapStateMeta);
    }
    if (data.containsKey('bootstrap_cursor')) {
      context.handle(
        _bootstrapCursorMeta,
        bootstrapCursor.isAcceptableOrUnknown(
          data['bootstrap_cursor']!,
          _bootstrapCursorMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {transport, dataType};
  @override
  WearableSyncState map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WearableSyncState(
      transport: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transport'],
      )!,
      dataType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_type'],
      )!,
      changesToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}changes_token'],
      ),
      changeWatermarkAt: $WearableSyncStatesTable.$converterchangeWatermarkAtn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}change_watermark_at'],
            ),
          ),
      bootstrapState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bootstrap_state'],
      )!,
      bootstrapCursor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bootstrap_cursor'],
      ),
      lastSuccessAt: $WearableSyncStatesTable.$converterlastSuccessAtn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}last_success_at'],
        ),
      ),
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      updatedAt: $WearableSyncStatesTable.$converterupdatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}updated_at'],
        )!,
      ),
    );
  }

  @override
  $WearableSyncStatesTable createAlias(String alias) {
    return $WearableSyncStatesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterchangeWatermarkAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime?, int?> $converterchangeWatermarkAtn =
      NullAwareTypeConverter.wrap($converterchangeWatermarkAt);
  static TypeConverter<DateTime, int> $converterlastSuccessAt =
      const _UtcEpochMillisConverter();
  static TypeConverter<DateTime?, int?> $converterlastSuccessAtn =
      NullAwareTypeConverter.wrap($converterlastSuccessAt);
  static TypeConverter<DateTime, int> $converterupdatedAt =
      const _UtcEpochMillisConverter();
}

class WearableSyncState extends DataClass
    implements Insertable<WearableSyncState> {
  final String transport;
  final String dataType;
  final String? changesToken;
  final DateTime? changeWatermarkAt;
  final String bootstrapState;
  final String? bootstrapCursor;
  final DateTime? lastSuccessAt;
  final String? lastError;
  final DateTime updatedAt;
  const WearableSyncState({
    required this.transport,
    required this.dataType,
    this.changesToken,
    this.changeWatermarkAt,
    required this.bootstrapState,
    this.bootstrapCursor,
    this.lastSuccessAt,
    this.lastError,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['transport'] = Variable<String>(transport);
    map['data_type'] = Variable<String>(dataType);
    if (!nullToAbsent || changesToken != null) {
      map['changes_token'] = Variable<String>(changesToken);
    }
    if (!nullToAbsent || changeWatermarkAt != null) {
      map['change_watermark_at'] = Variable<int>(
        $WearableSyncStatesTable.$converterchangeWatermarkAtn.toSql(
          changeWatermarkAt,
        ),
      );
    }
    map['bootstrap_state'] = Variable<String>(bootstrapState);
    if (!nullToAbsent || bootstrapCursor != null) {
      map['bootstrap_cursor'] = Variable<String>(bootstrapCursor);
    }
    if (!nullToAbsent || lastSuccessAt != null) {
      map['last_success_at'] = Variable<int>(
        $WearableSyncStatesTable.$converterlastSuccessAtn.toSql(lastSuccessAt),
      );
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    {
      map['updated_at'] = Variable<int>(
        $WearableSyncStatesTable.$converterupdatedAt.toSql(updatedAt),
      );
    }
    return map;
  }

  WearableSyncStatesCompanion toCompanion(bool nullToAbsent) {
    return WearableSyncStatesCompanion(
      transport: Value(transport),
      dataType: Value(dataType),
      changesToken: changesToken == null && nullToAbsent
          ? const Value.absent()
          : Value(changesToken),
      changeWatermarkAt: changeWatermarkAt == null && nullToAbsent
          ? const Value.absent()
          : Value(changeWatermarkAt),
      bootstrapState: Value(bootstrapState),
      bootstrapCursor: bootstrapCursor == null && nullToAbsent
          ? const Value.absent()
          : Value(bootstrapCursor),
      lastSuccessAt: lastSuccessAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSuccessAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      updatedAt: Value(updatedAt),
    );
  }

  factory WearableSyncState.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WearableSyncState(
      transport: serializer.fromJson<String>(json['transport']),
      dataType: serializer.fromJson<String>(json['dataType']),
      changesToken: serializer.fromJson<String?>(json['changesToken']),
      changeWatermarkAt: serializer.fromJson<DateTime?>(
        json['changeWatermarkAt'],
      ),
      bootstrapState: serializer.fromJson<String>(json['bootstrapState']),
      bootstrapCursor: serializer.fromJson<String?>(json['bootstrapCursor']),
      lastSuccessAt: serializer.fromJson<DateTime?>(json['lastSuccessAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'transport': serializer.toJson<String>(transport),
      'dataType': serializer.toJson<String>(dataType),
      'changesToken': serializer.toJson<String?>(changesToken),
      'changeWatermarkAt': serializer.toJson<DateTime?>(changeWatermarkAt),
      'bootstrapState': serializer.toJson<String>(bootstrapState),
      'bootstrapCursor': serializer.toJson<String?>(bootstrapCursor),
      'lastSuccessAt': serializer.toJson<DateTime?>(lastSuccessAt),
      'lastError': serializer.toJson<String?>(lastError),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WearableSyncState copyWith({
    String? transport,
    String? dataType,
    Value<String?> changesToken = const Value.absent(),
    Value<DateTime?> changeWatermarkAt = const Value.absent(),
    String? bootstrapState,
    Value<String?> bootstrapCursor = const Value.absent(),
    Value<DateTime?> lastSuccessAt = const Value.absent(),
    Value<String?> lastError = const Value.absent(),
    DateTime? updatedAt,
  }) => WearableSyncState(
    transport: transport ?? this.transport,
    dataType: dataType ?? this.dataType,
    changesToken: changesToken.present ? changesToken.value : this.changesToken,
    changeWatermarkAt: changeWatermarkAt.present
        ? changeWatermarkAt.value
        : this.changeWatermarkAt,
    bootstrapState: bootstrapState ?? this.bootstrapState,
    bootstrapCursor: bootstrapCursor.present
        ? bootstrapCursor.value
        : this.bootstrapCursor,
    lastSuccessAt: lastSuccessAt.present
        ? lastSuccessAt.value
        : this.lastSuccessAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WearableSyncState copyWithCompanion(WearableSyncStatesCompanion data) {
    return WearableSyncState(
      transport: data.transport.present ? data.transport.value : this.transport,
      dataType: data.dataType.present ? data.dataType.value : this.dataType,
      changesToken: data.changesToken.present
          ? data.changesToken.value
          : this.changesToken,
      changeWatermarkAt: data.changeWatermarkAt.present
          ? data.changeWatermarkAt.value
          : this.changeWatermarkAt,
      bootstrapState: data.bootstrapState.present
          ? data.bootstrapState.value
          : this.bootstrapState,
      bootstrapCursor: data.bootstrapCursor.present
          ? data.bootstrapCursor.value
          : this.bootstrapCursor,
      lastSuccessAt: data.lastSuccessAt.present
          ? data.lastSuccessAt.value
          : this.lastSuccessAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WearableSyncState(')
          ..write('transport: $transport, ')
          ..write('dataType: $dataType, ')
          ..write('changesToken: $changesToken, ')
          ..write('changeWatermarkAt: $changeWatermarkAt, ')
          ..write('bootstrapState: $bootstrapState, ')
          ..write('bootstrapCursor: $bootstrapCursor, ')
          ..write('lastSuccessAt: $lastSuccessAt, ')
          ..write('lastError: $lastError, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    transport,
    dataType,
    changesToken,
    changeWatermarkAt,
    bootstrapState,
    bootstrapCursor,
    lastSuccessAt,
    lastError,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WearableSyncState &&
          other.transport == this.transport &&
          other.dataType == this.dataType &&
          other.changesToken == this.changesToken &&
          other.changeWatermarkAt == this.changeWatermarkAt &&
          other.bootstrapState == this.bootstrapState &&
          other.bootstrapCursor == this.bootstrapCursor &&
          other.lastSuccessAt == this.lastSuccessAt &&
          other.lastError == this.lastError &&
          other.updatedAt == this.updatedAt);
}

class WearableSyncStatesCompanion extends UpdateCompanion<WearableSyncState> {
  final Value<String> transport;
  final Value<String> dataType;
  final Value<String?> changesToken;
  final Value<DateTime?> changeWatermarkAt;
  final Value<String> bootstrapState;
  final Value<String?> bootstrapCursor;
  final Value<DateTime?> lastSuccessAt;
  final Value<String?> lastError;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const WearableSyncStatesCompanion({
    this.transport = const Value.absent(),
    this.dataType = const Value.absent(),
    this.changesToken = const Value.absent(),
    this.changeWatermarkAt = const Value.absent(),
    this.bootstrapState = const Value.absent(),
    this.bootstrapCursor = const Value.absent(),
    this.lastSuccessAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WearableSyncStatesCompanion.insert({
    required String transport,
    required String dataType,
    this.changesToken = const Value.absent(),
    this.changeWatermarkAt = const Value.absent(),
    required String bootstrapState,
    this.bootstrapCursor = const Value.absent(),
    this.lastSuccessAt = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : transport = Value(transport),
       dataType = Value(dataType),
       bootstrapState = Value(bootstrapState),
       updatedAt = Value(updatedAt);
  static Insertable<WearableSyncState> custom({
    Expression<String>? transport,
    Expression<String>? dataType,
    Expression<String>? changesToken,
    Expression<int>? changeWatermarkAt,
    Expression<String>? bootstrapState,
    Expression<String>? bootstrapCursor,
    Expression<int>? lastSuccessAt,
    Expression<String>? lastError,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (transport != null) 'transport': transport,
      if (dataType != null) 'data_type': dataType,
      if (changesToken != null) 'changes_token': changesToken,
      if (changeWatermarkAt != null) 'change_watermark_at': changeWatermarkAt,
      if (bootstrapState != null) 'bootstrap_state': bootstrapState,
      if (bootstrapCursor != null) 'bootstrap_cursor': bootstrapCursor,
      if (lastSuccessAt != null) 'last_success_at': lastSuccessAt,
      if (lastError != null) 'last_error': lastError,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WearableSyncStatesCompanion copyWith({
    Value<String>? transport,
    Value<String>? dataType,
    Value<String?>? changesToken,
    Value<DateTime?>? changeWatermarkAt,
    Value<String>? bootstrapState,
    Value<String?>? bootstrapCursor,
    Value<DateTime?>? lastSuccessAt,
    Value<String?>? lastError,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return WearableSyncStatesCompanion(
      transport: transport ?? this.transport,
      dataType: dataType ?? this.dataType,
      changesToken: changesToken ?? this.changesToken,
      changeWatermarkAt: changeWatermarkAt ?? this.changeWatermarkAt,
      bootstrapState: bootstrapState ?? this.bootstrapState,
      bootstrapCursor: bootstrapCursor ?? this.bootstrapCursor,
      lastSuccessAt: lastSuccessAt ?? this.lastSuccessAt,
      lastError: lastError ?? this.lastError,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (transport.present) {
      map['transport'] = Variable<String>(transport.value);
    }
    if (dataType.present) {
      map['data_type'] = Variable<String>(dataType.value);
    }
    if (changesToken.present) {
      map['changes_token'] = Variable<String>(changesToken.value);
    }
    if (changeWatermarkAt.present) {
      map['change_watermark_at'] = Variable<int>(
        $WearableSyncStatesTable.$converterchangeWatermarkAtn.toSql(
          changeWatermarkAt.value,
        ),
      );
    }
    if (bootstrapState.present) {
      map['bootstrap_state'] = Variable<String>(bootstrapState.value);
    }
    if (bootstrapCursor.present) {
      map['bootstrap_cursor'] = Variable<String>(bootstrapCursor.value);
    }
    if (lastSuccessAt.present) {
      map['last_success_at'] = Variable<int>(
        $WearableSyncStatesTable.$converterlastSuccessAtn.toSql(
          lastSuccessAt.value,
        ),
      );
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(
        $WearableSyncStatesTable.$converterupdatedAt.toSql(updatedAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WearableSyncStatesCompanion(')
          ..write('transport: $transport, ')
          ..write('dataType: $dataType, ')
          ..write('changesToken: $changesToken, ')
          ..write('changeWatermarkAt: $changeWatermarkAt, ')
          ..write('bootstrapState: $bootstrapState, ')
          ..write('bootstrapCursor: $bootstrapCursor, ')
          ..write('lastSuccessAt: $lastSuccessAt, ')
          ..write('lastError: $lastError, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$SleepAppDatabase extends GeneratedDatabase {
  _$SleepAppDatabase(QueryExecutor e) : super(e);
  $SleepAppDatabaseManager get managers => $SleepAppDatabaseManager(this);
  late final $SleepSessionsTable sleepSessions = $SleepSessionsTable(this);
  late final $SleepCheckInsTable sleepCheckIns = $SleepCheckInsTable(this);
  late final $GithubSyncJobsTable githubSyncJobs = $GithubSyncJobsTable(this);
  late final $SleepEntryDraftsTable sleepEntryDrafts = $SleepEntryDraftsTable(
    this,
  );
  late final $SleepNotificationActionReceiptsTable
  sleepNotificationActionReceipts = $SleepNotificationActionReceiptsTable(this);
  late final $ExternalSleepRecordsTable externalSleepRecords =
      $ExternalSleepRecordsTable(this);
  late final $ExternalSleepSessionsTable externalSleepSessions =
      $ExternalSleepSessionsTable(this);
  late final $ExternalSleepStagesTable externalSleepStages =
      $ExternalSleepStagesTable(this);
  late final $SleepSessionLinksTable sleepSessionLinks =
      $SleepSessionLinksTable(this);
  late final $WearableSyncStatesTable wearableSyncStates =
      $WearableSyncStatesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sleepSessions,
    sleepCheckIns,
    githubSyncJobs,
    sleepEntryDrafts,
    sleepNotificationActionReceipts,
    externalSleepRecords,
    externalSleepSessions,
    externalSleepStages,
    sleepSessionLinks,
    wearableSyncStates,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sleep_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sleep_check_ins', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'external_sleep_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('external_sleep_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'external_sleep_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('external_sleep_stages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sleep_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sleep_session_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'external_sleep_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sleep_session_links', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$SleepSessionsTableCreateCompanionBuilder =
    SleepSessionsCompanion Function({
      required String id,
      required String sleepDate,
      Value<DateTime?> bedEnteredAt,
      Value<DateTime?> lightsOutAt,
      Value<DateTime?> estimatedSleepAt,
      Value<DateTime?> attemptSleepAt,
      Value<int?> sleepLatencyMinutes,
      Value<DateTime?> firstMorningWakeAt,
      Value<String?> firstMorningWakeReason,
      Value<DateTime?> finalWakeAt,
      Value<DateTime?> outOfBedAt,
      Value<DateTime?> plannedWakeAt,
      Value<String?> plannedWakeDate,
      Value<DateTime?> melatoninTakenAt,
      Value<double?> melatoninMg,
      Value<int?> awakeningCount,
      Value<int?> awakeMinutesTotal,
      Value<String> awakeningsJson,
      Value<int?> napMinutes,
      Value<DateTime?> napEndAt,
      Value<int?> subjectiveSleepQuality,
      Value<int?> morningRefreshment,
      Value<int?> morningSleepiness,
      Value<String> disturbanceTags,
      Value<String?> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SleepSessionsTableUpdateCompanionBuilder =
    SleepSessionsCompanion Function({
      Value<String> id,
      Value<String> sleepDate,
      Value<DateTime?> bedEnteredAt,
      Value<DateTime?> lightsOutAt,
      Value<DateTime?> estimatedSleepAt,
      Value<DateTime?> attemptSleepAt,
      Value<int?> sleepLatencyMinutes,
      Value<DateTime?> firstMorningWakeAt,
      Value<String?> firstMorningWakeReason,
      Value<DateTime?> finalWakeAt,
      Value<DateTime?> outOfBedAt,
      Value<DateTime?> plannedWakeAt,
      Value<String?> plannedWakeDate,
      Value<DateTime?> melatoninTakenAt,
      Value<double?> melatoninMg,
      Value<int?> awakeningCount,
      Value<int?> awakeMinutesTotal,
      Value<String> awakeningsJson,
      Value<int?> napMinutes,
      Value<DateTime?> napEndAt,
      Value<int?> subjectiveSleepQuality,
      Value<int?> morningRefreshment,
      Value<int?> morningSleepiness,
      Value<String> disturbanceTags,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$SleepSessionsTableReferences
    extends
        BaseReferences<_$SleepAppDatabase, $SleepSessionsTable, SleepSession> {
  $$SleepSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SleepCheckInsTable, List<SleepCheckIn>>
  _sleepCheckInsRefsTable(_$SleepAppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.sleepCheckIns,
        aliasName: 'sleep_sessions__id__sleep_check_ins__sleep_session_id',
      );

  $$SleepCheckInsTableProcessedTableManager get sleepCheckInsRefs {
    final manager = $$SleepCheckInsTableTableManager(
      $_db,
      $_db.sleepCheckIns,
    ).filter((f) => f.sleepSessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sleepCheckInsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SleepSessionLinksTable, List<SleepSessionLink>>
  _sleepSessionLinksRefsTable(_$SleepAppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.sleepSessionLinks,
        aliasName: 'sleep_sessions__id__sleep_session_links__sleep_session_id',
      );

  $$SleepSessionLinksTableProcessedTableManager get sleepSessionLinksRefs {
    final manager = $$SleepSessionLinksTableTableManager(
      $_db,
      $_db.sleepSessionLinks,
    ).filter((f) => f.sleepSessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _sleepSessionLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SleepSessionsTableFilterComposer
    extends Composer<_$SleepAppDatabase, $SleepSessionsTable> {
  $$SleepSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sleepDate => $composableBuilder(
    column: $table.sleepDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get bedEnteredAt => $composableBuilder(
    column: $table.bedEnteredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lightsOutAt => $composableBuilder(
    column: $table.lightsOutAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get estimatedSleepAt => $composableBuilder(
    column: $table.estimatedSleepAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get attemptSleepAt => $composableBuilder(
    column: $table.attemptSleepAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepLatencyMinutes => $composableBuilder(
    column: $table.sleepLatencyMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firstMorningWakeAt => $composableBuilder(
    column: $table.firstMorningWakeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstMorningWakeReason => $composableBuilder(
    column: $table.firstMorningWakeReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finalWakeAt => $composableBuilder(
    column: $table.finalWakeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get outOfBedAt => $composableBuilder(
    column: $table.outOfBedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get plannedWakeAt => $composableBuilder(
    column: $table.plannedWakeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plannedWakeDate => $composableBuilder(
    column: $table.plannedWakeDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get melatoninTakenAt => $composableBuilder(
    column: $table.melatoninTakenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get melatoninMg => $composableBuilder(
    column: $table.melatoninMg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get awakeningCount => $composableBuilder(
    column: $table.awakeningCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get awakeMinutesTotal => $composableBuilder(
    column: $table.awakeMinutesTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get awakeningsJson => $composableBuilder(
    column: $table.awakeningsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get napMinutes => $composableBuilder(
    column: $table.napMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get napEndAt => $composableBuilder(
    column: $table.napEndAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subjectiveSleepQuality => $composableBuilder(
    column: $table.subjectiveSleepQuality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get morningRefreshment => $composableBuilder(
    column: $table.morningRefreshment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get morningSleepiness => $composableBuilder(
    column: $table.morningSleepiness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get disturbanceTags => $composableBuilder(
    column: $table.disturbanceTags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sleepCheckInsRefs(
    Expression<bool> Function($$SleepCheckInsTableFilterComposer f) f,
  ) {
    final $$SleepCheckInsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sleepCheckIns,
      getReferencedColumn: (t) => t.sleepSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepCheckInsTableFilterComposer(
            $db: $db,
            $table: $db.sleepCheckIns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sleepSessionLinksRefs(
    Expression<bool> Function($$SleepSessionLinksTableFilterComposer f) f,
  ) {
    final $$SleepSessionLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sleepSessionLinks,
      getReferencedColumn: (t) => t.sleepSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepSessionLinksTableFilterComposer(
            $db: $db,
            $table: $db.sleepSessionLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SleepSessionsTableOrderingComposer
    extends Composer<_$SleepAppDatabase, $SleepSessionsTable> {
  $$SleepSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sleepDate => $composableBuilder(
    column: $table.sleepDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get bedEnteredAt => $composableBuilder(
    column: $table.bedEnteredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lightsOutAt => $composableBuilder(
    column: $table.lightsOutAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get estimatedSleepAt => $composableBuilder(
    column: $table.estimatedSleepAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get attemptSleepAt => $composableBuilder(
    column: $table.attemptSleepAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepLatencyMinutes => $composableBuilder(
    column: $table.sleepLatencyMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firstMorningWakeAt => $composableBuilder(
    column: $table.firstMorningWakeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstMorningWakeReason => $composableBuilder(
    column: $table.firstMorningWakeReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finalWakeAt => $composableBuilder(
    column: $table.finalWakeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get outOfBedAt => $composableBuilder(
    column: $table.outOfBedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get plannedWakeAt => $composableBuilder(
    column: $table.plannedWakeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plannedWakeDate => $composableBuilder(
    column: $table.plannedWakeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get melatoninTakenAt => $composableBuilder(
    column: $table.melatoninTakenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get melatoninMg => $composableBuilder(
    column: $table.melatoninMg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get awakeningCount => $composableBuilder(
    column: $table.awakeningCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get awakeMinutesTotal => $composableBuilder(
    column: $table.awakeMinutesTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get awakeningsJson => $composableBuilder(
    column: $table.awakeningsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get napMinutes => $composableBuilder(
    column: $table.napMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get napEndAt => $composableBuilder(
    column: $table.napEndAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subjectiveSleepQuality => $composableBuilder(
    column: $table.subjectiveSleepQuality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get morningRefreshment => $composableBuilder(
    column: $table.morningRefreshment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get morningSleepiness => $composableBuilder(
    column: $table.morningSleepiness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get disturbanceTags => $composableBuilder(
    column: $table.disturbanceTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepSessionsTableAnnotationComposer
    extends Composer<_$SleepAppDatabase, $SleepSessionsTable> {
  $$SleepSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sleepDate =>
      $composableBuilder(column: $table.sleepDate, builder: (column) => column);

  GeneratedColumn<DateTime> get bedEnteredAt => $composableBuilder(
    column: $table.bedEnteredAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lightsOutAt => $composableBuilder(
    column: $table.lightsOutAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get estimatedSleepAt => $composableBuilder(
    column: $table.estimatedSleepAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get attemptSleepAt => $composableBuilder(
    column: $table.attemptSleepAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepLatencyMinutes => $composableBuilder(
    column: $table.sleepLatencyMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get firstMorningWakeAt => $composableBuilder(
    column: $table.firstMorningWakeAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get firstMorningWakeReason => $composableBuilder(
    column: $table.firstMorningWakeReason,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get finalWakeAt => $composableBuilder(
    column: $table.finalWakeAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get outOfBedAt => $composableBuilder(
    column: $table.outOfBedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get plannedWakeAt => $composableBuilder(
    column: $table.plannedWakeAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get plannedWakeDate => $composableBuilder(
    column: $table.plannedWakeDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get melatoninTakenAt => $composableBuilder(
    column: $table.melatoninTakenAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get melatoninMg => $composableBuilder(
    column: $table.melatoninMg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get awakeningCount => $composableBuilder(
    column: $table.awakeningCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get awakeMinutesTotal => $composableBuilder(
    column: $table.awakeMinutesTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get awakeningsJson => $composableBuilder(
    column: $table.awakeningsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get napMinutes => $composableBuilder(
    column: $table.napMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get napEndAt =>
      $composableBuilder(column: $table.napEndAt, builder: (column) => column);

  GeneratedColumn<int> get subjectiveSleepQuality => $composableBuilder(
    column: $table.subjectiveSleepQuality,
    builder: (column) => column,
  );

  GeneratedColumn<int> get morningRefreshment => $composableBuilder(
    column: $table.morningRefreshment,
    builder: (column) => column,
  );

  GeneratedColumn<int> get morningSleepiness => $composableBuilder(
    column: $table.morningSleepiness,
    builder: (column) => column,
  );

  GeneratedColumn<String> get disturbanceTags => $composableBuilder(
    column: $table.disturbanceTags,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> sleepCheckInsRefs<T extends Object>(
    Expression<T> Function($$SleepCheckInsTableAnnotationComposer a) f,
  ) {
    final $$SleepCheckInsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sleepCheckIns,
      getReferencedColumn: (t) => t.sleepSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepCheckInsTableAnnotationComposer(
            $db: $db,
            $table: $db.sleepCheckIns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sleepSessionLinksRefs<T extends Object>(
    Expression<T> Function($$SleepSessionLinksTableAnnotationComposer a) f,
  ) {
    final $$SleepSessionLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.sleepSessionLinks,
          getReferencedColumn: (t) => t.sleepSessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SleepSessionLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.sleepSessionLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SleepSessionsTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $SleepSessionsTable,
          SleepSession,
          $$SleepSessionsTableFilterComposer,
          $$SleepSessionsTableOrderingComposer,
          $$SleepSessionsTableAnnotationComposer,
          $$SleepSessionsTableCreateCompanionBuilder,
          $$SleepSessionsTableUpdateCompanionBuilder,
          (SleepSession, $$SleepSessionsTableReferences),
          SleepSession,
          PrefetchHooks Function({
            bool sleepCheckInsRefs,
            bool sleepSessionLinksRefs,
          })
        > {
  $$SleepSessionsTableTableManager(
    _$SleepAppDatabase db,
    $SleepSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sleepDate = const Value.absent(),
                Value<DateTime?> bedEnteredAt = const Value.absent(),
                Value<DateTime?> lightsOutAt = const Value.absent(),
                Value<DateTime?> estimatedSleepAt = const Value.absent(),
                Value<DateTime?> attemptSleepAt = const Value.absent(),
                Value<int?> sleepLatencyMinutes = const Value.absent(),
                Value<DateTime?> firstMorningWakeAt = const Value.absent(),
                Value<String?> firstMorningWakeReason = const Value.absent(),
                Value<DateTime?> finalWakeAt = const Value.absent(),
                Value<DateTime?> outOfBedAt = const Value.absent(),
                Value<DateTime?> plannedWakeAt = const Value.absent(),
                Value<String?> plannedWakeDate = const Value.absent(),
                Value<DateTime?> melatoninTakenAt = const Value.absent(),
                Value<double?> melatoninMg = const Value.absent(),
                Value<int?> awakeningCount = const Value.absent(),
                Value<int?> awakeMinutesTotal = const Value.absent(),
                Value<String> awakeningsJson = const Value.absent(),
                Value<int?> napMinutes = const Value.absent(),
                Value<DateTime?> napEndAt = const Value.absent(),
                Value<int?> subjectiveSleepQuality = const Value.absent(),
                Value<int?> morningRefreshment = const Value.absent(),
                Value<int?> morningSleepiness = const Value.absent(),
                Value<String> disturbanceTags = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SleepSessionsCompanion(
                id: id,
                sleepDate: sleepDate,
                bedEnteredAt: bedEnteredAt,
                lightsOutAt: lightsOutAt,
                estimatedSleepAt: estimatedSleepAt,
                attemptSleepAt: attemptSleepAt,
                sleepLatencyMinutes: sleepLatencyMinutes,
                firstMorningWakeAt: firstMorningWakeAt,
                firstMorningWakeReason: firstMorningWakeReason,
                finalWakeAt: finalWakeAt,
                outOfBedAt: outOfBedAt,
                plannedWakeAt: plannedWakeAt,
                plannedWakeDate: plannedWakeDate,
                melatoninTakenAt: melatoninTakenAt,
                melatoninMg: melatoninMg,
                awakeningCount: awakeningCount,
                awakeMinutesTotal: awakeMinutesTotal,
                awakeningsJson: awakeningsJson,
                napMinutes: napMinutes,
                napEndAt: napEndAt,
                subjectiveSleepQuality: subjectiveSleepQuality,
                morningRefreshment: morningRefreshment,
                morningSleepiness: morningSleepiness,
                disturbanceTags: disturbanceTags,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sleepDate,
                Value<DateTime?> bedEnteredAt = const Value.absent(),
                Value<DateTime?> lightsOutAt = const Value.absent(),
                Value<DateTime?> estimatedSleepAt = const Value.absent(),
                Value<DateTime?> attemptSleepAt = const Value.absent(),
                Value<int?> sleepLatencyMinutes = const Value.absent(),
                Value<DateTime?> firstMorningWakeAt = const Value.absent(),
                Value<String?> firstMorningWakeReason = const Value.absent(),
                Value<DateTime?> finalWakeAt = const Value.absent(),
                Value<DateTime?> outOfBedAt = const Value.absent(),
                Value<DateTime?> plannedWakeAt = const Value.absent(),
                Value<String?> plannedWakeDate = const Value.absent(),
                Value<DateTime?> melatoninTakenAt = const Value.absent(),
                Value<double?> melatoninMg = const Value.absent(),
                Value<int?> awakeningCount = const Value.absent(),
                Value<int?> awakeMinutesTotal = const Value.absent(),
                Value<String> awakeningsJson = const Value.absent(),
                Value<int?> napMinutes = const Value.absent(),
                Value<DateTime?> napEndAt = const Value.absent(),
                Value<int?> subjectiveSleepQuality = const Value.absent(),
                Value<int?> morningRefreshment = const Value.absent(),
                Value<int?> morningSleepiness = const Value.absent(),
                Value<String> disturbanceTags = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SleepSessionsCompanion.insert(
                id: id,
                sleepDate: sleepDate,
                bedEnteredAt: bedEnteredAt,
                lightsOutAt: lightsOutAt,
                estimatedSleepAt: estimatedSleepAt,
                attemptSleepAt: attemptSleepAt,
                sleepLatencyMinutes: sleepLatencyMinutes,
                firstMorningWakeAt: firstMorningWakeAt,
                firstMorningWakeReason: firstMorningWakeReason,
                finalWakeAt: finalWakeAt,
                outOfBedAt: outOfBedAt,
                plannedWakeAt: plannedWakeAt,
                plannedWakeDate: plannedWakeDate,
                melatoninTakenAt: melatoninTakenAt,
                melatoninMg: melatoninMg,
                awakeningCount: awakeningCount,
                awakeMinutesTotal: awakeMinutesTotal,
                awakeningsJson: awakeningsJson,
                napMinutes: napMinutes,
                napEndAt: napEndAt,
                subjectiveSleepQuality: subjectiveSleepQuality,
                morningRefreshment: morningRefreshment,
                morningSleepiness: morningSleepiness,
                disturbanceTags: disturbanceTags,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SleepSessionsTable, SleepSession>(table),
                  $$SleepSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sleepCheckInsRefs = false, sleepSessionLinksRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sleepCheckInsRefs) db.sleepCheckIns,
                    if (sleepSessionLinksRefs) db.sleepSessionLinks,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sleepCheckInsRefs)
                        await $_getPrefetchedData<
                          SleepSession,
                          $SleepSessionsTable,
                          SleepCheckIn
                        >(
                          currentTable: table,
                          referencedTable: $$SleepSessionsTableReferences
                              ._sleepCheckInsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SleepSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).sleepCheckInsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sleepSessionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (sleepSessionLinksRefs)
                        await $_getPrefetchedData<
                          SleepSession,
                          $SleepSessionsTable,
                          SleepSessionLink
                        >(
                          currentTable: table,
                          referencedTable: $$SleepSessionsTableReferences
                              ._sleepSessionLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SleepSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).sleepSessionLinksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sleepSessionId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SleepSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $SleepSessionsTable,
      SleepSession,
      $$SleepSessionsTableFilterComposer,
      $$SleepSessionsTableOrderingComposer,
      $$SleepSessionsTableAnnotationComposer,
      $$SleepSessionsTableCreateCompanionBuilder,
      $$SleepSessionsTableUpdateCompanionBuilder,
      (SleepSession, $$SleepSessionsTableReferences),
      SleepSession,
      PrefetchHooks Function({
        bool sleepCheckInsRefs,
        bool sleepSessionLinksRefs,
      })
    >;
typedef $$SleepCheckInsTableCreateCompanionBuilder =
    SleepCheckInsCompanion Function({
      required String id,
      required String sleepSessionId,
      required String type,
      required DateTime recordedAt,
      Value<int?> sleepiness,
      Value<int?> fatigue,
      Value<int?> mentalClarity,
      Value<int?> physicalFatigue,
      Value<int?> muscleSoreness,
      Value<int?> refreshment,
      Value<String?> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int?> kss,
      Value<int> rowid,
    });
typedef $$SleepCheckInsTableUpdateCompanionBuilder =
    SleepCheckInsCompanion Function({
      Value<String> id,
      Value<String> sleepSessionId,
      Value<String> type,
      Value<DateTime> recordedAt,
      Value<int?> sleepiness,
      Value<int?> fatigue,
      Value<int?> mentalClarity,
      Value<int?> physicalFatigue,
      Value<int?> muscleSoreness,
      Value<int?> refreshment,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int?> kss,
      Value<int> rowid,
    });

final class $$SleepCheckInsTableReferences
    extends
        BaseReferences<_$SleepAppDatabase, $SleepCheckInsTable, SleepCheckIn> {
  $$SleepCheckInsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SleepSessionsTable _sleepSessionIdTable(_$SleepAppDatabase db) => db
      .sleepSessions
      .createAlias('sleep_check_ins__sleep_session_id__sleep_sessions__id');

  $$SleepSessionsTableProcessedTableManager get sleepSessionId {
    final $_column = $_itemColumn<String>('sleep_session_id')!;

    final manager = $$SleepSessionsTableTableManager(
      $_db,
      $_db.sleepSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sleepSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SleepCheckInsTableFilterComposer
    extends Composer<_$SleepAppDatabase, $SleepCheckInsTable> {
  $$SleepCheckInsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepiness => $composableBuilder(
    column: $table.sleepiness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatigue => $composableBuilder(
    column: $table.fatigue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mentalClarity => $composableBuilder(
    column: $table.mentalClarity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get physicalFatigue => $composableBuilder(
    column: $table.physicalFatigue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get muscleSoreness => $composableBuilder(
    column: $table.muscleSoreness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get refreshment => $composableBuilder(
    column: $table.refreshment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kss => $composableBuilder(
    column: $table.kss,
    builder: (column) => ColumnFilters(column),
  );

  $$SleepSessionsTableFilterComposer get sleepSessionId {
    final $$SleepSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sleepSessionId,
      referencedTable: $db.sleepSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepSessionsTableFilterComposer(
            $db: $db,
            $table: $db.sleepSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepCheckInsTableOrderingComposer
    extends Composer<_$SleepAppDatabase, $SleepCheckInsTable> {
  $$SleepCheckInsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepiness => $composableBuilder(
    column: $table.sleepiness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatigue => $composableBuilder(
    column: $table.fatigue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mentalClarity => $composableBuilder(
    column: $table.mentalClarity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get physicalFatigue => $composableBuilder(
    column: $table.physicalFatigue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get muscleSoreness => $composableBuilder(
    column: $table.muscleSoreness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get refreshment => $composableBuilder(
    column: $table.refreshment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kss => $composableBuilder(
    column: $table.kss,
    builder: (column) => ColumnOrderings(column),
  );

  $$SleepSessionsTableOrderingComposer get sleepSessionId {
    final $$SleepSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sleepSessionId,
      referencedTable: $db.sleepSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sleepSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepCheckInsTableAnnotationComposer
    extends Composer<_$SleepAppDatabase, $SleepCheckInsTable> {
  $$SleepCheckInsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepiness => $composableBuilder(
    column: $table.sleepiness,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fatigue =>
      $composableBuilder(column: $table.fatigue, builder: (column) => column);

  GeneratedColumn<int> get mentalClarity => $composableBuilder(
    column: $table.mentalClarity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get physicalFatigue => $composableBuilder(
    column: $table.physicalFatigue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get muscleSoreness => $composableBuilder(
    column: $table.muscleSoreness,
    builder: (column) => column,
  );

  GeneratedColumn<int> get refreshment => $composableBuilder(
    column: $table.refreshment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get kss =>
      $composableBuilder(column: $table.kss, builder: (column) => column);

  $$SleepSessionsTableAnnotationComposer get sleepSessionId {
    final $$SleepSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sleepSessionId,
      referencedTable: $db.sleepSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sleepSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepCheckInsTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $SleepCheckInsTable,
          SleepCheckIn,
          $$SleepCheckInsTableFilterComposer,
          $$SleepCheckInsTableOrderingComposer,
          $$SleepCheckInsTableAnnotationComposer,
          $$SleepCheckInsTableCreateCompanionBuilder,
          $$SleepCheckInsTableUpdateCompanionBuilder,
          (SleepCheckIn, $$SleepCheckInsTableReferences),
          SleepCheckIn,
          PrefetchHooks Function({bool sleepSessionId})
        > {
  $$SleepCheckInsTableTableManager(
    _$SleepAppDatabase db,
    $SleepCheckInsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepCheckInsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepCheckInsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepCheckInsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sleepSessionId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int?> sleepiness = const Value.absent(),
                Value<int?> fatigue = const Value.absent(),
                Value<int?> mentalClarity = const Value.absent(),
                Value<int?> physicalFatigue = const Value.absent(),
                Value<int?> muscleSoreness = const Value.absent(),
                Value<int?> refreshment = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int?> kss = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SleepCheckInsCompanion(
                id: id,
                sleepSessionId: sleepSessionId,
                type: type,
                recordedAt: recordedAt,
                sleepiness: sleepiness,
                fatigue: fatigue,
                mentalClarity: mentalClarity,
                physicalFatigue: physicalFatigue,
                muscleSoreness: muscleSoreness,
                refreshment: refreshment,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                kss: kss,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sleepSessionId,
                required String type,
                required DateTime recordedAt,
                Value<int?> sleepiness = const Value.absent(),
                Value<int?> fatigue = const Value.absent(),
                Value<int?> mentalClarity = const Value.absent(),
                Value<int?> physicalFatigue = const Value.absent(),
                Value<int?> muscleSoreness = const Value.absent(),
                Value<int?> refreshment = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int?> kss = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SleepCheckInsCompanion.insert(
                id: id,
                sleepSessionId: sleepSessionId,
                type: type,
                recordedAt: recordedAt,
                sleepiness: sleepiness,
                fatigue: fatigue,
                mentalClarity: mentalClarity,
                physicalFatigue: physicalFatigue,
                muscleSoreness: muscleSoreness,
                refreshment: refreshment,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                kss: kss,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SleepCheckInsTable, SleepCheckIn>(table),
                  $$SleepCheckInsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sleepSessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sleepSessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sleepSessionId,
                        referencedTable: $$SleepCheckInsTableReferences
                            ._sleepSessionIdTable(db),
                        referencedColumn: $$SleepCheckInsTableReferences
                            ._sleepSessionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SleepCheckInsTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $SleepCheckInsTable,
      SleepCheckIn,
      $$SleepCheckInsTableFilterComposer,
      $$SleepCheckInsTableOrderingComposer,
      $$SleepCheckInsTableAnnotationComposer,
      $$SleepCheckInsTableCreateCompanionBuilder,
      $$SleepCheckInsTableUpdateCompanionBuilder,
      (SleepCheckIn, $$SleepCheckInsTableReferences),
      SleepCheckIn,
      PrefetchHooks Function({bool sleepSessionId})
    >;
typedef $$GithubSyncJobsTableCreateCompanionBuilder =
    GithubSyncJobsCompanion Function({
      Value<int> id,
      required String entityId,
      required String entityType,
      required String operation,
      Value<String> status,
      Value<int> attemptCount,
      Value<String?> lastError,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$GithubSyncJobsTableUpdateCompanionBuilder =
    GithubSyncJobsCompanion Function({
      Value<int> id,
      Value<String> entityId,
      Value<String> entityType,
      Value<String> operation,
      Value<String> status,
      Value<int> attemptCount,
      Value<String?> lastError,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$GithubSyncJobsTableFilterComposer
    extends Composer<_$SleepAppDatabase, $GithubSyncJobsTable> {
  $$GithubSyncJobsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GithubSyncJobsTableOrderingComposer
    extends Composer<_$SleepAppDatabase, $GithubSyncJobsTable> {
  $$GithubSyncJobsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GithubSyncJobsTableAnnotationComposer
    extends Composer<_$SleepAppDatabase, $GithubSyncJobsTable> {
  $$GithubSyncJobsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$GithubSyncJobsTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $GithubSyncJobsTable,
          GithubSyncJob,
          $$GithubSyncJobsTableFilterComposer,
          $$GithubSyncJobsTableOrderingComposer,
          $$GithubSyncJobsTableAnnotationComposer,
          $$GithubSyncJobsTableCreateCompanionBuilder,
          $$GithubSyncJobsTableUpdateCompanionBuilder,
          (
            GithubSyncJob,
            BaseReferences<
              _$SleepAppDatabase,
              $GithubSyncJobsTable,
              GithubSyncJob
            >,
          ),
          GithubSyncJob,
          PrefetchHooks Function()
        > {
  $$GithubSyncJobsTableTableManager(
    _$SleepAppDatabase db,
    $GithubSyncJobsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GithubSyncJobsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GithubSyncJobsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GithubSyncJobsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> attemptCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => GithubSyncJobsCompanion(
                id: id,
                entityId: entityId,
                entityType: entityType,
                operation: operation,
                status: status,
                attemptCount: attemptCount,
                lastError: lastError,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String entityId,
                required String entityType,
                required String operation,
                Value<String> status = const Value.absent(),
                Value<int> attemptCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => GithubSyncJobsCompanion.insert(
                id: id,
                entityId: entityId,
                entityType: entityType,
                operation: operation,
                status: status,
                attemptCount: attemptCount,
                lastError: lastError,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GithubSyncJobsTable, GithubSyncJob>(table),
                  BaseReferences<
                    _$SleepAppDatabase,
                    $GithubSyncJobsTable,
                    GithubSyncJob
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GithubSyncJobsTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $GithubSyncJobsTable,
      GithubSyncJob,
      $$GithubSyncJobsTableFilterComposer,
      $$GithubSyncJobsTableOrderingComposer,
      $$GithubSyncJobsTableAnnotationComposer,
      $$GithubSyncJobsTableCreateCompanionBuilder,
      $$GithubSyncJobsTableUpdateCompanionBuilder,
      (
        GithubSyncJob,
        BaseReferences<_$SleepAppDatabase, $GithubSyncJobsTable, GithubSyncJob>,
      ),
      GithubSyncJob,
      PrefetchHooks Function()
    >;
typedef $$SleepEntryDraftsTableCreateCompanionBuilder =
    SleepEntryDraftsCompanion Function({
      required String id,
      required String payloadJson,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SleepEntryDraftsTableUpdateCompanionBuilder =
    SleepEntryDraftsCompanion Function({
      Value<String> id,
      Value<String> payloadJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SleepEntryDraftsTableFilterComposer
    extends Composer<_$SleepAppDatabase, $SleepEntryDraftsTable> {
  $$SleepEntryDraftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SleepEntryDraftsTableOrderingComposer
    extends Composer<_$SleepAppDatabase, $SleepEntryDraftsTable> {
  $$SleepEntryDraftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepEntryDraftsTableAnnotationComposer
    extends Composer<_$SleepAppDatabase, $SleepEntryDraftsTable> {
  $$SleepEntryDraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SleepEntryDraftsTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $SleepEntryDraftsTable,
          SleepEntryDraft,
          $$SleepEntryDraftsTableFilterComposer,
          $$SleepEntryDraftsTableOrderingComposer,
          $$SleepEntryDraftsTableAnnotationComposer,
          $$SleepEntryDraftsTableCreateCompanionBuilder,
          $$SleepEntryDraftsTableUpdateCompanionBuilder,
          (
            SleepEntryDraft,
            BaseReferences<
              _$SleepAppDatabase,
              $SleepEntryDraftsTable,
              SleepEntryDraft
            >,
          ),
          SleepEntryDraft,
          PrefetchHooks Function()
        > {
  $$SleepEntryDraftsTableTableManager(
    _$SleepAppDatabase db,
    $SleepEntryDraftsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepEntryDraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepEntryDraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepEntryDraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SleepEntryDraftsCompanion(
                id: id,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payloadJson,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SleepEntryDraftsCompanion.insert(
                id: id,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SleepEntryDraftsTable, SleepEntryDraft>(table),
                  BaseReferences<
                    _$SleepAppDatabase,
                    $SleepEntryDraftsTable,
                    SleepEntryDraft
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepEntryDraftsTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $SleepEntryDraftsTable,
      SleepEntryDraft,
      $$SleepEntryDraftsTableFilterComposer,
      $$SleepEntryDraftsTableOrderingComposer,
      $$SleepEntryDraftsTableAnnotationComposer,
      $$SleepEntryDraftsTableCreateCompanionBuilder,
      $$SleepEntryDraftsTableUpdateCompanionBuilder,
      (
        SleepEntryDraft,
        BaseReferences<
          _$SleepAppDatabase,
          $SleepEntryDraftsTable,
          SleepEntryDraft
        >,
      ),
      SleepEntryDraft,
      PrefetchHooks Function()
    >;
typedef $$SleepNotificationActionReceiptsTableCreateCompanionBuilder =
    SleepNotificationActionReceiptsCompanion Function({
      required String id,
      required DateTime processedAt,
      Value<int> rowid,
    });
typedef $$SleepNotificationActionReceiptsTableUpdateCompanionBuilder =
    SleepNotificationActionReceiptsCompanion Function({
      Value<String> id,
      Value<DateTime> processedAt,
      Value<int> rowid,
    });

class $$SleepNotificationActionReceiptsTableFilterComposer
    extends
        Composer<_$SleepAppDatabase, $SleepNotificationActionReceiptsTable> {
  $$SleepNotificationActionReceiptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SleepNotificationActionReceiptsTableOrderingComposer
    extends
        Composer<_$SleepAppDatabase, $SleepNotificationActionReceiptsTable> {
  $$SleepNotificationActionReceiptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepNotificationActionReceiptsTableAnnotationComposer
    extends
        Composer<_$SleepAppDatabase, $SleepNotificationActionReceiptsTable> {
  $$SleepNotificationActionReceiptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => column,
  );
}

class $$SleepNotificationActionReceiptsTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $SleepNotificationActionReceiptsTable,
          SleepNotificationActionReceipt,
          $$SleepNotificationActionReceiptsTableFilterComposer,
          $$SleepNotificationActionReceiptsTableOrderingComposer,
          $$SleepNotificationActionReceiptsTableAnnotationComposer,
          $$SleepNotificationActionReceiptsTableCreateCompanionBuilder,
          $$SleepNotificationActionReceiptsTableUpdateCompanionBuilder,
          (
            SleepNotificationActionReceipt,
            BaseReferences<
              _$SleepAppDatabase,
              $SleepNotificationActionReceiptsTable,
              SleepNotificationActionReceipt
            >,
          ),
          SleepNotificationActionReceipt,
          PrefetchHooks Function()
        > {
  $$SleepNotificationActionReceiptsTableTableManager(
    _$SleepAppDatabase db,
    $SleepNotificationActionReceiptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepNotificationActionReceiptsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SleepNotificationActionReceiptsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SleepNotificationActionReceiptsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> processedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SleepNotificationActionReceiptsCompanion(
                id: id,
                processedAt: processedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime processedAt,
                Value<int> rowid = const Value.absent(),
              }) => SleepNotificationActionReceiptsCompanion.insert(
                id: id,
                processedAt: processedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $SleepNotificationActionReceiptsTable,
                    SleepNotificationActionReceipt
                  >(table),
                  BaseReferences<
                    _$SleepAppDatabase,
                    $SleepNotificationActionReceiptsTable,
                    SleepNotificationActionReceipt
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepNotificationActionReceiptsTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $SleepNotificationActionReceiptsTable,
      SleepNotificationActionReceipt,
      $$SleepNotificationActionReceiptsTableFilterComposer,
      $$SleepNotificationActionReceiptsTableOrderingComposer,
      $$SleepNotificationActionReceiptsTableAnnotationComposer,
      $$SleepNotificationActionReceiptsTableCreateCompanionBuilder,
      $$SleepNotificationActionReceiptsTableUpdateCompanionBuilder,
      (
        SleepNotificationActionReceipt,
        BaseReferences<
          _$SleepAppDatabase,
          $SleepNotificationActionReceiptsTable,
          SleepNotificationActionReceipt
        >,
      ),
      SleepNotificationActionReceipt,
      PrefetchHooks Function()
    >;
typedef $$ExternalSleepRecordsTableCreateCompanionBuilder =
    ExternalSleepRecordsCompanion Function({
      required String id,
      required String transport,
      required String providerRecordId,
      required String originPackage,
      Value<int?> recordingMethod,
      Value<String?> deviceId,
      Value<String?> deviceType,
      Value<String?> deviceModel,
      required DateTime startAt,
      required DateTime endAt,
      Value<int?> startZoneOffsetSeconds,
      Value<int?> endZoneOffsetSeconds,
      Value<int?> vendorSleepDurationSeconds,
      Value<int?> vendorSleepScore,
      Value<DateTime?> sourceUpdatedAt,
      required DateTime importedAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ExternalSleepRecordsTableUpdateCompanionBuilder =
    ExternalSleepRecordsCompanion Function({
      Value<String> id,
      Value<String> transport,
      Value<String> providerRecordId,
      Value<String> originPackage,
      Value<int?> recordingMethod,
      Value<String?> deviceId,
      Value<String?> deviceType,
      Value<String?> deviceModel,
      Value<DateTime> startAt,
      Value<DateTime> endAt,
      Value<int?> startZoneOffsetSeconds,
      Value<int?> endZoneOffsetSeconds,
      Value<int?> vendorSleepDurationSeconds,
      Value<int?> vendorSleepScore,
      Value<DateTime?> sourceUpdatedAt,
      Value<DateTime> importedAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$ExternalSleepRecordsTableReferences
    extends
        BaseReferences<
          _$SleepAppDatabase,
          $ExternalSleepRecordsTable,
          ExternalSleepRecordRow
        > {
  $$ExternalSleepRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ExternalSleepSessionsTable,
    List<ExternalSleepSessionRow>
  >
  _externalSleepSessionsRefsTable(_$SleepAppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.externalSleepSessions,
        aliasName: 'external_sleep_records__id__external_sleep_sessions__external_sleep_record_id',
      );

  $$ExternalSleepSessionsTableProcessedTableManager
  get externalSleepSessionsRefs {
    final manager =
        $$ExternalSleepSessionsTableTableManager(
          $_db,
          $_db.externalSleepSessions,
        ).filter(
          (f) =>
              f.externalSleepRecordId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _externalSleepSessionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SleepSessionLinksTable, List<SleepSessionLink>>
  _sleepSessionLinksRefsTable(_$SleepAppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.sleepSessionLinks,
        aliasName: 'external_sleep_records__id__sleep_session_links__external_sleep_record_id',
      );

  $$SleepSessionLinksTableProcessedTableManager get sleepSessionLinksRefs {
    final manager =
        $$SleepSessionLinksTableTableManager(
          $_db,
          $_db.sleepSessionLinks,
        ).filter(
          (f) =>
              f.externalSleepRecordId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _sleepSessionLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExternalSleepRecordsTableFilterComposer
    extends Composer<_$SleepAppDatabase, $ExternalSleepRecordsTable> {
  $$ExternalSleepRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transport => $composableBuilder(
    column: $table.transport,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get providerRecordId => $composableBuilder(
    column: $table.providerRecordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originPackage => $composableBuilder(
    column: $table.originPackage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordingMethod => $composableBuilder(
    column: $table.recordingMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceType => $composableBuilder(
    column: $table.deviceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceModel => $composableBuilder(
    column: $table.deviceModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get startAt =>
      $composableBuilder(
        column: $table.startAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get endAt =>
      $composableBuilder(
        column: $table.endAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get startZoneOffsetSeconds => $composableBuilder(
    column: $table.startZoneOffsetSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endZoneOffsetSeconds => $composableBuilder(
    column: $table.endZoneOffsetSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vendorSleepDurationSeconds => $composableBuilder(
    column: $table.vendorSleepDurationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vendorSleepScore => $composableBuilder(
    column: $table.vendorSleepScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int>
  get sourceUpdatedAt => $composableBuilder(
    column: $table.sourceUpdatedAt,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get importedAt =>
      $composableBuilder(
        column: $table.importedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int> get deletedAt =>
      $composableBuilder(
        column: $table.deletedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> externalSleepSessionsRefs(
    Expression<bool> Function($$ExternalSleepSessionsTableFilterComposer f) f,
  ) {
    final $$ExternalSleepSessionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.externalSleepSessions,
          getReferencedColumn: (t) => t.externalSleepRecordId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepSessionsTableFilterComposer(
                $db: $db,
                $table: $db.externalSleepSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> sleepSessionLinksRefs(
    Expression<bool> Function($$SleepSessionLinksTableFilterComposer f) f,
  ) {
    final $$SleepSessionLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sleepSessionLinks,
      getReferencedColumn: (t) => t.externalSleepRecordId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepSessionLinksTableFilterComposer(
            $db: $db,
            $table: $db.sleepSessionLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExternalSleepRecordsTableOrderingComposer
    extends Composer<_$SleepAppDatabase, $ExternalSleepRecordsTable> {
  $$ExternalSleepRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transport => $composableBuilder(
    column: $table.transport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerRecordId => $composableBuilder(
    column: $table.providerRecordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originPackage => $composableBuilder(
    column: $table.originPackage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordingMethod => $composableBuilder(
    column: $table.recordingMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceType => $composableBuilder(
    column: $table.deviceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceModel => $composableBuilder(
    column: $table.deviceModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startZoneOffsetSeconds => $composableBuilder(
    column: $table.startZoneOffsetSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endZoneOffsetSeconds => $composableBuilder(
    column: $table.endZoneOffsetSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vendorSleepDurationSeconds => $composableBuilder(
    column: $table.vendorSleepDurationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vendorSleepScore => $composableBuilder(
    column: $table.vendorSleepScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceUpdatedAt => $composableBuilder(
    column: $table.sourceUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExternalSleepRecordsTableAnnotationComposer
    extends Composer<_$SleepAppDatabase, $ExternalSleepRecordsTable> {
  $$ExternalSleepRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transport =>
      $composableBuilder(column: $table.transport, builder: (column) => column);

  GeneratedColumn<String> get providerRecordId => $composableBuilder(
    column: $table.providerRecordId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originPackage => $composableBuilder(
    column: $table.originPackage,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordingMethod => $composableBuilder(
    column: $table.recordingMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get deviceType => $composableBuilder(
    column: $table.deviceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deviceModel => $composableBuilder(
    column: $table.deviceModel,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<int> get startZoneOffsetSeconds => $composableBuilder(
    column: $table.startZoneOffsetSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endZoneOffsetSeconds => $composableBuilder(
    column: $table.endZoneOffsetSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vendorSleepDurationSeconds => $composableBuilder(
    column: $table.vendorSleepDurationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vendorSleepScore => $composableBuilder(
    column: $table.vendorSleepScore,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, int> get sourceUpdatedAt =>
      $composableBuilder(
        column: $table.sourceUpdatedAt,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime, int> get importedAt =>
      $composableBuilder(
        column: $table.importedAt,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> externalSleepSessionsRefs<T extends Object>(
    Expression<T> Function($$ExternalSleepSessionsTableAnnotationComposer a) f,
  ) {
    final $$ExternalSleepSessionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.externalSleepSessions,
          getReferencedColumn: (t) => t.externalSleepRecordId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepSessionsTableAnnotationComposer(
                $db: $db,
                $table: $db.externalSleepSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> sleepSessionLinksRefs<T extends Object>(
    Expression<T> Function($$SleepSessionLinksTableAnnotationComposer a) f,
  ) {
    final $$SleepSessionLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.sleepSessionLinks,
          getReferencedColumn: (t) => t.externalSleepRecordId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SleepSessionLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.sleepSessionLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExternalSleepRecordsTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $ExternalSleepRecordsTable,
          ExternalSleepRecordRow,
          $$ExternalSleepRecordsTableFilterComposer,
          $$ExternalSleepRecordsTableOrderingComposer,
          $$ExternalSleepRecordsTableAnnotationComposer,
          $$ExternalSleepRecordsTableCreateCompanionBuilder,
          $$ExternalSleepRecordsTableUpdateCompanionBuilder,
          (ExternalSleepRecordRow, $$ExternalSleepRecordsTableReferences),
          ExternalSleepRecordRow,
          PrefetchHooks Function({
            bool externalSleepSessionsRefs,
            bool sleepSessionLinksRefs,
          })
        > {
  $$ExternalSleepRecordsTableTableManager(
    _$SleepAppDatabase db,
    $ExternalSleepRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExternalSleepRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExternalSleepRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExternalSleepRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> transport = const Value.absent(),
                Value<String> providerRecordId = const Value.absent(),
                Value<String> originPackage = const Value.absent(),
                Value<int?> recordingMethod = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<String?> deviceType = const Value.absent(),
                Value<String?> deviceModel = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<DateTime> endAt = const Value.absent(),
                Value<int?> startZoneOffsetSeconds = const Value.absent(),
                Value<int?> endZoneOffsetSeconds = const Value.absent(),
                Value<int?> vendorSleepDurationSeconds = const Value.absent(),
                Value<int?> vendorSleepScore = const Value.absent(),
                Value<DateTime?> sourceUpdatedAt = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExternalSleepRecordsCompanion(
                id: id,
                transport: transport,
                providerRecordId: providerRecordId,
                originPackage: originPackage,
                recordingMethod: recordingMethod,
                deviceId: deviceId,
                deviceType: deviceType,
                deviceModel: deviceModel,
                startAt: startAt,
                endAt: endAt,
                startZoneOffsetSeconds: startZoneOffsetSeconds,
                endZoneOffsetSeconds: endZoneOffsetSeconds,
                vendorSleepDurationSeconds: vendorSleepDurationSeconds,
                vendorSleepScore: vendorSleepScore,
                sourceUpdatedAt: sourceUpdatedAt,
                importedAt: importedAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String transport,
                required String providerRecordId,
                required String originPackage,
                Value<int?> recordingMethod = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<String?> deviceType = const Value.absent(),
                Value<String?> deviceModel = const Value.absent(),
                required DateTime startAt,
                required DateTime endAt,
                Value<int?> startZoneOffsetSeconds = const Value.absent(),
                Value<int?> endZoneOffsetSeconds = const Value.absent(),
                Value<int?> vendorSleepDurationSeconds = const Value.absent(),
                Value<int?> vendorSleepScore = const Value.absent(),
                Value<DateTime?> sourceUpdatedAt = const Value.absent(),
                required DateTime importedAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExternalSleepRecordsCompanion.insert(
                id: id,
                transport: transport,
                providerRecordId: providerRecordId,
                originPackage: originPackage,
                recordingMethod: recordingMethod,
                deviceId: deviceId,
                deviceType: deviceType,
                deviceModel: deviceModel,
                startAt: startAt,
                endAt: endAt,
                startZoneOffsetSeconds: startZoneOffsetSeconds,
                endZoneOffsetSeconds: endZoneOffsetSeconds,
                vendorSleepDurationSeconds: vendorSleepDurationSeconds,
                vendorSleepScore: vendorSleepScore,
                sourceUpdatedAt: sourceUpdatedAt,
                importedAt: importedAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ExternalSleepRecordsTable,
                    ExternalSleepRecordRow
                  >(table),
                  $$ExternalSleepRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                externalSleepSessionsRefs = false,
                sleepSessionLinksRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (externalSleepSessionsRefs) db.externalSleepSessions,
                    if (sleepSessionLinksRefs) db.sleepSessionLinks,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (externalSleepSessionsRefs)
                        await $_getPrefetchedData<
                          ExternalSleepRecordRow,
                          $ExternalSleepRecordsTable,
                          ExternalSleepSessionRow
                        >(
                          currentTable: table,
                          referencedTable: $$ExternalSleepRecordsTableReferences
                              ._externalSleepSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExternalSleepRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).externalSleepSessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.externalSleepRecordId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (sleepSessionLinksRefs)
                        await $_getPrefetchedData<
                          ExternalSleepRecordRow,
                          $ExternalSleepRecordsTable,
                          SleepSessionLink
                        >(
                          currentTable: table,
                          referencedTable: $$ExternalSleepRecordsTableReferences
                              ._sleepSessionLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExternalSleepRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).sleepSessionLinksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.externalSleepRecordId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExternalSleepRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $ExternalSleepRecordsTable,
      ExternalSleepRecordRow,
      $$ExternalSleepRecordsTableFilterComposer,
      $$ExternalSleepRecordsTableOrderingComposer,
      $$ExternalSleepRecordsTableAnnotationComposer,
      $$ExternalSleepRecordsTableCreateCompanionBuilder,
      $$ExternalSleepRecordsTableUpdateCompanionBuilder,
      (ExternalSleepRecordRow, $$ExternalSleepRecordsTableReferences),
      ExternalSleepRecordRow,
      PrefetchHooks Function({
        bool externalSleepSessionsRefs,
        bool sleepSessionLinksRefs,
      })
    >;
typedef $$ExternalSleepSessionsTableCreateCompanionBuilder =
    ExternalSleepSessionsCompanion Function({
      required String id,
      required String externalSleepRecordId,
      required int sourceSessionIndex,
      required DateTime startAt,
      required DateTime endAt,
      Value<int?> startZoneOffsetSeconds,
      Value<int?> endZoneOffsetSeconds,
      Value<int?> vendorDurationSeconds,
      Value<int> rowid,
    });
typedef $$ExternalSleepSessionsTableUpdateCompanionBuilder =
    ExternalSleepSessionsCompanion Function({
      Value<String> id,
      Value<String> externalSleepRecordId,
      Value<int> sourceSessionIndex,
      Value<DateTime> startAt,
      Value<DateTime> endAt,
      Value<int?> startZoneOffsetSeconds,
      Value<int?> endZoneOffsetSeconds,
      Value<int?> vendorDurationSeconds,
      Value<int> rowid,
    });

final class $$ExternalSleepSessionsTableReferences
    extends
        BaseReferences<
          _$SleepAppDatabase,
          $ExternalSleepSessionsTable,
          ExternalSleepSessionRow
        > {
  $$ExternalSleepSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExternalSleepRecordsTable _externalSleepRecordIdTable(
    _$SleepAppDatabase db,
  ) => db.externalSleepRecords.createAlias(
    'external_sleep_sessions__external_sleep_record_id__external_sleep_records__id',
  );

  $$ExternalSleepRecordsTableProcessedTableManager get externalSleepRecordId {
    final $_column = $_itemColumn<String>('external_sleep_record_id')!;

    final manager = $$ExternalSleepRecordsTableTableManager(
      $_db,
      $_db.externalSleepRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _externalSleepRecordIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ExternalSleepStagesTable,
    List<ExternalSleepStageRow>
  >
  _externalSleepStagesRefsTable(_$SleepAppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.externalSleepStages,
        aliasName: 'external_sleep_sessions__id__external_sleep_stages__external_sleep_session_id',
      );

  $$ExternalSleepStagesTableProcessedTableManager get externalSleepStagesRefs {
    final manager =
        $$ExternalSleepStagesTableTableManager(
          $_db,
          $_db.externalSleepStages,
        ).filter(
          (f) => f.externalSleepSessionId.id.sqlEquals(
            $_itemColumn<String>('id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _externalSleepStagesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExternalSleepSessionsTableFilterComposer
    extends Composer<_$SleepAppDatabase, $ExternalSleepSessionsTable> {
  $$ExternalSleepSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceSessionIndex => $composableBuilder(
    column: $table.sourceSessionIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get startAt =>
      $composableBuilder(
        column: $table.startAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get endAt =>
      $composableBuilder(
        column: $table.endAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get startZoneOffsetSeconds => $composableBuilder(
    column: $table.startZoneOffsetSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endZoneOffsetSeconds => $composableBuilder(
    column: $table.endZoneOffsetSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vendorDurationSeconds => $composableBuilder(
    column: $table.vendorDurationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  $$ExternalSleepRecordsTableFilterComposer get externalSleepRecordId {
    final $$ExternalSleepRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.externalSleepRecordId,
      referencedTable: $db.externalSleepRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExternalSleepRecordsTableFilterComposer(
            $db: $db,
            $table: $db.externalSleepRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> externalSleepStagesRefs(
    Expression<bool> Function($$ExternalSleepStagesTableFilterComposer f) f,
  ) {
    final $$ExternalSleepStagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.externalSleepStages,
      getReferencedColumn: (t) => t.externalSleepSessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExternalSleepStagesTableFilterComposer(
            $db: $db,
            $table: $db.externalSleepStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExternalSleepSessionsTableOrderingComposer
    extends Composer<_$SleepAppDatabase, $ExternalSleepSessionsTable> {
  $$ExternalSleepSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceSessionIndex => $composableBuilder(
    column: $table.sourceSessionIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startZoneOffsetSeconds => $composableBuilder(
    column: $table.startZoneOffsetSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endZoneOffsetSeconds => $composableBuilder(
    column: $table.endZoneOffsetSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vendorDurationSeconds => $composableBuilder(
    column: $table.vendorDurationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExternalSleepRecordsTableOrderingComposer get externalSleepRecordId {
    final $$ExternalSleepRecordsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.externalSleepRecordId,
          referencedTable: $db.externalSleepRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepRecordsTableOrderingComposer(
                $db: $db,
                $table: $db.externalSleepRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ExternalSleepSessionsTableAnnotationComposer
    extends Composer<_$SleepAppDatabase, $ExternalSleepSessionsTable> {
  $$ExternalSleepSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sourceSessionIndex => $composableBuilder(
    column: $table.sourceSessionIndex,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<int> get startZoneOffsetSeconds => $composableBuilder(
    column: $table.startZoneOffsetSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endZoneOffsetSeconds => $composableBuilder(
    column: $table.endZoneOffsetSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vendorDurationSeconds => $composableBuilder(
    column: $table.vendorDurationSeconds,
    builder: (column) => column,
  );

  $$ExternalSleepRecordsTableAnnotationComposer get externalSleepRecordId {
    final $$ExternalSleepRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.externalSleepRecordId,
          referencedTable: $db.externalSleepRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.externalSleepRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> externalSleepStagesRefs<T extends Object>(
    Expression<T> Function($$ExternalSleepStagesTableAnnotationComposer a) f,
  ) {
    final $$ExternalSleepStagesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.externalSleepStages,
          getReferencedColumn: (t) => t.externalSleepSessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepStagesTableAnnotationComposer(
                $db: $db,
                $table: $db.externalSleepStages,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExternalSleepSessionsTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $ExternalSleepSessionsTable,
          ExternalSleepSessionRow,
          $$ExternalSleepSessionsTableFilterComposer,
          $$ExternalSleepSessionsTableOrderingComposer,
          $$ExternalSleepSessionsTableAnnotationComposer,
          $$ExternalSleepSessionsTableCreateCompanionBuilder,
          $$ExternalSleepSessionsTableUpdateCompanionBuilder,
          (ExternalSleepSessionRow, $$ExternalSleepSessionsTableReferences),
          ExternalSleepSessionRow,
          PrefetchHooks Function({
            bool externalSleepRecordId,
            bool externalSleepStagesRefs,
          })
        > {
  $$ExternalSleepSessionsTableTableManager(
    _$SleepAppDatabase db,
    $ExternalSleepSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExternalSleepSessionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ExternalSleepSessionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExternalSleepSessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> externalSleepRecordId = const Value.absent(),
                Value<int> sourceSessionIndex = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<DateTime> endAt = const Value.absent(),
                Value<int?> startZoneOffsetSeconds = const Value.absent(),
                Value<int?> endZoneOffsetSeconds = const Value.absent(),
                Value<int?> vendorDurationSeconds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExternalSleepSessionsCompanion(
                id: id,
                externalSleepRecordId: externalSleepRecordId,
                sourceSessionIndex: sourceSessionIndex,
                startAt: startAt,
                endAt: endAt,
                startZoneOffsetSeconds: startZoneOffsetSeconds,
                endZoneOffsetSeconds: endZoneOffsetSeconds,
                vendorDurationSeconds: vendorDurationSeconds,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String externalSleepRecordId,
                required int sourceSessionIndex,
                required DateTime startAt,
                required DateTime endAt,
                Value<int?> startZoneOffsetSeconds = const Value.absent(),
                Value<int?> endZoneOffsetSeconds = const Value.absent(),
                Value<int?> vendorDurationSeconds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExternalSleepSessionsCompanion.insert(
                id: id,
                externalSleepRecordId: externalSleepRecordId,
                sourceSessionIndex: sourceSessionIndex,
                startAt: startAt,
                endAt: endAt,
                startZoneOffsetSeconds: startZoneOffsetSeconds,
                endZoneOffsetSeconds: endZoneOffsetSeconds,
                vendorDurationSeconds: vendorDurationSeconds,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ExternalSleepSessionsTable,
                    ExternalSleepSessionRow
                  >(table),
                  $$ExternalSleepSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                externalSleepRecordId = false,
                externalSleepStagesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (externalSleepStagesRefs) db.externalSleepStages,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (externalSleepRecordId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.externalSleepRecordId,
                            referencedTable:
                                $$ExternalSleepSessionsTableReferences
                                    ._externalSleepRecordIdTable(db),
                            referencedColumn:
                                $$ExternalSleepSessionsTableReferences
                                    ._externalSleepRecordIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (externalSleepStagesRefs)
                        await $_getPrefetchedData<
                          ExternalSleepSessionRow,
                          $ExternalSleepSessionsTable,
                          ExternalSleepStageRow
                        >(
                          currentTable: table,
                          referencedTable:
                              $$ExternalSleepSessionsTableReferences
                                  ._externalSleepStagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExternalSleepSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).externalSleepStagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.externalSleepSessionId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExternalSleepSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $ExternalSleepSessionsTable,
      ExternalSleepSessionRow,
      $$ExternalSleepSessionsTableFilterComposer,
      $$ExternalSleepSessionsTableOrderingComposer,
      $$ExternalSleepSessionsTableAnnotationComposer,
      $$ExternalSleepSessionsTableCreateCompanionBuilder,
      $$ExternalSleepSessionsTableUpdateCompanionBuilder,
      (ExternalSleepSessionRow, $$ExternalSleepSessionsTableReferences),
      ExternalSleepSessionRow,
      PrefetchHooks Function({
        bool externalSleepRecordId,
        bool externalSleepStagesRefs,
      })
    >;
typedef $$ExternalSleepStagesTableCreateCompanionBuilder =
    ExternalSleepStagesCompanion Function({
      required String id,
      required String externalSleepSessionId,
      required DateTime startAt,
      required DateTime endAt,
      required String stageType,
      required String rawStageCode,
      Value<int> rowid,
    });
typedef $$ExternalSleepStagesTableUpdateCompanionBuilder =
    ExternalSleepStagesCompanion Function({
      Value<String> id,
      Value<String> externalSleepSessionId,
      Value<DateTime> startAt,
      Value<DateTime> endAt,
      Value<String> stageType,
      Value<String> rawStageCode,
      Value<int> rowid,
    });

final class $$ExternalSleepStagesTableReferences
    extends
        BaseReferences<
          _$SleepAppDatabase,
          $ExternalSleepStagesTable,
          ExternalSleepStageRow
        > {
  $$ExternalSleepStagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ExternalSleepSessionsTable _externalSleepSessionIdTable(
    _$SleepAppDatabase db,
  ) => db.externalSleepSessions.createAlias(
    'external_sleep_stages__external_sleep_session_id__external_sleep_sessions__id',
  );

  $$ExternalSleepSessionsTableProcessedTableManager get externalSleepSessionId {
    final $_column = $_itemColumn<String>('external_sleep_session_id')!;

    final manager = $$ExternalSleepSessionsTableTableManager(
      $_db,
      $_db.externalSleepSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _externalSleepSessionIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExternalSleepStagesTableFilterComposer
    extends Composer<_$SleepAppDatabase, $ExternalSleepStagesTable> {
  $$ExternalSleepStagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get startAt =>
      $composableBuilder(
        column: $table.startAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get endAt =>
      $composableBuilder(
        column: $table.endAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get stageType => $composableBuilder(
    column: $table.stageType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawStageCode => $composableBuilder(
    column: $table.rawStageCode,
    builder: (column) => ColumnFilters(column),
  );

  $$ExternalSleepSessionsTableFilterComposer get externalSleepSessionId {
    final $$ExternalSleepSessionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.externalSleepSessionId,
          referencedTable: $db.externalSleepSessions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepSessionsTableFilterComposer(
                $db: $db,
                $table: $db.externalSleepSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ExternalSleepStagesTableOrderingComposer
    extends Composer<_$SleepAppDatabase, $ExternalSleepStagesTable> {
  $$ExternalSleepStagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stageType => $composableBuilder(
    column: $table.stageType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawStageCode => $composableBuilder(
    column: $table.rawStageCode,
    builder: (column) => ColumnOrderings(column),
  );

  $$ExternalSleepSessionsTableOrderingComposer get externalSleepSessionId {
    final $$ExternalSleepSessionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.externalSleepSessionId,
          referencedTable: $db.externalSleepSessions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepSessionsTableOrderingComposer(
                $db: $db,
                $table: $db.externalSleepSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ExternalSleepStagesTableAnnotationComposer
    extends Composer<_$SleepAppDatabase, $ExternalSleepStagesTable> {
  $$ExternalSleepStagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<String> get stageType =>
      $composableBuilder(column: $table.stageType, builder: (column) => column);

  GeneratedColumn<String> get rawStageCode => $composableBuilder(
    column: $table.rawStageCode,
    builder: (column) => column,
  );

  $$ExternalSleepSessionsTableAnnotationComposer get externalSleepSessionId {
    final $$ExternalSleepSessionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.externalSleepSessionId,
          referencedTable: $db.externalSleepSessions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepSessionsTableAnnotationComposer(
                $db: $db,
                $table: $db.externalSleepSessions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ExternalSleepStagesTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $ExternalSleepStagesTable,
          ExternalSleepStageRow,
          $$ExternalSleepStagesTableFilterComposer,
          $$ExternalSleepStagesTableOrderingComposer,
          $$ExternalSleepStagesTableAnnotationComposer,
          $$ExternalSleepStagesTableCreateCompanionBuilder,
          $$ExternalSleepStagesTableUpdateCompanionBuilder,
          (ExternalSleepStageRow, $$ExternalSleepStagesTableReferences),
          ExternalSleepStageRow,
          PrefetchHooks Function({bool externalSleepSessionId})
        > {
  $$ExternalSleepStagesTableTableManager(
    _$SleepAppDatabase db,
    $ExternalSleepStagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExternalSleepStagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExternalSleepStagesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExternalSleepStagesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> externalSleepSessionId = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<DateTime> endAt = const Value.absent(),
                Value<String> stageType = const Value.absent(),
                Value<String> rawStageCode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExternalSleepStagesCompanion(
                id: id,
                externalSleepSessionId: externalSleepSessionId,
                startAt: startAt,
                endAt: endAt,
                stageType: stageType,
                rawStageCode: rawStageCode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String externalSleepSessionId,
                required DateTime startAt,
                required DateTime endAt,
                required String stageType,
                required String rawStageCode,
                Value<int> rowid = const Value.absent(),
              }) => ExternalSleepStagesCompanion.insert(
                id: id,
                externalSleepSessionId: externalSleepSessionId,
                startAt: startAt,
                endAt: endAt,
                stageType: stageType,
                rawStageCode: rawStageCode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExternalSleepStagesTable, ExternalSleepStageRow>(
                    table,
                  ),
                  $$ExternalSleepStagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({externalSleepSessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (externalSleepSessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.externalSleepSessionId,
                        referencedTable: $$ExternalSleepStagesTableReferences
                            ._externalSleepSessionIdTable(db),
                        referencedColumn: $$ExternalSleepStagesTableReferences
                            ._externalSleepSessionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ExternalSleepStagesTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $ExternalSleepStagesTable,
      ExternalSleepStageRow,
      $$ExternalSleepStagesTableFilterComposer,
      $$ExternalSleepStagesTableOrderingComposer,
      $$ExternalSleepStagesTableAnnotationComposer,
      $$ExternalSleepStagesTableCreateCompanionBuilder,
      $$ExternalSleepStagesTableUpdateCompanionBuilder,
      (ExternalSleepStageRow, $$ExternalSleepStagesTableReferences),
      ExternalSleepStageRow,
      PrefetchHooks Function({bool externalSleepSessionId})
    >;
typedef $$SleepSessionLinksTableCreateCompanionBuilder =
    SleepSessionLinksCompanion Function({
      required String id,
      required String sleepSessionId,
      required String externalSleepRecordId,
      required String state,
      required int ruleVersion,
      Value<DateTime?> decidedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SleepSessionLinksTableUpdateCompanionBuilder =
    SleepSessionLinksCompanion Function({
      Value<String> id,
      Value<String> sleepSessionId,
      Value<String> externalSleepRecordId,
      Value<String> state,
      Value<int> ruleVersion,
      Value<DateTime?> decidedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$SleepSessionLinksTableReferences
    extends
        BaseReferences<
          _$SleepAppDatabase,
          $SleepSessionLinksTable,
          SleepSessionLink
        > {
  $$SleepSessionLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SleepSessionsTable _sleepSessionIdTable(_$SleepAppDatabase db) => db
      .sleepSessions
      .createAlias('sleep_session_links__sleep_session_id__sleep_sessions__id');

  $$SleepSessionsTableProcessedTableManager get sleepSessionId {
    final $_column = $_itemColumn<String>('sleep_session_id')!;

    final manager = $$SleepSessionsTableTableManager(
      $_db,
      $_db.sleepSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sleepSessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExternalSleepRecordsTable _externalSleepRecordIdTable(
    _$SleepAppDatabase db,
  ) => db.externalSleepRecords.createAlias(
    'sleep_session_links__external_sleep_record_id__external_sleep_records__id',
  );

  $$ExternalSleepRecordsTableProcessedTableManager get externalSleepRecordId {
    final $_column = $_itemColumn<String>('external_sleep_record_id')!;

    final manager = $$ExternalSleepRecordsTableTableManager(
      $_db,
      $_db.externalSleepRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _externalSleepRecordIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SleepSessionLinksTableFilterComposer
    extends Composer<_$SleepAppDatabase, $SleepSessionLinksTable> {
  $$SleepSessionLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ruleVersion => $composableBuilder(
    column: $table.ruleVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int> get decidedAt =>
      $composableBuilder(
        column: $table.decidedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$SleepSessionsTableFilterComposer get sleepSessionId {
    final $$SleepSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sleepSessionId,
      referencedTable: $db.sleepSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepSessionsTableFilterComposer(
            $db: $db,
            $table: $db.sleepSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExternalSleepRecordsTableFilterComposer get externalSleepRecordId {
    final $$ExternalSleepRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.externalSleepRecordId,
      referencedTable: $db.externalSleepRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExternalSleepRecordsTableFilterComposer(
            $db: $db,
            $table: $db.externalSleepRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepSessionLinksTableOrderingComposer
    extends Composer<_$SleepAppDatabase, $SleepSessionLinksTable> {
  $$SleepSessionLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ruleVersion => $composableBuilder(
    column: $table.ruleVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get decidedAt => $composableBuilder(
    column: $table.decidedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SleepSessionsTableOrderingComposer get sleepSessionId {
    final $$SleepSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sleepSessionId,
      referencedTable: $db.sleepSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sleepSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExternalSleepRecordsTableOrderingComposer get externalSleepRecordId {
    final $$ExternalSleepRecordsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.externalSleepRecordId,
          referencedTable: $db.externalSleepRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepRecordsTableOrderingComposer(
                $db: $db,
                $table: $db.externalSleepRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$SleepSessionLinksTableAnnotationComposer
    extends Composer<_$SleepAppDatabase, $SleepSessionLinksTable> {
  $$SleepSessionLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<int> get ruleVersion => $composableBuilder(
    column: $table.ruleVersion,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, int> get decidedAt =>
      $composableBuilder(column: $table.decidedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$SleepSessionsTableAnnotationComposer get sleepSessionId {
    final $$SleepSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sleepSessionId,
      referencedTable: $db.sleepSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sleepSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExternalSleepRecordsTableAnnotationComposer get externalSleepRecordId {
    final $$ExternalSleepRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.externalSleepRecordId,
          referencedTable: $db.externalSleepRecords,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExternalSleepRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.externalSleepRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$SleepSessionLinksTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $SleepSessionLinksTable,
          SleepSessionLink,
          $$SleepSessionLinksTableFilterComposer,
          $$SleepSessionLinksTableOrderingComposer,
          $$SleepSessionLinksTableAnnotationComposer,
          $$SleepSessionLinksTableCreateCompanionBuilder,
          $$SleepSessionLinksTableUpdateCompanionBuilder,
          (SleepSessionLink, $$SleepSessionLinksTableReferences),
          SleepSessionLink,
          PrefetchHooks Function({
            bool sleepSessionId,
            bool externalSleepRecordId,
          })
        > {
  $$SleepSessionLinksTableTableManager(
    _$SleepAppDatabase db,
    $SleepSessionLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepSessionLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepSessionLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepSessionLinksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sleepSessionId = const Value.absent(),
                Value<String> externalSleepRecordId = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<int> ruleVersion = const Value.absent(),
                Value<DateTime?> decidedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SleepSessionLinksCompanion(
                id: id,
                sleepSessionId: sleepSessionId,
                externalSleepRecordId: externalSleepRecordId,
                state: state,
                ruleVersion: ruleVersion,
                decidedAt: decidedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sleepSessionId,
                required String externalSleepRecordId,
                required String state,
                required int ruleVersion,
                Value<DateTime?> decidedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SleepSessionLinksCompanion.insert(
                id: id,
                sleepSessionId: sleepSessionId,
                externalSleepRecordId: externalSleepRecordId,
                state: state,
                ruleVersion: ruleVersion,
                decidedAt: decidedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SleepSessionLinksTable, SleepSessionLink>(table),
                  $$SleepSessionLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sleepSessionId = false, externalSleepRecordId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (sleepSessionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sleepSessionId,
                            referencedTable: $$SleepSessionLinksTableReferences
                                ._sleepSessionIdTable(db),
                            referencedColumn: $$SleepSessionLinksTableReferences
                                ._sleepSessionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (externalSleepRecordId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.externalSleepRecordId,
                            referencedTable: $$SleepSessionLinksTableReferences
                                ._externalSleepRecordIdTable(db),
                            referencedColumn: $$SleepSessionLinksTableReferences
                                ._externalSleepRecordIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$SleepSessionLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $SleepSessionLinksTable,
      SleepSessionLink,
      $$SleepSessionLinksTableFilterComposer,
      $$SleepSessionLinksTableOrderingComposer,
      $$SleepSessionLinksTableAnnotationComposer,
      $$SleepSessionLinksTableCreateCompanionBuilder,
      $$SleepSessionLinksTableUpdateCompanionBuilder,
      (SleepSessionLink, $$SleepSessionLinksTableReferences),
      SleepSessionLink,
      PrefetchHooks Function({bool sleepSessionId, bool externalSleepRecordId})
    >;
typedef $$WearableSyncStatesTableCreateCompanionBuilder =
    WearableSyncStatesCompanion Function({
      required String transport,
      required String dataType,
      Value<String?> changesToken,
      Value<DateTime?> changeWatermarkAt,
      required String bootstrapState,
      Value<String?> bootstrapCursor,
      Value<DateTime?> lastSuccessAt,
      Value<String?> lastError,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$WearableSyncStatesTableUpdateCompanionBuilder =
    WearableSyncStatesCompanion Function({
      Value<String> transport,
      Value<String> dataType,
      Value<String?> changesToken,
      Value<DateTime?> changeWatermarkAt,
      Value<String> bootstrapState,
      Value<String?> bootstrapCursor,
      Value<DateTime?> lastSuccessAt,
      Value<String?> lastError,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$WearableSyncStatesTableFilterComposer
    extends Composer<_$SleepAppDatabase, $WearableSyncStatesTable> {
  $$WearableSyncStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get transport => $composableBuilder(
    column: $table.transport,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataType => $composableBuilder(
    column: $table.dataType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changesToken => $composableBuilder(
    column: $table.changesToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int>
  get changeWatermarkAt => $composableBuilder(
    column: $table.changeWatermarkAt,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get bootstrapState => $composableBuilder(
    column: $table.bootstrapState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bootstrapCursor => $composableBuilder(
    column: $table.bootstrapCursor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, int> get lastSuccessAt =>
      $composableBuilder(
        column: $table.lastSuccessAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get updatedAt =>
      $composableBuilder(
        column: $table.updatedAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$WearableSyncStatesTableOrderingComposer
    extends Composer<_$SleepAppDatabase, $WearableSyncStatesTable> {
  $$WearableSyncStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get transport => $composableBuilder(
    column: $table.transport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataType => $composableBuilder(
    column: $table.dataType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changesToken => $composableBuilder(
    column: $table.changesToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changeWatermarkAt => $composableBuilder(
    column: $table.changeWatermarkAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bootstrapState => $composableBuilder(
    column: $table.bootstrapState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bootstrapCursor => $composableBuilder(
    column: $table.bootstrapCursor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSuccessAt => $composableBuilder(
    column: $table.lastSuccessAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WearableSyncStatesTableAnnotationComposer
    extends Composer<_$SleepAppDatabase, $WearableSyncStatesTable> {
  $$WearableSyncStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get transport =>
      $composableBuilder(column: $table.transport, builder: (column) => column);

  GeneratedColumn<String> get dataType =>
      $composableBuilder(column: $table.dataType, builder: (column) => column);

  GeneratedColumn<String> get changesToken => $composableBuilder(
    column: $table.changesToken,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, int> get changeWatermarkAt =>
      $composableBuilder(
        column: $table.changeWatermarkAt,
        builder: (column) => column,
      );

  GeneratedColumn<String> get bootstrapState => $composableBuilder(
    column: $table.bootstrapState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bootstrapCursor => $composableBuilder(
    column: $table.bootstrapCursor,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, int> get lastSuccessAt =>
      $composableBuilder(
        column: $table.lastSuccessAt,
        builder: (column) => column,
      );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$WearableSyncStatesTableTableManager
    extends
        RootTableManager<
          _$SleepAppDatabase,
          $WearableSyncStatesTable,
          WearableSyncState,
          $$WearableSyncStatesTableFilterComposer,
          $$WearableSyncStatesTableOrderingComposer,
          $$WearableSyncStatesTableAnnotationComposer,
          $$WearableSyncStatesTableCreateCompanionBuilder,
          $$WearableSyncStatesTableUpdateCompanionBuilder,
          (
            WearableSyncState,
            BaseReferences<
              _$SleepAppDatabase,
              $WearableSyncStatesTable,
              WearableSyncState
            >,
          ),
          WearableSyncState,
          PrefetchHooks Function()
        > {
  $$WearableSyncStatesTableTableManager(
    _$SleepAppDatabase db,
    $WearableSyncStatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WearableSyncStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WearableSyncStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WearableSyncStatesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> transport = const Value.absent(),
                Value<String> dataType = const Value.absent(),
                Value<String?> changesToken = const Value.absent(),
                Value<DateTime?> changeWatermarkAt = const Value.absent(),
                Value<String> bootstrapState = const Value.absent(),
                Value<String?> bootstrapCursor = const Value.absent(),
                Value<DateTime?> lastSuccessAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WearableSyncStatesCompanion(
                transport: transport,
                dataType: dataType,
                changesToken: changesToken,
                changeWatermarkAt: changeWatermarkAt,
                bootstrapState: bootstrapState,
                bootstrapCursor: bootstrapCursor,
                lastSuccessAt: lastSuccessAt,
                lastError: lastError,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String transport,
                required String dataType,
                Value<String?> changesToken = const Value.absent(),
                Value<DateTime?> changeWatermarkAt = const Value.absent(),
                required String bootstrapState,
                Value<String?> bootstrapCursor = const Value.absent(),
                Value<DateTime?> lastSuccessAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => WearableSyncStatesCompanion.insert(
                transport: transport,
                dataType: dataType,
                changesToken: changesToken,
                changeWatermarkAt: changeWatermarkAt,
                bootstrapState: bootstrapState,
                bootstrapCursor: bootstrapCursor,
                lastSuccessAt: lastSuccessAt,
                lastError: lastError,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WearableSyncStatesTable, WearableSyncState>(
                    table,
                  ),
                  BaseReferences<
                    _$SleepAppDatabase,
                    $WearableSyncStatesTable,
                    WearableSyncState
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WearableSyncStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$SleepAppDatabase,
      $WearableSyncStatesTable,
      WearableSyncState,
      $$WearableSyncStatesTableFilterComposer,
      $$WearableSyncStatesTableOrderingComposer,
      $$WearableSyncStatesTableAnnotationComposer,
      $$WearableSyncStatesTableCreateCompanionBuilder,
      $$WearableSyncStatesTableUpdateCompanionBuilder,
      (
        WearableSyncState,
        BaseReferences<
          _$SleepAppDatabase,
          $WearableSyncStatesTable,
          WearableSyncState
        >,
      ),
      WearableSyncState,
      PrefetchHooks Function()
    >;

class $SleepAppDatabaseManager {
  final _$SleepAppDatabase _db;
  $SleepAppDatabaseManager(this._db);
  $$SleepSessionsTableTableManager get sleepSessions =>
      $$SleepSessionsTableTableManager(_db, _db.sleepSessions);
  $$SleepCheckInsTableTableManager get sleepCheckIns =>
      $$SleepCheckInsTableTableManager(_db, _db.sleepCheckIns);
  $$GithubSyncJobsTableTableManager get githubSyncJobs =>
      $$GithubSyncJobsTableTableManager(_db, _db.githubSyncJobs);
  $$SleepEntryDraftsTableTableManager get sleepEntryDrafts =>
      $$SleepEntryDraftsTableTableManager(_db, _db.sleepEntryDrafts);
  $$SleepNotificationActionReceiptsTableTableManager
  get sleepNotificationActionReceipts =>
      $$SleepNotificationActionReceiptsTableTableManager(
        _db,
        _db.sleepNotificationActionReceipts,
      );
  $$ExternalSleepRecordsTableTableManager get externalSleepRecords =>
      $$ExternalSleepRecordsTableTableManager(_db, _db.externalSleepRecords);
  $$ExternalSleepSessionsTableTableManager get externalSleepSessions =>
      $$ExternalSleepSessionsTableTableManager(_db, _db.externalSleepSessions);
  $$ExternalSleepStagesTableTableManager get externalSleepStages =>
      $$ExternalSleepStagesTableTableManager(_db, _db.externalSleepStages);
  $$SleepSessionLinksTableTableManager get sleepSessionLinks =>
      $$SleepSessionLinksTableTableManager(_db, _db.sleepSessionLinks);
  $$WearableSyncStatesTableTableManager get wearableSyncStates =>
      $$WearableSyncStatesTableTableManager(_db, _db.wearableSyncStates);
}
