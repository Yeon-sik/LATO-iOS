import 'external_sleep_record.dart';

enum WearableSourceAccess { granted, permissionRequired, unavailable }

enum WearableSourceFailure { permissionRequired, unavailable, tokenExpired }

class WearableSourceException implements Exception {
  const WearableSourceException(this.failure);
  final WearableSourceFailure failure;
}

/// Adapter boundary. Requests are foreground-only. Source ids/import timestamps
/// in an observation are placeholders; the local store owns those fields.
abstract class WearableSleepSource {
  WearableTransport get transport;
  Future<WearableSourceAccess> access();

  /// Health Connect only. Capture BEFORE reading the backfill window.
  Future<String> createChangesToken() => throw UnsupportedError('HC only');

  Future<SleepBackfillPage> readBackfill({
    required DateTime from,
    required DateTime until,
    String? cursor,
  });

  /// HC uses token. Samsung uses an inclusive source change-time lower bound
  /// and a page cursor. Cursors must remain usable across app restarts.
  Future<SleepChangesPage> readChanges({
    String? token,
    DateTime? since,
    String? cursor,
  });
}

class SleepBackfillPage {
  const SleepBackfillPage(this.records, {this.nextCursor});
  final List<ExternalSleepRecord> records;
  final String? nextCursor;
}

sealed class SleepSourceChange {
  const SleepSourceChange({required this.key, this.changedAt});

  /// Stable within the source's change history, including overlap/replayed pages.
  /// Samsung adapters must derive a key from the source event, not a local UUID.
  final String key;
  final DateTime? changedAt;
}

class SleepSourceUpsert extends SleepSourceChange {
  const SleepSourceUpsert(this.record, {required super.key, super.changedAt});
  final ExternalSleepRecord record;
}

class SleepSourceDeletion extends SleepSourceChange {
  const SleepSourceDeletion(
    this.providerRecordId, {
    required super.key,
    super.changedAt,
  });
  final String providerRecordId;
}

class SleepChangesPage {
  /// Changes are in provider order (oldest first, stable ordering for ties).
  /// Samsung requires a source change time and stable key for each event.
  const SleepChangesPage({
    required this.changes,
    required this.hasMore,
    this.nextToken,
    this.nextCursor,
    this.watermark,
  });
  final List<SleepSourceChange> changes;
  final bool hasMore;
  final String? nextToken;
  final String? nextCursor;

  /// Samsung response change time, never the phone's clock. Only commit the
  /// batch watermark after its final page. Null means no new watermark.
  final DateTime? watermark;
}

const samsungHealthOrigin = 'com.sec.android.app.shealth';

class WearableRoutePolicy {
  const WearableRoutePolicy({
    this.samsungConnected = false,
    this.revision = 0,
    this.changedAt,
  });
  final bool samsungConnected;
  final int revision;
  final DateTime? changedAt;

  WearableTransport activeTransport(String origin) =>
      samsungConnected && origin == samsungHealthOrigin
      ? WearableTransport.samsungHealthSdk
      : WearableTransport.healthConnect;

  bool accepts(ExternalSleepRecord record) =>
      record.transport == activeTransport(record.originPackage);
}
