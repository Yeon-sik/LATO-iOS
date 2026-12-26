import 'package:flutter/material.dart';

import '../design/app_components.dart';
import '../design/app_spacing.dart';
import 'sleep_date_time_field.dart';
import 'sleep_presentation_helpers.dart';

class SleepPlannedWakeDateField extends StatelessWidget {
  const SleepPlannedWakeDateField({
    required this.date,
    required this.isManual,
    required this.onChanged,
    super.key,
  });

  final DateTime date;
  final bool isManual;
  final ValueChanged<DateTime?> onChanged;

  @override
  Widget build(BuildContext context) => AppSurface(
    padding: const EdgeInsets.all(AppSpacing.md),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('목표 기상 날짜', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: AppSpacing.xs),
        Text(formatSleepDate(date)),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            AppChoiceChip(
              label: '자동 계산',
              selected: !isManual,
              onSelected: (_) => onChanged(null),
            ),
            AppChoiceChip(
              label: '날짜 직접 지정',
              selected: isManual,
              onSelected: (_) => _pickDate(context),
            ),
          ],
        ),
      ],
    ),
  );

  Future<void> _pickDate(BuildContext context) async {
    final selected = await pickSleepDate(context, initial: date);
    if (selected != null && context.mounted) onChanged(selected);
  }
}
