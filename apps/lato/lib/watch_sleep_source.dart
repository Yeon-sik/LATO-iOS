import 'package:flutter/services.dart';

import 'apple_watch_sleep.dart';

/// A read must never prompt for permission. Only authorize may do so.
abstract interface class WatchSleepSource {
  Future<void> authorize();

  /// An eventful page must advance the anchor, even if all samples were filtered.
  Future<WatchSleepPage> read(int sinceMs, String? anchor);
}

/// A saved cursor is no longer usable. The store decides whether to rescan.
class InvalidWatchSleepAnchor implements Exception {
  const InvalidWatchSleepAnchor([this.cause]);
  final Object? cause;
}

class HealthKitWatchSleepSource implements WatchSleepSource {
  const HealthKitWatchSleepSource();

  @override
  Future<void> authorize() =>
      WatchSleepPage.channel.invokeMethod<void>('authorize');

  @override
  Future<WatchSleepPage> read(int sinceMs, String? anchor) async {
    try {
      return await WatchSleepPage.read(sinceMs, anchor);
    } on PlatformException catch (error) {
      if (error.code != 'invalid_anchor' || anchor == null) rethrow;
      throw InvalidWatchSleepAnchor(error);
    }
  }
}
