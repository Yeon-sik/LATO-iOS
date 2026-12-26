import 'package:flutter/material.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/presentation/sleep_presentation_helpers.dart';

import 'daily_sleep.dart';
import 'lato_layout.dart';

String dailySleepLabel(DailySleep value) {
  if (!value.hasData) return value.hasIncomplete ? '미확인' : '기록 없음';
  if (value.isRange) {
    final lower = formatSleepDuration(
      Duration(minutes: value.minimum.inMinutes),
    );
    final upper = formatSleepDuration(
      Duration(
        minutes: (value.maximum.inMicroseconds / Duration.microsecondsPerMinute)
            .ceil(),
      ),
    );
    return '$lower ~ $upper';
  }
  final total = value.total!;
  final minutes = (total.inMicroseconds / Duration.microsecondsPerMinute)
      .round();
  if (minutes == 0 && total > Duration.zero) return '1분 미만';
  return formatSleepDuration(Duration(minutes: minutes));
}

class DailySleepSummary extends StatelessWidget {
  const DailySleepSummary({
    required this.value,
    this.title = '하루 총수면',
    this.onTap,
    this.showTimeline = false,
    super.key,
  });

  final DailySleep value;
  final String title;
  final VoidCallback? onTap;
  final bool showTimeline;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final secondary = theme.textTheme.bodySmall?.copyWith(
      fontSize: 13,
      color: colors.onSurfaceVariant,
    );
    return LatoGroup(
      children: [
        MergeSemantics(
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: AppSpacing.sm,
                          children: [
                            Text(title, style: theme.textTheme.titleMedium),
                            Text(
                              dailySleepLabel(value),
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: value.hasData
                                    ? colors.primary
                                    : colors.onSurfaceVariant,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text('기기 시각 0시 기준 · 낮잠 포함', style: secondary),
                        if (showTimeline && value.periods.isNotEmpty)
                          _DayStrip(value.periods),
                        if (value.hasUntimedNap)
                          Text('종료 시각이 없는 낮잠은 일지 날짜에 포함했어요.', style: secondary),
                        if (value.isRange)
                          Text(
                            '각성 또는 낮잠 시각이 불분명해 가능한 범위로 표시해요.',
                            style: secondary,
                          ),
                        if (value.hasIncomplete)
                          Text('수면량을 확인할 수 없는 기록은 제외했어요.', style: secondary),
                      ],
                    ),
                  ),
                  if (onTap != null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 19,
                      color: colors.outline,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DayStrip extends StatelessWidget {
  const _DayStrip(this.periods);
  final List<SleepPeriod> periods;

  String _time(Duration offset) =>
      '${offset.inHours}시 ${offset.inMinutes.remainder(60)}분';

  String _clock(Duration offset) =>
      '${offset.inHours.toString().padLeft(2, '0')}:'
      '${offset.inMinutes.remainder(60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Semantics(
      label: periods
          .map((p) => '${_time(p.start)}부터 ${_time(p.end)}까지')
          .join(', '),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.md),
          LayoutBuilder(
            builder: (context, bounds) {
              double x(Duration offset) =>
                  bounds.maxWidth *
                  (offset.inMicroseconds / Duration.microsecondsPerDay);
              return SizedBox(
                key: const ValueKey('daily-sleep-strip'),
                height: 12,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ColoredBox(color: colors.surfaceContainerHigh),
                      for (final period in periods)
                        Positioned(
                          left: x(period.start),
                          width: x(period.end - period.start),
                          top: 0,
                          bottom: 0,
                          child: ColoredBox(color: colors.primary),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final hour in [0, 12, 24])
                Text(
                  '$hour시',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          if (periods.length > 1) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              periods.length <= 3
                  ? periods
                        .map((p) => '${_clock(p.start)}–${_clock(p.end)}')
                        .join('   ·   ')
                  : '수면 구간 ${periods.length}개',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
