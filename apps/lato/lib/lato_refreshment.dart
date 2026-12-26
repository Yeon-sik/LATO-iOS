import 'package:flutter/material.dart';
import 'package:sleep_journal/design/app_spacing.dart';

import 'lato_moon_face.dart';

class LatoRefreshment extends StatelessWidget {
  const LatoRefreshment({
    required this.value,
    required this.onSelected,
    super.key,
  });

  final int? value;
  final ValueChanged<int>? onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final selectionDuration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 160);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.sm,
          children: [
            Semantics(
              header: true,
              child: Text('아침 개운함', style: theme.textTheme.titleMedium),
            ),
            if (value case final score?)
              Text(
                LatoMoonFace.label(score),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.primary,
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = (constraints.maxWidth / 5)
                .clamp(48.0, 84.0)
                .floorToDouble();
            final size = (width * .72).clamp(40.0, 48.0);
            return Wrap(
              alignment: WrapAlignment.spaceBetween,
              runSpacing: AppSpacing.sm,
              children: [
                for (var score = 1; score <= 5; score++)
                  SizedBox(
                    width: width,
                    child: IconButton(
                      key: ValueKey('pilot-refreshment-$score'),
                      tooltip:
                          '아침 개운함 5점 중 $score점 · ${LatoMoonFace.label(score)}',
                      isSelected: value == score,
                      onPressed: onSelected == null
                          ? null
                          : () => onSelected!(score),
                      padding: EdgeInsets.zero,
                      iconSize: size,
                      icon: ExcludeSemantics(
                        child: AnimatedScale(
                          duration: selectionDuration,
                          scale: value == score ? 1.08 : 1,
                          curve: Curves.easeOutCubic,
                          child: LatoMoonFace(
                            score: score,
                            size: size,
                            selected: value == score,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
