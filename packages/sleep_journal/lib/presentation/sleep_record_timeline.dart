import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../design/journal_button.dart';

/// One action per observation. Missing observations never block later ones.
class SleepRecordStep extends StatelessWidget {
  const SleepRecordStep({
    required this.id,
    required this.label,
    required this.timeLabel,
    required this.icon,
    required this.value,
    required this.onRecord,
    required this.onEdit,
    required this.onClear,
    this.first = false,
    this.last = false,
    this.next = false,
    this.recordCurrentTime = true,
    this.detail,
    this.copyAction,
    super.key,
  });

  final String id;
  final String label;
  final String timeLabel;
  final IconData icon;
  final DateTime? value;
  final VoidCallback onRecord;
  final VoidCallback onEdit;
  final VoidCallback onClear;
  final bool first;
  final bool last;
  final bool next;
  final bool recordCurrentTime;
  final Widget? detail;
  final Widget? copyAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final recorded = value != null;
    final actionLabel = recorded
        ? '$timeLabel 수정'
        : recordCurrentTime
        ? '$label 지금 기록'
        : '$timeLabel 선택';
    final time = recorded ? DateFormat('HH:mm').format(value!) : '— : —';
    final date = recorded ? DateFormat('M.d').format(value!) : null;
    final recordAction = recorded ? onEdit : onRecord;
    return Stack(
      children: [
        Positioned(
          left: 31,
          top: first ? 40 : 0,
          bottom: last ? null : 0,
          height: last ? 40 : null,
          width: 2,
          child: ColoredBox(color: scheme.outlineVariant),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox.square(
                dimension: 64,
                child: JournalButton.icon(
                  key: ValueKey('sleep-record-$id'),
                  label: actionLabel,
                  onPressed: recordAction,
                  selected: recorded,
                  emphasized: next && !recorded,
                  icon: Icon(recorded ? Icons.check : icon),
                  fallback: IconButton(
                    tooltip: actionLabel,
                    onPressed: recordAction,
                    style: IconButton.styleFrom(
                      shape: const CircleBorder(),
                      backgroundColor: recorded
                          ? scheme.primaryContainer
                          : scheme.surface,
                      foregroundColor: recorded
                          ? scheme.onPrimaryContainer
                          : next
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                      side: BorderSide(
                        color: recorded || next
                            ? scheme.primary
                            : scheme.outline,
                        width: next ? 2 : 1,
                      ),
                    ),
                    icon: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(icon, size: 28),
                        if (recorded)
                          Positioned(
                            right: -12,
                            bottom: -10,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Icon(
                                  Icons.check,
                                  size: 12,
                                  color: scheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: theme.textTheme.titleSmall),
                    Row(
                      children: [
                        Expanded(
                          child: JournalButton(
                            key: ValueKey('sleep-time-edit-$timeLabel'),
                            label: time,
                            subtitle: date,
                            accessibilityLabel:
                                '$timeLabel, ${date ?? '미기록'}, $time',
                            onPressed: onEdit,
                            icon: const Icon(Icons.edit_outlined),
                            fallback: Semantics(
                              label: timeLabel,
                              child: TextButton(
                                onPressed: onEdit,
                                style: TextButton.styleFrom(
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.zero,
                                  minimumSize: const Size(48, 48),
                                  foregroundColor: recorded
                                      ? scheme.onSurface
                                      : scheme.onSurfaceVariant,
                                ),
                                child: Wrap(
                                  spacing: 8,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      time,
                                      style: theme.textTheme.titleLarge,
                                    ),
                                    const Icon(Icons.edit_outlined, size: 16),
                                    if (date != null)
                                      Text(
                                        date,
                                        style: theme.textTheme.bodySmall,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (recorded)
                          JournalButton.icon(
                            label: '$timeLabel 지우기',
                            onPressed: onClear,
                            icon: const Icon(Icons.close, size: 18),
                          ),
                        ?copyAction,
                      ],
                    ),
                    ?detail,
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
