import 'package:flutter/material.dart';

import 'app_spacing.dart';
import 'journal_button.dart';

class JournalDisclosure extends StatefulWidget {
  const JournalDisclosure({
    required this.title,
    required this.children,
    this.subtitle,
    this.controller,
    this.initiallyExpanded = false,
    this.maintainState = false,
    this.childrenPadding,
    this.shape,
    this.titleStyle,
    this.onExpansionChanged,
    this.tileKey,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;
  final ExpansibleController? controller;
  final bool initiallyExpanded;
  final bool maintainState;
  final EdgeInsetsGeometry? childrenPadding;
  final ShapeBorder? shape;
  final TextStyle? titleStyle;
  final ValueChanged<bool>? onExpansionChanged;
  final Key? tileKey;

  @override
  State<JournalDisclosure> createState() => _JournalDisclosureState();
}

class _JournalDisclosureState extends State<JournalDisclosure> {
  final _controller = ExpansibleController();

  @override
  void initState() {
    super.initState();
    if (widget.initiallyExpanded) _controller.expand();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (JournalButtonTheme.maybeOf(context) == null) {
      return ExpansionTile(
        key: widget.tileKey,
        controller: widget.controller,
        initiallyExpanded: widget.initiallyExpanded,
        maintainState: widget.maintainState,
        shape: widget.shape,
        collapsedShape: widget.shape,
        tilePadding: EdgeInsets.zero,
        childrenPadding: widget.childrenPadding,
        onExpansionChanged: widget.onExpansionChanged,
        title: Text(widget.title, style: widget.titleStyle),
        subtitle: widget.subtitle == null ? null : Text(widget.subtitle!),
        children: widget.children,
      );
    }

    final controller = widget.controller ?? _controller;
    return Expansible(
      key: widget.tileKey,
      controller: controller,
      maintainState: widget.maintainState,
      animationStyle: MediaQuery.disableAnimationsOf(context)
          ? AnimationStyle.noAnimation
          : null,
      headerBuilder: (context, animation) {
        final expanded = controller.isExpanded;
        return SizedBox(
          width: double.infinity,
          child: JournalButton(
            label: widget.title,
            subtitle: widget.subtitle,
            accessibilityLabel: [
              widget.title,
              ?widget.subtitle,
              expanded ? '접기' : '펼치기',
            ].join(', '),
            icon: Icon(expanded ? Icons.expand_less : Icons.expand_more),
            onPressed: () {
              controller.toggle();
              widget.onExpansionChanged?.call(controller.isExpanded);
            },
          ),
        );
      },
      bodyBuilder: (context, animation) => Padding(
        padding:
            widget.childrenPadding ?? const EdgeInsets.only(top: AppSpacing.sm),
        child: Column(children: widget.children),
      ),
    );
  }
}
