part of 'sleep_entry_screen.dart';

typedef _TimedStep = ({
  DateTime? time,
  SleepRecordStep Function(bool first, bool last) build,
});

extension _SleepEntryTimeline on _SleepEntryScreenState {
  List<Widget> _recordTimeline() {
    final steps = [
      _recordTime(
        id: 'melatonin',
        label: '멜라토닌',
        timeLabel: '멜라토닌 복용 시각',
        icon: Icons.medication_outlined,
        value: _melatoninTakenAt,
        // Optional input: the first circle never claims to be the next step.
        onChanged: (value) => _change(() {
          _melatoninTakenAt = value;
          if (value == null) _melatoninController.clear();
        }),
        detail: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ..._issuesFor({SleepDraftInput.melatonin}),
            if (_melatoninTakenAt != null)
              _numberField(_melatoninController, '용량 (mg)', decimal: true),
          ],
        ),
      ),
      _recordTime(
        id: 'bed',
        label: '침대에 들어옴',
        timeLabel: '침대에 들어간 시각',
        icon: Icons.bed_outlined,
        value: _bedEnteredAt,
        next: _stage == SleepEntryStage.notStarted,
        onChanged: (value) => _change(() => _bedEnteredAt = value),
      ),
      _recordTime(
        id: 'attempt',
        label: '잠을 청함',
        timeLabel: '잠을 청한 시각',
        icon: Icons.bedtime_outlined,
        value: _attemptSleepAt,
        next: _stage == SleepEntryStage.inBed,
        onChanged: (value) => _change(() => _attemptSleepAt = value),
        copyAction: _bedEnteredAt != null && _attemptSleepAt == null
            ? JournalButton.icon(
                key: const ValueKey('sleep-attempt-copy-bed'),
                label: '침대에 들어간 시각 복사',
                onPressed: () => _change(() => _attemptSleepAt = _bedEnteredAt),
                icon: const Icon(Icons.copy_outlined, size: 18),
              )
            : null,
      ),
      _recordTime(
        id: 'wake',
        label: '최종 기상',
        timeLabel: '최종 기상 시각',
        icon: Icons.wb_sunny_outlined,
        value: _finalWakeAt,
        morning: true,
        next: _stage == SleepEntryStage.inProgress,
        onChanged: (value) => _change(() => _finalWakeAt = value),
      ),
      _recordTime(
        id: 'out-of-bed',
        label: '침대에서 나옴',
        timeLabel: '침대에서 나온 시각',
        icon: Icons.directions_walk_outlined,
        value: _outOfBedAt,
        morning: true,
        next: _finalWakeAt != null && _outOfBedAt == null,
        onChanged: (value) => _change(() => _outOfBedAt = value),
        copyAction: _finalWakeAt != null && _outOfBedAt == null
            ? JournalButton.icon(
                key: const ValueKey('sleep-out-of-bed-copy-wake'),
                label: '최종 기상 시각 복사',
                onPressed: () => _change(() => _outOfBedAt = _finalWakeAt),
                icon: const Icon(Icons.copy_outlined, size: 18),
              )
            : null,
      ),
    ];
    final ordered = widget.chronologicalSteps
        ? sleepTimelineOrder(steps, (step) => step.time)
        : steps;
    return [
      for (final (index, step) in ordered.indexed)
        step.build(index == 0, index == ordered.length - 1),
    ];
  }

  _TimedStep _recordTime({
    required String id,
    required String label,
    required String timeLabel,
    required IconData icon,
    required DateTime? value,
    required ValueChanged<DateTime?> onChanged,
    bool next = false,
    bool morning = false,
    Widget? detail,
    Widget? copyAction,
  }) {
    final day = _sleepDate;
    final pastEntry =
        (widget.initialSleepDate != null ||
            widget.quickActionBuilder != null) &&
        day.isBefore(localSleepDate(DateTime.now()));
    Future<void> pickTime() async {
      final now = DateTime.now();
      final initial = pastEntry
          ? DateTime(
              day.year,
              day.month,
              day.day - (morning ? 0 : 1),
              now.hour,
              now.minute,
            )
          : now;
      final selected = await pickSleepDateTime(
        context,
        initial: value ?? initial,
      );
      if (selected != null && mounted) onChanged(selected);
    }

    return (
      time: value,
      build: (first, last) => SleepRecordStep(
        key: ValueKey('timeline-$id'),
        id: id,
        label: label,
        timeLabel: timeLabel,
        icon: icon,
        value: value,
        first: first,
        last: last,
        next: next,
        recordCurrentTime: !pastEntry,
        detail: detail,
        copyAction: copyAction,
        onRecord: pastEntry ? pickTime : () => onChanged(DateTime.now()),
        onEdit: pickTime,
        onClear: () => onChanged(null),
      ),
    );
  }

  List<Widget> _latencyFields() => [
    _title('잠드는 데 걸린 시간'),
    ..._issuesFor({SleepDraftInput.latency}),
    _choices<int>(
      const {
        5: '5분 이내',
        10: '10분',
        20: '20분',
        30: '30분',
        45: '45분',
        60: '60분+',
      },
      _latencyCustom ? null : _sleepLatencyMinutes,
      (value) => _change(() {
        _latencyCustom = false;
        _sleepLatencyMinutes = value;
      }),
    ),
    const SizedBox(height: AppSpacing.xs),
    Align(
      alignment: Alignment.centerLeft,
      child: AppChoiceChip(
        label: '직접 입력',
        selected: _latencyCustom,
        onSelected: (selected) => _change(() {
          _latencyCustom = selected;
          if (!selected) _sleepLatencyMinutes = null;
        }),
      ),
    ),
    if (_latencyCustom) _numberField(_latencyController, '잠드는 데 걸린 시간 (분)'),
  ];
}
