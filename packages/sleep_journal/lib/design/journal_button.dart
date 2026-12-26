import 'package:flutter/material.dart';

enum JournalButtonKind { text, outlined, primary, bedtime }

typedef JournalButtonBuilder = Widget Function(
  BuildContext context,
  JournalButton button,
);

/// Lets each host supply its own buttons across routes and dialogs.
class JournalButtonTheme extends InheritedWidget {
  const JournalButtonTheme({
    required this.builder,
    required super.child,
    super.key,
  });

  final JournalButtonBuilder builder;

  static JournalButtonBuilder? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<JournalButtonTheme>()?.builder;

  @override
  bool updateShouldNotify(JournalButtonTheme oldWidget) =>
      builder != oldWidget.builder;
}

/// Use this for journal actions, including actions added by either host app.
class JournalButton extends StatelessWidget {
  const JournalButton({
    required this.label,
    required this.onPressed,
    this.kind = JournalButtonKind.text,
    this.icon,
    this.subtitle,
    this.accessibilityLabel,
    this.selected,
    this.destructive = false,
    this.busy = false,
    this.emphasized = false,
    this.style,
    this.fallback,
    super.key,
  }) : iconOnly = false;

  const JournalButton.icon({
    required this.label,
    required this.onPressed,
    required this.icon,
    this.selected,
    this.destructive = false,
    this.emphasized = false,
    this.style,
    this.fallback,
    super.key,
  }) : iconOnly = true,
       kind = JournalButtonKind.text,
       subtitle = null,
       accessibilityLabel = null,
       busy = false;

  static JournalButton back(BuildContext context) => JournalButton.icon(
    label: MaterialLocalizations.of(context).backButtonTooltip,
    onPressed: () => Navigator.maybePop(context),
    icon: const Icon(Icons.arrow_back_ios_new),
    fallback: const BackButton(),
  );

  final String label;
  final VoidCallback? onPressed;
  final JournalButtonKind kind;
  final Icon? icon;
  final String? subtitle;
  final String? accessibilityLabel;
  final bool iconOnly;
  final bool? selected;
  final bool destructive;
  final bool busy;
  final bool emphasized;
  final ButtonStyle? style;
  final Widget? fallback;

  /// A caller's [style] wins; [destructive] only fills what it leaves unset.
  ButtonStyle? _fallbackStyle(BuildContext context) {
    if (!destructive) return style;
    final scheme = Theme.of(context).colorScheme;
    final danger = iconOnly
        ? IconButton.styleFrom(foregroundColor: scheme.error)
        : switch (kind) {
            JournalButtonKind.text => TextButton.styleFrom(
              foregroundColor: scheme.error,
            ),
            JournalButtonKind.outlined => OutlinedButton.styleFrom(
              foregroundColor: scheme.error,
            ),
            JournalButtonKind.primary ||
            JournalButtonKind.bedtime => FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
          };
    return style?.merge(danger) ?? danger;
  }

  @override
  Widget build(BuildContext context) {
    final renderer = JournalButtonTheme.maybeOf(context);
    if (renderer != null) return renderer(context, this);
    if (fallback != null) return fallback!;
    final style = _fallbackStyle(context);
    if (iconOnly) {
      return IconButton(
        tooltip: label,
        onPressed: onPressed,
        style: style,
        icon: icon!,
      );
    }
    final labelWidget = Text(label, semanticsLabel: accessibilityLabel);
    final Widget? buttonIcon = busy
        ? const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : icon;
    return switch (kind) {
      JournalButtonKind.text => TextButton.icon(
        onPressed: onPressed,
        style: style,
        icon: buttonIcon,
        label: labelWidget,
      ),
      JournalButtonKind.outlined => OutlinedButton.icon(
        onPressed: onPressed,
        style: style,
        icon: buttonIcon,
        label: labelWidget,
      ),
      JournalButtonKind.primary ||
      JournalButtonKind.bedtime => FilledButton.icon(
        onPressed: onPressed,
        style: style,
        icon: buttonIcon,
        label: labelWidget,
      ),
    };
  }
}
