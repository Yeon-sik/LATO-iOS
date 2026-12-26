import 'package:flutter/services.dart';

enum WatchSleepStage {
  inBed('in_bed', '침대에 있음'),
  unspecified('asleep_unspecified', '수면'),
  awake('awake', '각성'),
  core('core', '코어 수면'),
  deep('deep', '깊은 수면'),
  rem('rem', 'REM 수면'),
  unknown('unknown', '미분류');

  const WatchSleepStage(this.key, this.label);
  final String key;
  final String label;

  bool get isAsleep => switch (this) {
    unspecified || core || deep || rem => true,
    inBed || awake || unknown => false,
  };

  static WatchSleepStage fromHealthKit(int value) => switch (value) {
    0 => inBed,
    1 => unspecified,
    2 => awake,
    3 => core,
    4 => deep,
    5 => rem,
    _ => unknown,
  };
}

class WatchSleepSample {
  const WatchSleepSample(
    this.id,
    this.start,
    this.end,
    this.value, {
    this.metadata = const {},
  });

  final String id;
  final DateTime start;
  final DateTime end;
  final int value;
  final Map<String, Object?> metadata;
  bool get isHealthConnect => metadata['transport'] == 'health_connect';
  String? get sourceBundle => metadata['sourceBundle'] as String?;
  String get sourceLabel {
    if (isHealthConnect) {
      final device = switch (metadata['deviceType']) {
        '1' => '워치',
        '4' => '스마트 링',
        '6' => '피트니스 밴드',
        _ => '기기 미확인',
      };
      return 'Health Connect · $device';
    }
    if (_watchProduct.hasMatch(metadata['product'] as String? ?? '')) {
      return '기록을 저장한 기기 · Apple Watch';
    }
    return metadata.isEmpty
        ? '이전 버전에서 가져옴 · 기기 정보 없음'
        : '원본 기기 메타데이터 · Apple Watch';
  }

  String? get timeZone => metadata['timeZone'] as String?;
  String get timeZoneLabel =>
      timeZone ??
      (startOffsetMinutes != null && endOffsetMinutes != null
          ? '기록 당시 UTC 오프셋 적용'
          : '시간대 미상 구간은 UTC 기준');
  String get originalId => metadata['recordId'] as String? ?? id;
  int? get startOffsetMinutes => metadata['startOffsetMinutes'] as int?;
  int? get endOffsetMinutes => metadata['endOffsetMinutes'] as int?;
  DateTime get displayStart =>
      start.toUtc().add(Duration(minutes: startOffsetMinutes ?? 0));
  DateTime get displayEnd =>
      end.toUtc().add(Duration(minutes: endOffsetMinutes ?? 0));
  WatchSleepStage get stage => WatchSleepStage.fromHealthKit(value);
  String get utcDay => start.toUtc().toIso8601String().substring(0, 10);

  static final _watchProduct = RegExp(r'^watch\d+,\d+$', caseSensitive: false);

  static WatchSleepSample? fromHealthKit(Map<Object?, Object?> row) {
    final recordedOnWatch = _watchProduct.hasMatch(
      row['product'] as String? ?? '',
    );
    final manufacturer = (row['manufacturer'] as String?)?.toLowerCase();
    final model = (row['model'] as String?)?.toLowerCase();
    final measuredByWatch =
        (manufacturer == 'apple inc.' || manufacturer == 'apple') &&
        (model == 'watch' ||
            model == 'apple watch' ||
            _watchProduct.hasMatch(row['hardware'] as String? ?? ''));
    if (row['userEntered'] == true || (!recordedOnWatch && !measuredByWatch)) {
      return null;
    }
    final from = row['start'] as int;
    final until = row['end'] as int;
    if (until <= from) return null;
    return WatchSleepSample(
      row['id'] as String,
      DateTime.fromMillisecondsSinceEpoch(from, isUtc: true),
      DateTime.fromMillisecondsSinceEpoch(until, isUtc: true),
      row['value'] as int,
      metadata: {
        for (final key in const [
          'sourceBundle',
          'sourceVersion',
          'product',
          'manufacturer',
          'model',
          'hardware',
          'timeZone',
          'startOffsetMinutes',
          'endOffsetMinutes',
        ])
          if (row[key] != null) key: row[key],
      },
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'start_at': start.toUtc().toIso8601String(),
    'end_at': end.toUtc().toIso8601String(),
    'stage': stage.key,
    if (isHealthConnect)
      'health_connect_value': metadata['rawStage']
    else
      'healthkit_value': value,
    'source_bundle': sourceBundle,
    'source_metadata': metadata,
    'time_zone': timeZone,
    'start_offset_minutes': startOffsetMinutes,
    'end_offset_minutes': endOffsetMinutes,
  };
}

class WatchSleepPage {
  const WatchSleepPage(
    this.samples,
    this.deleted,
    this.anchor,
    this.hasEvents, {
    this.replacedRecords = const {},
    this.checkpoint = false,
  });

  /// Health Connect edits replace a full session, including removed stages.
  final Set<String> replacedRecords;

  /// Persist a refreshed changes token even when no records changed.
  final bool checkpoint;
  final List<WatchSleepSample> samples;
  final List<String> deleted;
  final String anchor;
  final bool hasEvents;

  static const channel = MethodChannel('lato/apple_watch_sleep');

  static Future<WatchSleepPage> read(int since, String? anchor) async {
    final page = await channel.invokeMapMethod<String, Object?>('readPage', {
      'since': since,
      'anchor': anchor,
    });
    if (page == null) throw const FormatException('Missing HealthKit page');
    final next = page['anchor'] as String;
    final hasEvents = page['hasEvents'] as bool;
    final rows = (page['samples'] as List).cast<Map<Object?, Object?>>();
    return WatchSleepPage(
      rows
          .map(WatchSleepSample.fromHealthKit)
          .whereType<WatchSleepSample>()
          .toList(),
      (page['deleted'] as List).cast<String>(),
      next,
      hasEvents,
    );
  }
}
