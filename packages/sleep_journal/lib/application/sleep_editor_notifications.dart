import 'package:flutter/foundation.dart';

/// Optional notification controls supplied by the host that owns the worker.
abstract interface class SleepEditorNotifications {
  bool get enabled;
  ValueListenable<bool?> get permissionGranted;
  Future<void> requestPermission();
  void registerEditor(Future<void> Function() flush);
  void unregisterEditor(Future<void> Function() flush);
}
