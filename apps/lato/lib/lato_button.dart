import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sleep_journal/design/journal_button.dart';

import 'lato_colors.dart';

/// Lato's iOS button renderer. Unmapped icons keep their Flutter glyph.
class LatoButton extends StatefulWidget {
  const LatoButton(this.button, {super.key});

  final JournalButton button;

  static Widget wrap(Widget child) =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS
      ? JournalButtonTheme(builder: _buildButton, child: child)
      : child;

  static Widget _buildButton(BuildContext context, JournalButton button) {
    if (button.iconOnly && !_symbols.containsKey(button.icon?.icon)) {
      // Keep the intended glyph and spoken name without expanding an icon slot
      // into a long title when a new action has no SF Symbol mapping yet.
      return SizedBox.square(
        dimension: 44,
        child:
            button.fallback ??
            IconButton(
              tooltip: button.label,
              icon: button.icon!,
              style: button.style,
              color: button.destructive
                  ? Theme.of(context).colorScheme.error
                  : null,
              isSelected: button.selected,
              onPressed: button.onPressed,
            ),
      );
    }
    return LatoButton(button);
  }

  @override
  State<LatoButton> createState() => _LatoButtonState();
}

class _LatoButtonState extends State<LatoButton> {
  MethodChannel? _channel;
  Map<String, Object?> _configuration = const {};
  Map<String, Object?>? _initialConfiguration;

  void _bind(int id) {
    if (!mounted) return;
    _channel?.setMethodCallHandler(null);
    _channel = MethodChannel('lato/journal_button/$id')
      ..setMethodCallHandler((call) async {
        if (call.method == 'pressed' && mounted) {
          widget.button.onPressed?.call();
        }
      });
    if (!mapEquals(_initialConfiguration, _configuration)) {
      unawaited(_channel!.invokeMethod<void>('update', _configuration));
    }
  }

  @override
  void dispose() {
    _channel?.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final button = widget.button;
    final colors = Theme.of(context).colorScheme;
    final symbol = _symbols[button.icon?.icon];
    final iconOnly = button.iconOnly;
    final tint = button.kind == JournalButtonKind.bedtime
        ? LatoColors.of(context).bedtime
        : button.destructive
        ? colors.error
        : colors.primary;
    final configuration = <String, Object?>{
      'label': button.label,
      'accessibilityLabel': button.accessibilityLabel,
      'subtitle': button.subtitle,
      'symbol': symbol,
      'kind': button.kind.name,
      'iconOnly': iconOnly,
      'enabled': button.onPressed != null,
      'selected': button.selected,
      'destructive': button.destructive,
      'busy': button.busy,
      'emphasized': button.emphasized,
      if (button.kind == JournalButtonKind.bedtime)
        'foreground': LatoColors.of(context).onBedtime.toARGB32(),
      'tint': tint.toARGB32(),
    };
    if (!mapEquals(configuration, _configuration)) {
      _configuration = configuration;
      unawaited(_channel?.invokeMethod<void>('update', configuration));
    }
    _initialConfiguration ??= configuration;

    // A layout-only label gives the platform view the same wrapping and
    // intrinsic dimensions in dialogs, narrow rows and large text settings.
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (iconOnly)
            const SizedBox.square(dimension: 44)
          else
            ExcludeSemantics(
              child: Opacity(
                opacity: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: button.icon == null ? 14 : 26,
                    vertical: 12,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        button.label,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      if (button.subtitle != null)
                        Text(
                          button.subtitle!,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          Positioned.fill(
            child: UiKitView(
              viewType: 'lato/journal_button',
              layoutDirection: Directionality.of(context),
              creationParams: _initialConfiguration,
              creationParamsCodec: const StandardMessageCodec(),
              onPlatformViewCreated: _bind,
            ),
          ),
        ],
      ),
    );
  }
}

final _symbols = <IconData, String>{
  Icons.add: 'plus',
  Icons.arrow_back_ios_new: 'chevron.backward',
  Icons.bed_outlined: 'bed.double',
  Icons.bedtime_outlined: 'moon',
  Icons.calendar_today_outlined: 'calendar',
  Icons.check: 'checkmark',
  Icons.chevron_left: 'chevron.backward',
  Icons.chevron_left_rounded: 'chevron.backward',
  Icons.chevron_right: 'chevron.forward',
  Icons.chevron_right_rounded: 'chevron.forward',
  Icons.close: 'xmark',
  Icons.cloud_upload_outlined: 'icloud.and.arrow.up',
  Icons.copy_outlined: 'doc.on.doc',
  Icons.delete_outline: 'trash',
  Icons.directions_walk_outlined: 'figure.walk',
  Icons.edit_calendar_outlined: 'calendar.badge.clock',
  Icons.edit_outlined: 'pencil',
  Icons.error_outline: 'exclamationmark.circle',
  Icons.expand_less: 'chevron.up',
  Icons.expand_more: 'chevron.down',
  Icons.medication_outlined: 'pills',
  Icons.notification_add_outlined: 'bell.badge',
  Icons.refresh: 'arrow.clockwise',
  Icons.restart_alt: 'arrow.counterclockwise',
  Icons.schedule: 'clock',
  Icons.settings_outlined: 'gearshape',
  Icons.watch_outlined: 'applewatch',
  Icons.wb_sunny_outlined: 'sun.max',
};
