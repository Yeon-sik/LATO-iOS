import 'package:flutter/material.dart';
import 'package:health_sleep/health_sleep.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';
import 'package:sleep_journal/presentation/sleep_date_time_field.dart';
import 'package:sleep_journal/presentation/sleep_presentation_helpers.dart';

import 'lato_layout.dart';
import 'sleep_evidence.dart';
import 'sleep_supplement.dart';
import 'sleep_timeline.dart';
import 'sleep_timeline_view.dart';

class SleepSupplementEditor extends StatefulWidget {
  const SleepSupplementEditor({
    required this.date,
    required this.snapshot,
    required this.initial,
    required this.onSave,
    super.key,
  });
  final DateTime date;
  final SleepEvidenceSnapshot snapshot;
  final SleepSupplement initial;
  final Future<void> Function(SleepSupplement) onSave;

  @override
  State<SleepSupplementEditor> createState() => _SleepSupplementEditorState();
}

class _SleepSupplementEditorState extends State<SleepSupplementEditor> {
  late final _times = <SleepAction, DateTime?>{
    SleepAction.melatonin: widget.initial.melatoninTakenAt,
    SleepAction.bed: widget.initial.bedEnteredAt,
    SleepAction.phoneOff: widget.initial.phoneOffAt,
    SleepAction.attempt: widget.initial.attemptSleepAt,
    SleepAction.outOfBed: widget.initial.outOfBedAt,
  };
  late final _dose = TextEditingController(
    text: widget.initial.melatoninMg?.toString(),
  );
  late final _note = TextEditingController(text: widget.initial.note);
  bool _saving = false;
  bool _changed = false;
  String? _error;

  @override
  void dispose() {
    _dose.dispose();
    _note.dispose();
    super.dispose();
  }

  void _setTime(SleepAction action, DateTime? time) => setState(() {
    _changed = true;
    _error = null;
    _times[action] = time;
    if (action == SleepAction.melatonin && time == null) _dose.clear();
  });

  DateTime? get _sleepStart {
    final day = widget.snapshot.day(widget.date);
    final source = day.representative ?? day.partialDiary;
    return source?.episode?.episode.sleepStart ??
        source?.diary?.bedEnteredAt ??
        source?.diary?.attemptSleepAt;
  }

  Future<void> _pick(SleepAction action) async {
    FocusScope.of(context).unfocus();
    final day = widget.date;
    final now = DateTime.now();
    final morning = action == SleepAction.outOfBed;
    final watch = widget.snapshot.day(day).representative?.episode?.episode;
    final reference = morning ? watch?.sleepEnd : _sleepStart;
    final tonight =
        suggestedWakeDateForRecordTime(now) == day &&
        watch == null &&
        (morning || now.hour >= 18 || now.hour < 6);
    final initial =
        _times[action] ??
        reference?.toLocal() ??
        (tonight
            ? now
            : DateTime(
                day.year,
                day.month,
                day.day - (morning ? 0 : 1),
                morning ? 7 : 22,
              ));
    final chosen = await pickSleepDateTime(context, initial: initial);
    if (mounted && chosen != null) _setTime(action, chosen);
  }

  SleepSupplement _observations({double? dose, String? note}) =>
      SleepSupplement(
        melatoninTakenAt: _times[SleepAction.melatonin],
        melatoninMg: dose,
        bedEnteredAt: _times[SleepAction.bed],
        phoneOffAt: _times[SleepAction.phoneOff],
        attemptSleepAt: _times[SleepAction.attempt],
        outOfBedAt: _times[SleepAction.outOfBed],
        note: note,
      );

  SleepSupplement _value() {
    final dose = _dose.text.trim().replaceAll(',', '.');
    final mg = dose.isEmpty ? null : double.tryParse(dose);
    if (dose.isNotEmpty && mg == null) {
      throw const FormatException('용량을 숫자로 입력하거나 비워 주세요.');
    }
    final now = DateTime.now();
    if (_times.values.nonNulls.any((time) => time.isAfter(now))) {
      throw const FormatException('아직 지나지 않은 시각이 있어요. 날짜와 시각을 확인해 주세요.');
    }
    final day = widget.date;
    // A long sleep can begin several dates before its stored wake date.
    // Retain the existing preparation window relative to the actual start.
    final start = _sleepStart?.toLocal();
    final anchor = start != null && start.isBefore(day) ? start : day;
    final earliest = DateTime(anchor.year, anchor.month, anchor.day - 1);
    for (final entry in _times.entries) {
      if (entry.value == null) continue;
      final date = localSleepDate(entry.value!);
      if (date.isAfter(day) ||
          date.isBefore(earliest) ||
          (entry.key == SleepAction.outOfBed && date != day)) {
        throw FormatException(
          '${entry.key.label} 시각의 날짜를 확인해 주세요. 이 기록은 ${formatSleepDate(day)} 기상일에 해당해요.',
        );
      }
    }
    final note = _note.text.trim();
    return _observations(dose: mg, note: note.isEmpty ? null : note);
  }

