part of 'sleep_plan_screen.dart';

class SleepPlanEditor extends StatefulWidget {
  const SleepPlanEditor({
    required this.plan,
    required this.store,
    required this.evidence,
    super.key,
  });
  final SleepPlan? plan;
  final SleepPlanStore store;
  final SleepEvidenceController evidence;

  @override
  State<SleepPlanEditor> createState() => _SleepPlanEditorState();
}

class _SleepPlanEditorState extends State<SleepPlanEditor> {
  late String _hours = widget.plan == null
      ? ''
      : '${widget.plan!.goalMinutes ~/ 60}';
  late String _minutes = widget.plan == null
      ? ''
      : '${widget.plan!.goalMinutes % 60}';
  late String _latency = widget.plan?.sleepLatencyMinutes?.toString() ?? '';
  late String _awake = widget.plan?.awakeMinutes?.toString() ?? '';
  late int? _wake = widget.plan?.wakeMinuteOfDay;
  late final _routines = [...?widget.plan?.routines];
  bool _dirty = false;
  bool _saving = false;
  bool _confirmingExit = false;
  String? _error;

  int? _nonnegative(String value, int limit) {
    final number = int.tryParse(value.isEmpty ? '0' : value);
    return number != null && number >= 0 && number <= limit ? number : null;
  }

  SleepPlan? get _candidate {
    final hours = _nonnegative(_hours, 23);
    final minutes = _nonnegative(_minutes, 59);
    if (hours == null || minutes == null || _wake == null) return null;
    final total = hours * 60 + minutes;
    final latency = _latency.isEmpty ? null : _nonnegative(_latency, 1439);
    final awake = _awake.isEmpty ? null : _nonnegative(_awake, 1439);
    if (total <= 0 ||
        (_latency.isNotEmpty && latency == null) ||
        (_awake.isNotEmpty && awake == null)) {
      return null;
    }
    return SleepPlan(
      goalMinutes: total,
      wakeMinuteOfDay: _wake!,
      sleepLatencyMinutes: latency,
      awakeMinutes: awake,
      routines: _routines,
    );
  }

  void _change(VoidCallback update) => setState(() {
    update();
    _dirty = true;
    _error = null;
  });

