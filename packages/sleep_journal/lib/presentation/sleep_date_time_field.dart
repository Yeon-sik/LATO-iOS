import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../design/app_spacing.dart';
import '../design/journal_button.dart';

class SleepDateTimeField extends StatelessWidget {
  const SleepDateTimeField({
    required this.label,
    required this.value,
    required this.defaultDate,
    required this.onChanged,
    this.allowClear = true,
    super.key,
  });

  final String label;
  final DateTime? value;
  final DateTime defaultDate;
  final ValueChanged<DateTime?> onChanged;
  final bool allowClear;

  @override
  Widget build(BuildContext context) {
    final dateLabel = value == null
        ? '선택 안 함'
        : DateFormat('M월 d일 (E) a h:mm', 'ko').format(value!);

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.sm,
          AppSpacing.sm,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    dateLabel,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
            JournalButton.icon(
              label: '날짜와 시각 선택',
              onPressed: () => _pickDateTime(context),
              icon: const Icon(Icons.edit_calendar_outlined, size: 19),
            ),
            JournalButton.icon(
              label: '현재 시각',
              onPressed: () => onChanged(DateTime.now()),
              icon: const Icon(Icons.schedule, size: 19),
            ),
            if (value != null && allowClear)
              JournalButton.icon(
                label: '기록 지우기',
                onPressed: () => onChanged(null),
                icon: const Icon(Icons.close, size: 19),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDateTime(BuildContext context) async {
    final selected = await pickSleepDateTime(
      context,
      initial: value ?? defaultDate,
    );
    if (selected != null) onChanged(selected);
  }
}

/// Shared by precise fields and the compact lifecycle time rows.
Future<DateTime?> pickSleepDateTime(
  BuildContext context, {
  required DateTime initial,
}) async {
  final date = await pickSleepDate(context, initial: initial);
  if (date == null || !context.mounted) return null;

  if (JournalButtonTheme.maybeOf(context) != null) {
    return _pickWithJournalButtons(
      context,
      initial: DateTime(
        date.year,
        date.month,
        date.day,
        initial.hour,
        initial.minute,
      ),
      mode: CupertinoDatePickerMode.time,
    );
  }
  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(initial),
  );
  if (time == null || !context.mounted) return null;
  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}

Future<DateTime?> pickSleepDate(
  BuildContext context, {
  required DateTime initial,
}) {
  final initialDate = DateUtils.dateOnly(initial);
  final firstDate = DateTime(1900);
  final lastDate = DateUtils.dateOnly(
    DateTime.now().add(const Duration(days: 3650)),
  );
  if (JournalButtonTheme.maybeOf(context) == null) {
    return showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
  }
  return _pickWithJournalButtons(
    context,
    initial: initialDate,
    mode: CupertinoDatePickerMode.date,
    firstDate: firstDate,
    lastDate: lastDate,
  );
}

Future<DateTime?> _pickWithJournalButtons(
  BuildContext context, {
  required DateTime initial,
  required CupertinoDatePickerMode mode,
  DateTime? firstDate,
  DateTime? lastDate,
}) {
  var selected = initial;
  return showDialog<DateTime>(
    context: context,
    builder: (dialog) {
      final strings = MaterialLocalizations.of(dialog);
      return AlertDialog(
        title: Text(
          mode == CupertinoDatePickerMode.date
              ? strings.datePickerHelpText
              : strings.timePickerDialHelpText,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        content: SizedBox(
          width: 320,
          height: 180,
          child: CupertinoDatePicker(
            mode: mode,
            initialDateTime: initial,
            minimumDate: firstDate,
            maximumDate: lastDate,
            use24hFormat: MediaQuery.alwaysUse24HourFormatOf(dialog),
            onDateTimeChanged: (value) => selected = value,
          ),
        ),
        actions: [
          JournalButton(
            label: strings.cancelButtonLabel,
            onPressed: () => Navigator.pop(dialog),
          ),
          JournalButton(
            kind: JournalButtonKind.primary,
            label: strings.okButtonLabel,
            onPressed: () => Navigator.pop(dialog, selected),
          ),
        ],
      );
    },
  );
}