  Future<void> _save() async {
    if (_saving) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final value = _value();
      value.validate();
      await widget.onSave(value);
      if (mounted) Navigator.pop(context, true);
    } on FormatException catch (error) {
      if (mounted) setState(() => _error = error.message);
    } catch (_) {
      if (mounted) setState(() => _error = '저장하지 못했어요. 잠시 후 다시 시도해 주세요.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _textChanged(String _) {
    if (!_changed || _error != null) {
      setState(() {
        _changed = true;
        _error = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final date = widget.date;
    final day = widget.snapshot.day(date);
    final now = DateTime.now();
    final canUseNow =
        date == suggestedWakeDateForRecordTime(now) ||
        (date == localSleepDate(now) && day.representative != null);
    final timeline = SleepTimeline.forNight(
      day,
      _observations(),
      feelings: widget.snapshot.records.day(date).feelings,
    );
    return PopScope<bool>(
      canPop: !_saving && !_changed,
      onPopInvokedWithResult: (popped, _) async {
        if (popped || _saving || !_changed) return;
        final discard = await showDialog<bool>(
          context: context,
          builder: (dialog) => AlertDialog(
            title: const Text('변경한 내용을 버릴까요?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialog),
                child: const Text('계속 쓰기'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialog, true),
                child: const Text('버리기'),
              ),
            ],
          ),
        );
        if (discard == true && context.mounted) Navigator.pop(context, false);
      },
      child: LatoScaffold(
        title: '추가 정보',
        navigation: _saveBar(context),
        body: AbsorbPointer(
          absorbing: _saving,
          child: LatoList(
            children: [
              Semantics(
                header: true,
                child: Wrap(
                  spacing: AppSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      formatSleepDate(date),
                      style: theme.textTheme.titleLarge,
                    ),
                    Text(
                      '기상일 기준',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                day.representative?.episode != null
                    ? '워치 기록에 원하는 항목만 더하세요.'
                    : '한 항목만 남겨도 저장할 수 있어요.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SleepTimelineView(
                timeline: timeline,
                day: day,
                onEdit: _pick,
                onClear: (action) => _setTime(action, null),
                onNow: canUseNow
                    ? (action) => _setTime(action, DateTime.now())
                    : null,
                doseField: TextField(
                  key: const ValueKey('supplement-dose'),
                  controller: _dose,
                  onChanged: _textChanged,
                  textInputAction: TextInputAction.done,
                  scrollPadding: const EdgeInsets.only(bottom: 96),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    labelText: '용량 (mg) · 선택',
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              LatoGroup(
                children: [
                  TextField(
                    key: const ValueKey('supplement-note'),
                    controller: _note,
                    onChanged: _textChanged,
                    minLines: 2,
                    maxLines: 4,
                    scrollPadding: const EdgeInsets.only(bottom: 96),
                    decoration: InputDecoration(
                      labelText: '메모 · 선택',
                      labelStyle: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      contentPadding: const EdgeInsets.all(AppSpacing.lg),
                      alignLabelWithHint: true,
                      border: InputBorder.none,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _saveBar(BuildContext context) {
    final theme = Theme.of(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: Material(
        color: theme.scaffoldBackgroundColor,
        child: SafeArea(
          top: false,
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.page,
                  vertical: AppSpacing.sm,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_error case final error?)
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                          child: Semantics(
                            liveRegion: true,
                            child: Text(
                              error,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.error,
                              ),
                            ),
                          ),
                        ),
                      ),
                    JournalButton(
                      key: const ValueKey('save-supplement'),
                      kind: JournalButtonKind.primary,
                      label: _saving ? '저장 중…' : '저장',
                      busy: _saving,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(48, 50),
                      ),
                      onPressed: _changed && !_saving ? _save : null,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
