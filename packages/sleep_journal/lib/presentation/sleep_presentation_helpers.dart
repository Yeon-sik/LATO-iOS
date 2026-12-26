import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../design/app_components.dart';
import '../design/app_spacing.dart';

String formatSleepDate(DateTime date) =>
    DateFormat('yyyy년 M월 d일 (E)', 'ko').format(date);

String formatSleepTime(DateTime? dateTime) => dateTime == null
    ? '기록 없음'
    : DateFormat('M월 d일 a h:mm', 'ko').format(dateTime);

String formatSleepDuration(Duration? duration) {
  if (duration == null) return '계산할 수 없음';
  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  if (hours == 0) return '$minutes분';
  return minutes == 0 ? '$hours시간' : '$hours시간 $minutes분';
}

class SleepMetricCard extends StatelessWidget {
  const SleepMetricCard({required this.label, required this.value, super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return AppSurface(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          SleepMetricValue(value: value),
        ],
      ),
    );
  }
}

/// Uses the same primary text color, metric size, and tabular digits as the
/// original sleep metric cards, including when a metric appears in history.
class SleepMetricValue extends StatelessWidget {
  const SleepMetricValue({required this.value, super.key});

  final String value;

  @override
  Widget build(BuildContext context) => Text(
    value,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: Theme.of(context).textTheme.titleLarge?.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
  );
}
