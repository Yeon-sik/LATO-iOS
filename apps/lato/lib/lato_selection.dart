import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import 'lato_layout.dart';

/// The moving surface is decorative. The native tab/button owns focus and taps.
class LatoSelectionTrack extends StatelessWidget {
  const LatoSelectionTrack({
    required this.selectedIndex,
    required this.count,
    required this.child,
    this.navigation = false,
    super.key,
  }) : assert(count > 1 && selectedIndex >= 0 && selectedIndex < count);

  final int selectedIndex;
  final int count;
  final Widget child;
  final bool navigation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final highContrast = MediaQuery.highContrastOf(context);
    final panel = dark
        ? colors.surfaceContainer
        : colors.surfaceContainerLowest;
    final track = navigation
        ? panel
        : Color.lerp(
            theme.scaffoldBackgroundColor,
            colors.onSurface,
            dark ? .10 : .065,
          )!;
    final selection = navigation
        ? Color.lerp(panel, colors.primary, dark ? .19 : .115)!
        : dark
        ? Color.lerp(track, colors.onSurface, .22)!
        : colors.surfaceContainerLowest;
    final inset = navigation ? 5.0 : 3.0;
    return Stack(
      children: [
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: navigation ? 0 : 4),
            child: DecoratedBox(
              decoration: ShapeDecoration(
                color: track,
                shape: StadiumBorder(
                  side: highContrast
                      ? BorderSide(color: colors.outline)
                      : navigation
                      ? BorderSide(
                          color: colors.onSurface.withValues(
                            alpha: dark ? .12 : .055,
                          ),
                        )
                      : BorderSide.none,
                ),
                shadows: navigation
                    ? [
                        BoxShadow(
                          color: colors.shadow.withValues(
                            alpha: dark ? .24 : .065,
                          ),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: AnimatedAlign(
                alignment: AlignmentDirectional(
                  2 * selectedIndex / (count - 1) - 1,
                  0,
                ),
                curve: Curves.easeOutCubic,
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 220),
                child: FractionallySizedBox(
                  widthFactor: 1 / count,
                  heightFactor: 1,
                  child: Padding(
                    padding: EdgeInsets.all(inset),
                    child: DecoratedBox(
                      decoration: ShapeDecoration(
                        color: selection,
                        shape: StadiumBorder(
                          side: highContrast
                              ? BorderSide(color: colors.primary)
                              : BorderSide.none,
                        ),
                        shadows: navigation
                            ? null
                            : [
                                BoxShadow(
                                  color: colors.shadow.withValues(alpha: .10),
                                  offset: const Offset(0, 1),
                                  blurRadius: 4,
                                ),
                              ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class LatoSegments extends StatelessWidget {
  const LatoSegments({
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    this.itemKeys,
    super.key,
  }) : assert(itemKeys == null || itemKeys.length == labels.length);

  final List<String> labels;
  final List<Key>? itemKeys;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    if (latoIsIOS) {
      final text = theme.textTheme.titleSmall!;
      final size = MediaQuery.textScalerOf(context).scale(text.fontSize!);
      final highContrast = MediaQuery.highContrastOf(context);
      return GlassSegmentedControl(
        segments: [for (final label in labels) GlassSegment(label: label)],
        selectedIndex: selectedIndex,
        onSegmentSelected: onSelected,
        height: (size * (text.height ?? 1.4) + 12).clamp(44.0, kToolbarHeight),
        quality: GlassQuality.standard,
        useOwnLayer: true,
        interactionBehavior: MediaQuery.disableAnimationsOf(context)
            ? GlassInteractionBehavior.none
            : GlassInteractionBehavior.full,
        selectedTextStyle: text.copyWith(
          color: highContrast ? colors.onPrimary : colors.onPrimaryContainer,
          fontWeight: FontWeight.w700,
        ),
        unselectedTextStyle: text.copyWith(
          color: colors.onSurfaceVariant,
          fontWeight: FontWeight.w500,
        ),
        indicatorColor: highContrast ? colors.primary : colors.primaryContainer,
      );
    }
    return LatoSelectionTrack(
      selectedIndex: selectedIndex,
      count: labels.length,
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: Semantics(
                selected: i == selectedIndex,
                inMutuallyExclusiveGroup: true,
                child: TextButton(
                  key: itemKeys?[i],
                  style: TextButton.styleFrom(
                    minimumSize: const Size(48, 48),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 10,
                    ),
                    foregroundColor: i == selectedIndex
                        ? colors.primary
                        : colors.onSurfaceVariant,
                    textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: i == selectedIndex
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                  onPressed: () => onSelected(i),
                  child: Text(labels[i]),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
