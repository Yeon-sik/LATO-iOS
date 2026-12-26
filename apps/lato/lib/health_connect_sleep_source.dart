import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:health_sleep/health_sleep.dart';

import 'apple_watch_sleep.dart';
import 'watch_sleep_source.dart';

/// Reserve a changes token before the first read, so edits made during a
/// multi-page import are replayed. Each page and its cursor commit together.
class HealthConnectWatchSleepSource implements WatchSleepSource {
  const HealthConnectWatchSleepSource();

  static const channel = MethodChannel('lato/health_connect');

  static Future<void> openSettings() => channel.invokeMethod('openSettings');

  @override
  Future<void> authorize() => channel.invokeMethod('authorize');

  @override
  Future<WatchSleepPage> read(int sinceMs, String? anchor) async {
    final state = anchor == null ? null : _decode(anchor);
    try {
      if (state == null || state.containsKey('cursor')) {
        final token =
            state?['token'] ??
            await channel.invokeMethod<String>('changesToken');
        final until = state?['until'] ?? DateTime.now().millisecondsSinceEpoch;
        final page = await channel.invokeMapMethod<String, Object?>(
          'readBackfill',
          {'from': sinceMs, 'until': until, 'cursor': state?['cursor']},
        );
        if (page == null) throw const FormatException('Missing sleep records');
        final next = jsonEncode({
          'token': _requiredText(token),
          if (page['cursor'] != null) ...{
            'cursor': page['cursor'] as int,
            'until': until,
          },
        });
        return _mapPage(page, next, true);
      }
      final page = await channel.invokeMapMethod<String, Object?>(
        'readChanges',
        {'token': state['token']},
      );
      if (page == null) throw const FormatException('Missing sleep changes');
      final next = jsonEncode({'token': _requiredText(page['nextToken'])});
      final more = page['more'] as bool;
      return _mapPage(page, next, more);
    } on PlatformException catch (error) {
      if (error.code != 'invalid_anchor' || anchor == null) rethrow;
      throw InvalidWatchSleepAnchor(error);
    }
  }

  static Map<String, dynamic> _decode(String anchor) {
    try {
      final value = jsonDecode(anchor);
      if (value is Map<String, dynamic> &&
          value['token'] is String &&
          (value['token'] as String).isNotEmpty &&
          (!value.containsKey('cursor') ||
              (value['cursor'] is int && value['until'] is int))) {
        return value;
      }
    } on FormatException {
      // An invalid token triggers one bounded, non-destructive reimport.
    }
    throw const InvalidWatchSleepAnchor();
  }

  static WatchSleepPage _mapPage(
    Map<String, Object?> page,
    String anchor,
    bool more,
  ) {
    final records = <String, List<WatchSleepSample>>{};
    for (final row in (page['records'] as List).cast<Map>()) {
      final id = _requiredText(row['id']);
      records[id] = _session(id, row);
    }
    for (final id in (page['deleted'] as List? ?? const [])) {
      records[_requiredText(id)] = const [];
    }
    return WatchSleepPage(
      records.values.expand((samples) => samples).toList(),
      const [],
      anchor,
      more || records.isNotEmpty,
      replacedRecords: records.keys.toSet(),
      checkpoint: true,
    );
  }

  static String _requiredText(Object? value) {
    if (value is! String || value.isEmpty) {
      throw const FormatException('Missing Health Connect identifier');
    }
    return value;
  }

  // Stable record namespace allows removal of old stage rows on edit, without
  // matching another provider's UUID or storing an extra session table.
  static String prefix(String id) => 'hc:${base64Url.encode(utf8.encode(id))}:';

  static List<WatchSleepSample> _session(String id, Map row) {
    final method = row['recordingMethod'] as int;
    final device = row['deviceType'] as int?;
    if (method == HealthConnectRecordingMethod.manualEntry) return const [];
    final stages = (row['stages'] as List).cast<Map>();
    final wearable = device == 1 || device == 4 || device == 6;
    final measured =
        method == HealthConnectRecordingMethod.automaticallyRecorded ||
        method == HealthConnectRecordingMethod.activelyRecorded;
    // Exclude known phones. A source lacking recording-method information
    // needs wearable metadata and sensor-specific stages to qualify.
    if (!wearable && (device ?? 0) != 0) return const [];
    if (!measured &&
        !(wearable &&
            stages.any((s) => _stage(s['stage'] as int).isSensorSleepStage))) {
      return const [];
    }
    final start = row['startAt'] as int;
    final end = row['endAt'] as int;
    if (end <= start) throw const FormatException('Invalid sleep record');
    final startOffset = row['startOffset'] as int?;
    final endOffset = row['endOffset'] as int?;
    final metadata = {
      'transport': 'health_connect',
      'recordId': id,
      'sourceBundle': _requiredText(row['originPackage']),
      'recordingMethod': method.toString(),
      if (device != null) 'deviceType': device.toString(),
      if (row['deviceModel'] != null)
        'deviceModel': row['deviceModel'] as String,
      if (row['revision'] != null) 'revision': row['revision'] as String,
      'sessionStartMs': start.toString(),
      'sessionEndMs': end.toString(),
    };
    final samples = <WatchSleepSample>[];
    var previousEnd = start;
    // A session without stages is a measured interval only, never total sleep.
    for (final stage in stages.isEmpty ? [row] : stages) {
      final from = stage['startAt'] as int;
      final until = stage['endAt'] as int;
      if (from < previousEnd || until <= from || until > end) {
        throw const FormatException('Invalid sleep stage');
      }
      previousEnd = until;
      final raw = stage['stage'] as int?;
      final normalized = switch (_stage(raw ?? 0)) {
        SleepStageType.sleeping => 1,
        SleepStageType.awake ||
        SleepStageType.awakeInBed ||
        SleepStageType.outOfBed => 2,
        SleepStageType.light => 3,
        SleepStageType.deep => 4,
        SleepStageType.rem => 5,
        SleepStageType.unknown => -1,
      };
      samples.add(
        WatchSleepSample(
          '${prefix(id)}$from',
          DateTime.fromMillisecondsSinceEpoch(from, isUtc: true),
          DateTime.fromMillisecondsSinceEpoch(until, isUtc: true),
          normalized,
          metadata: {
            ...metadata,
            'rawStage': raw?.toString() ?? 'unstaged',
            if (startOffset != null &&
                (startOffset == endOffset || from == start))
              'startOffsetMinutes': startOffset ~/ 60,
            if (endOffset != null && (endOffset == startOffset || until == end))
              'endOffsetMinutes': endOffset ~/ 60,
          },
        ),
      );
    }
    return samples;
  }

  static SleepStageType _stage(int raw) =>
      normalizeSleepStage(WearableTransport.healthConnect, raw.toString());
}
