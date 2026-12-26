import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../design/app_components.dart';
import '../design/app_spacing.dart';
import '../design/journal_button.dart';

import 'package:health_sleep/domain/sleep_awakening.dart';
import 'package:health_sleep/domain/sleep_session.dart';

import 'sleep_date_time_field.dart';

class SleepAwakeningsEditor extends StatelessWidget {
  const SleepAwakeningsEditor({
    required this.awakenings,
    required this.defaultDate,
    required this.onChanged,
    this.showGuidance = true,
    this.allowRecordNow = false,
    super.key,
  });

  final List<SleepAwakening> awakenings;
  final DateTime defaultDate;
  final ValueChanged<List<SleepAwakening>> onChanged;
  final bool showGuidance;
  final bool allowRecordNow;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showGuidance)
          Text(
            '각성마다 다시 잠드는 데 걸린 시간을 입력해요. 깬 시각은 알면 기록해 주세요.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        for (var index = 0; index < awakenings.length; index++) ...[
          const SizedBox(height: AppSpacing.sm),
          _SleepAwakeningRow(
            key: ValueKey(index),
            index: index,
            entry: awakenings[index],
            defaultDate: defaultDate,
            onChanged: (entry) => _replace(index, entry),
            onRemove: () => _remove(context, index),
          ),
        ],
        const SizedBox(height: AppSpacing.sm),
        JournalButton(
          kind: JournalButtonKind.outlined,
          onPressed: () => onChanged([...awakenings, const SleepAwakening()]),
          icon: const Icon(Icons.add),
          label: '중간 각성 추가',
        ),
        if (allowRecordNow)
          JournalButton(
            key: const ValueKey('sleep-awakening-now'),
            onPressed: () => onChanged([
              ...awakenings,
              SleepAwakening(wokeAt: DateTime.now()),
            ]),
            icon: const Icon(Icons.schedule),
            label: '지금 깼어요',
          ),
      ],
    );
  }

  void _replace(int index, SleepAwakening entry) {
    final updated = [...awakenings];
    updated[index] = entry;
    onChanged(updated);
  }

  Future<void> _remove(BuildContext context, int index) async {
    final entry = awakenings[index];
    if (!entry.isEmpty) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('${index + 1}번째 중간 각성을 지울까요?'),
          actions: [
            JournalButton(
              onPressed: () => Navigator.pop(context, false),
              label: '취소',
            ),
            JournalButton(
              kind: JournalButtonKind.primary,
              destructive: true,
              onPressed: () => Navigator.pop(context, true),
              label: '삭제',
            ),
          ],
        ),
      );
      if (confirmed != true || !context.mounted) return;
    }
    final updated = [...awakenings]..removeAt(index);
    onChanged(updated);
  }
}

class _SleepAwakeningRow extends StatefulWidget {
  const _SleepAwakeningRow({
    required this.index,
    required this.entry,
    required this.defaultDate,
    required this.onChanged,
    required this.onRemove,
    super.key,
  });

  final int index;
  final SleepAwakening entry;
  final DateTime defaultDate;
  final ValueChanged<SleepAwakening> onChanged;
  final VoidCallback onRemove;

  @override
  State<_SleepAwakeningRow> createState() => _SleepAwakeningRowState();
}

class _SleepAwakeningRowState extends State<_SleepAwakeningRow> {
  static const _presets = [5, 10, 15, 20];
  late final TextEditingController _minutesController;
  late bool _custom;

  @override
  void initState() {
    super.initState();
    final minutes = widget.entry.returnToSleepDuration?.inMinutes;
    _minutesController = TextEditingController(text: minutes?.toString() ?? '');
    _custom = minutes != null && !_presets.contains(minutes);
  }

  @override
  void didUpdateWidget(_SleepAwakeningRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    final minutes = widget.entry.returnToSleepDuration?.inMinutes;
    if (int.tryParse(_minutesController.text) != minutes) {
      _minutesController.text = minutes?.toString() ?? '';
      _custom = minutes != null && !_presets.contains(minutes);
    }
  }

  @override
  void dispose() {
    _minutesController.dispose();
    super.dispose();
  }

  void _setMinutes(int? minutes) => widget.onChanged(
    SleepAwakening(
      wokeAt: widget.entry.wokeAt,
      sleepLatencyMinutes: minutes,
      reason: widget.entry.reason,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final entry = widget.entry;
    final index = widget.index;
    final minutes = entry.returnToSleepDuration?.inMinutes;
    return AppSurface(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.sm),
                  child: Text(
                    '${index + 1}번째 중간 각성',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ),
              JournalButton.icon(
                label: '${index + 1}번째 중간 각성 삭제',
                destructive: true,
                onPressed: widget.onRemove,
                icon: const Icon(Icons.delete_outline, size: 20),
              ),
            ],
          ),
          SleepDateTimeField(
            label: '깬 시각',
            value: entry.wokeAt,
            defaultDate: widget.defaultDate,
            onChanged: (value) => widget.onChanged(
              SleepAwakening(
                wokeAt: value,
                fellAsleepAt: entry.fellAsleepAt,
                sleepLatencyMinutes: entry.sleepLatencyMinutes,
                reason: entry.reason,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '다시 잠드는 데 걸린 시간',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    for (final preset in _presets)
                      AppChoiceChip(
                        label: '$preset분',
                        selected: !_custom && minutes == preset,
                        onSelected: (selected) {
                          setState(() => _custom = false);
                          _setMinutes(selected ? preset : null);
                        },
                      ),
                    AppChoiceChip(
                      label: '직접 입력',
                      selected: _custom,
                      onSelected: (selected) =>
                          setState(() => _custom = selected),
                    ),
                  ],
                ),
                if (_custom)
                  TextField(
                    controller: _minutesController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(5),
                    ],
                    decoration: const InputDecoration(
                      labelText: '다시 잠드는 데 걸린 시간 (분)',
                    ),
                    onChanged: (value) => _setMinutes(int.tryParse(value)),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('깬 이유 (선택)', style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    for (final reason in FirstMorningWakeReasons.labels.entries)
                      AppChoiceChip(
                        label: reason.value,
                        selected: entry.reason == reason.key,
                        onSelected: (selected) => widget.onChanged(
                          SleepAwakening(
                            wokeAt: entry.wokeAt,
                            fellAsleepAt: entry.fellAsleepAt,
                            sleepLatencyMinutes: entry.sleepLatencyMinutes,
                            reason: selected ? reason.key : null,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
