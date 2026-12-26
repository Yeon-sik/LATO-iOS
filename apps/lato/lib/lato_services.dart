import 'package:flutter/widgets.dart';

import 'journal.dart';

/// The app shell can be assembled without personal integrations.
class LatoServices {
  const LatoServices(
    this.journal, {
    this.personalSettings,
    this.accountSettings,
    this.onDispose,
  });

  LatoServices.local(LatoDatabase database) : this(LatoJournal(database));

  final LatoJournal journal;
  final WidgetBuilder? personalSettings;

  /// Optional SOMA account screen. Null in the default and public builds, where
  /// LATO stays account-free.
  final WidgetBuilder? accountSettings;
  final VoidCallback? onDispose;

  void dispose() {
    journal.dispose();
    onDispose?.call();
  }
}