  Future<void> _save() async {
    if (_saving) return;
    final plan = _candidate;
    if (plan == null) {
      setState(
        () => _error = '목표 시간을 1분~23시간 59분으로 입력하고 기상 시각을 선택해 주세요. 예상 시간은 0~1439분 사이로 입력할 수 있어요.',
      );
      return;
    }
    if (plan.goalMinutes +
            (plan.sleepLatencyMinutes ?? 0) +
            (plan.awakeMinutes ?? 0) >=
        SleepPlan.minutesPerDay) {
      setState(() => _error = '목표 수면량과 입력한 예상 시간의 합을 24시간 미만으로 정해 주세요.');
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.store.save(plan);
      if (mounted) Navigator.of(context).pop(plan);
    } catch (_) {
      if (mounted) setState(() => _error = '계획을 저장하지 못했어요. 다시 시도해 주세요.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _discard() async {
    if (_saving || _confirmingExit) return;
    _confirmingExit = true;
    final leave = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('계획 변경을 취소할까요?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('계속 편집'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('변경 취소'),
          ),
        ],
      ),
    );
    _confirmingExit = false;
    if (mounted && leave == true) Navigator.of(context).pop();
  }

  Future<void> _editRoutine({int? index}) async {
    final selected = index == null ? null : _routines[index];
    final item = await showModalBottomSheet<SleepRoutineItem>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _RoutineForm(item: selected),
    );
    if (!mounted || item == null) return;
    _change(() {
      if (index == null) {
        _routines.add(item);
      } else {
        _routines[index] = item;
      }
    });
  }

  @override
  Widget build(BuildContext context) => PopScope<SleepPlan>(
    canPop: !_dirty && !_saving,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) _discard();
    },
    child: AppGlassScaffold(
      appBar: const AppGlassAppBar(title: Text('수면 계획 편집')),
      body: _PlanPage(
        children: [
          const AppSectionHeader('목표와 기상'),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _number(
                  '목표 시간',
                  _hours,
                  (input) => _hours = input,
                  digits: 2,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _number(
                  '목표 분',
                  _minutes,
                  (input) => _minutes = input,
                  digits: 2,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          JournalButton(
            label: _wake == null
                ? '목표 기상 시각 선택'
                : '목표 기상 ${formatPlanClock(_wake!)}',
            icon: const Icon(Icons.schedule),
            onPressed: _saving
                ? null
                : () async {
                    final minute = await _pickClock(context, _wake);
                    if (mounted && minute != null) {
                      _change(() => _wake = minute);
                    }
                  },
          ),
          const SizedBox(height: AppSpacing.xxl),
          const AppSectionHeader('예상 소요 시간'),
          const Text('비워 두면 최근 14일 중 유효 일지 4일 이상일 때 평균을 사용해요.'),
          const SizedBox(height: AppSpacing.md),
          _number('잠드는 데 걸리는 시간(분)', _latency, (input) => _latency = input),
          const SizedBox(height: AppSpacing.md),
          _number('중간에 깨어 있는 시간(분)', _awake, (input) => _awake = input),
          if (_candidate case final valid?) ...[
            const SizedBox(height: AppSpacing.md),
            ListenableBuilder(
              listenable: widget.evidence,
              builder: (context, _) => _PlanScheduleSummary(
                plan: valid,
                schedule: _upcomingSchedule(
                  valid,
                  DateTime.now(),
                  widget.evidence,
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.xxl),
          const AppSectionHeader('취침 준비 루틴'),
          for (final (index, item) in _routines.indexed)
            Row(
              key: ValueKey(item.id),
              children: [
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      alignment: Alignment.centerLeft,
                      minimumSize: const Size(0, 48),
                    ),
                    onPressed: _saving
                        ? null
                        : () => _editRoutine(index: index),
                    child: Text(
                      item.minuteOfDay == null
                          ? item.title
                          : '${formatPlanClock(item.minuteOfDay!)}  ${item.title}',
                    ),
                  ),
                ),
                IconButton(
                  tooltip: '${item.title} 루틴에서 빼기',
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: _saving
                      ? null
                      : () => _change(() => _routines.removeAt(index)),
                ),
              ],
            ),
          JournalButton(
            label: '루틴 항목 추가',
            icon: const Icon(Icons.add),
            onPressed: _saving ? null : _editRoutine,
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (_error case final message?) ...[
            Semantics(
              liveRegion: true,
              child: Text(
                message,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          JournalButton(
            label: '계획 저장',
            kind: JournalButtonKind.primary,
            busy: _saving,
            onPressed: _saving ? null : _save,
          ),
        ],
      ),
    ),
  );

  Widget _number(
    String label,
    String value,
    ValueChanged<String> set, {
    int digits = 4,
  }) => TextFormField(
    initialValue: value,
    enabled: !_saving,
    keyboardType: TextInputType.number,
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(digits),
    ],
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    ),
    onChanged: (input) => _change(() => set(input)),
  );
}

class _RoutineForm extends StatefulWidget {
  const _RoutineForm({this.item});
  final SleepRoutineItem? item;

  @override
  State<_RoutineForm> createState() => _RoutineFormState();
}

class _RoutineFormState extends State<_RoutineForm> {
  late String _title = widget.item?.title ?? '';
  late int? _minute = widget.item?.minuteOfDay;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: _PlanPage(
      shrinkWrap: true,
      children: [
        AppSectionHeader(widget.item == null ? '루틴 항목 추가' : '루틴 항목 편집'),
        TextFormField(
          initialValue: _title,
          textCapitalization: TextCapitalization.sentences,
          inputFormatters: [LengthLimitingTextInputFormatter(70)],
          decoration: const InputDecoration(
            labelText: '할 일',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) => setState(() => _title = value),
        ),
        const SizedBox(height: AppSpacing.sm),
        JournalButton(
          label: _minute == null
              ? '준비 시각 선택(선택 사항)'
              : '준비 시각 ${formatPlanClock(_minute!)}',
          onPressed: () async {
            final minute = await _pickClock(context, _minute);
            if (mounted && minute != null) setState(() => _minute = minute);
          },
        ),
        if (_minute != null)
          TextButton(
            onPressed: () => setState(() => _minute = null),
            child: const Text('준비 시각 지우기'),
          ),
        const SizedBox(height: AppSpacing.md),
        JournalButton(
          label: widget.item == null ? '루틴에 추가' : '루틴에 적용',
          kind: JournalButtonKind.primary,
          onPressed: _title.trim().isEmpty
              ? null
              : () => Navigator.of(context).pop(
                  SleepRoutineItem(
                    id: widget.item?.id ?? PilotDailyStore.newId(),
                    title: _title.trim(),
                    minuteOfDay: _minute,
                  ),
                ),
        ),
      ],
    ),
  );
}

Future<int?> _pickClock(BuildContext context, int? minute) async {
  final result = await showTimePicker(
    context: context,
    initialTime: minute == null
        ? TimeOfDay.now()
        : TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
      child: child!,
    ),
  );
  return result == null ? null : result.hour * 60 + result.minute;
}
