import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sleep_journal/design/app_glass.dart';
import 'package:sleep_journal/design/app_radii.dart';
import 'package:sleep_journal/design/journal_button.dart';
import 'package:sleep_journal/design/app_spacing.dart';

import 'lato_symbol.dart';

bool get latoIsIOS => !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
bool get latoSupportsSleepImport =>
    !kIsWeb && (latoIsIOS || defaultTargetPlatform == TargetPlatform.android);

class LatoScaffold extends StatelessWidget {
  const LatoScaffold({
    required this.title,
    required this.body,
    this.actions,
    this.heading,
    this.navigation,
    super.key,
  });

  final String title;
  final Widget? heading;
  final Widget body;
  final List<Widget>? actions;
  final Widget? navigation;

  @override
  Widget build(BuildContext context) {
    final heading =
        this.heading ??
        (navigation == null
            ? Text(title)
            : FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ));
    if (latoIsIOS) {
      return AppGlassScaffold(
        appBar: AppGlassAppBar(title: heading, actions: actions),
        bottomNavigationBar: navigation,
        extendBodyBehindBottomNavigationBar: navigation != null,
        body: body,
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: heading,
        titleSpacing: AppSpacing.page,
        toolbarHeight: navigation == null
            ? kToolbarHeight
            : kToolbarHeight +
                  (MediaQuery.textScalerOf(context).scale(24) - 24).clamp(
                    0.0,
                    24.0,
                  ),
        centerTitle: false,
        actions: actions,
      ),
      bottomNavigationBar: navigation,
      body: body,
    );
  }
}

class LatoList extends StatelessWidget {
  const LatoList({
    required this.children,
    this.maxWidth = 620,
    this.horizontalPadding = AppSpacing.page,
    super.key,
  });

  final List<Widget> children;
  final double maxWidth;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            AppSpacing.md,
            horizontalPadding,
            AppSpacing.xxl + MediaQuery.paddingOf(context).bottom,
          ),
          children: children,
        ),
      ),
    ),
  );
}

class LatoListSection extends StatelessWidget {
  const LatoListSection({
    required this.title,
    required this.children,
    super.key,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: const EdgeInsetsDirectional.only(
          start: AppSpacing.lg,
          bottom: AppSpacing.sm,
        ),
        child: Semantics(
          header: true,
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      LatoGroup(children: children),
    ],
  );
}

class LatoGroup extends StatelessWidget {
  const LatoGroup({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainer,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(AppRadii.group),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 0,
                color: colors.outlineVariant,
                indent:
                    children[i] is LatoListRow &&
                        (children[i] as LatoListRow).icon != null
                    ? 52
                    : AppSpacing.lg,
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// Keep values and their qualifiers together, including at large text sizes.
class LatoMetricHeading extends StatelessWidget {
  const LatoMetricHeading(this.amount, this.description, {super.key});
  final String amount;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.md,
      children: [
        Text(
          amount,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        Text(
          description,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class LatoPeriodHeader extends StatelessWidget {
  const LatoPeriodHeader({
    required this.title,
    required this.previous,
    required this.next,
    required this.onPrevious,
    required this.onNext,
    this.trailing,
    super.key,
  });

  final String title;
  final String previous;
  final String next;
  final VoidCallback onPrevious;
  final VoidCallback? onNext;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget arrow(String label, IconData glyph, VoidCallback? onTap) =>
        SizedBox.square(
          dimension: 48,
          child: JournalButton.icon(
            label: label,
            onPressed: onTap,
            style: IconButton.styleFrom(
              foregroundColor: theme.colorScheme.primary,
            ),
            icon: Icon(glyph),
          ),
        );

    // Move the controls together when either the date or Dynamic Type needs
    // more space. The localized month and the return-to-today action stay whole.
    return OverflowBar(
      alignment: MainAxisAlignment.spaceBetween,
      spacing: AppSpacing.sm,
      overflowAlignment: OverflowBarAlignment.center,
      overflowSpacing: AppSpacing.xs,
      children: [
        Semantics(
          header: true,
          liveRegion: true,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailing case final action?) Flexible(child: action),
            arrow(previous, Icons.chevron_left_rounded, onPrevious),
            arrow(next, Icons.chevron_right_rounded, onNext),
          ],
        ),
      ],
    );
  }
}

class LatoListRow extends StatelessWidget {
  const LatoListRow({
    required this.title,
    this.subtitle,
    this.value,
    this.icon,
    this.onTap,
    super.key,
  });

  final String title;
  final String? subtitle;
  final String? value;
  final LatoGlyph? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return LayoutBuilder(
      builder: (context, bounds) {
        final showValue =
            value != null &&
            subtitle == null &&
            bounds.maxWidth >= 334 &&
            MediaQuery.textScalerOf(context).scale(16) <= 18;
        final detail = showValue ? null : (subtitle ?? value);
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          minTileHeight: 56,
          minVerticalPadding: 10,
          horizontalTitleGap: AppSpacing.md,
          minLeadingWidth: AppSpacing.xxl,
          leading: icon == null
              ? null
              : LatoSymbol(icon!, size: 24, color: colors.primary),
          title: Text(
            title,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: detail == null ? null : Text(detail),
          trailing: onTap == null && !showValue
              ? null
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (showValue)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          end: AppSpacing.xs,
                        ),
                        child: Text(
                          value!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    if (onTap != null)
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 19,
                        color: colors.outline,
                      ),
                  ],
                ),
          onTap: onTap,
        );
      },
    );
  }
}
