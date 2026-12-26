import 'package:flutter/material.dart';
import 'package:health_sleep/health_sleep.dart';
import 'package:sleep_journal/design/app_components.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';
import 'package:sleep_journal/presentation/sleep_presentation_helpers.dart';

import 'daily_sleep_view.dart';
import 'journal.dart';
import 'lato_layout.dart';
import 'lato_symbol.dart';
import 'pilot_daily_panel.dart';
import 'pilot_week.dart';
import 'pilot_week_notes.dart';
import 'sleep_evidence.dart';
import 'sleep_evidence_store.dart';

part 'pilot_week_evidence.dart';

typedef _WeekData = ({WeekReview review, WeekNote note});

class PilotWeekScreen extends StatefulWidget {
  const PilotWeekScreen({
    required this.journal,
    required this.onOpenSession,
    this.onEvent,
    this.embedded = false,
    this.initialWeek,
    this.onWeekChanged,
    super.key,
  });

  final LatoJournal journal;
  final Future<void> Function(SleepSession session) onOpenSession;
  final Future<void> Function(String event)? onEvent;
  final bool embedded;
  final DateTime? initialWeek;
  final ValueChanged<DateTime>? onWeekChanged;

  @override
  State<PilotWeekScreen> createState() => _PilotWeekScreenState();
}

class _PilotWeekScreenState extends State<PilotWeekScreen>
    with WidgetsBindingObserver {
  late var _start = weekStart(widget.initialWeek ?? DateTime.now());
  ReviewMetric _metric = ReviewMetric.daily;
  late var _data = _load();
  late final _notes = PilotWeekNotes(widget.journal.database);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.journal.appleWatch.changes.addListener(_reload);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _event('review_open');
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.journal.appleWatch.changes.removeListener(_reload);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _reload();
  }

  Future<void> _event(String event) async {
    // Optional usage reporting must never interrupt access to a user's records.
    try {
      await widget.onEvent?.call(event);
    } catch (_) {}
  }

  Future<_WeekData> _load() async {
    final start = _start;
    final snapshot = await SleepEvidenceStore(widget.journal).load();
    return (
      review: WeekReview.fromSnapshot(snapshot, start),
      note: await _notes.read(start),
    );
  }

  void _reload() {
    if (mounted) {
      setState(() {
        _data = _load();
      });
    }
  }

  void _move(int weeks) {
    setState(() {
      _start = reviewDate(_start, 7 * weeks);
      _data = _load();
    });
    widget.onWeekChanged?.call(_start);
  }

  Future<void> _openDay(DateTime date) async {
    _event('evidence_open');
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => _DayEvidenceScreen(
          date: date,
          journal: widget.journal,
          onOpenSession: widget.onOpenSession,
        ),
      ),
    );
    _reload();
  }

  Future<void> _editNote(WeekNote current) async {
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) =>
          _WeekNoteEditor(notes: _notes, week: _start, initial: current),
    );
    if (saved == true) {
      _event('decision_save');
      _reload();
    }
  }

  @override
  Widget build(BuildContext context) {
    final body = FutureBuilder<_WeekData>(
      future: _data,
      builder: (context, result) {
        if (result.hasError) return _LoadError(onRetry: _reload);
        if (result.connectionState != ConnectionState.done) {
          return const Center(
            child: CircularProgressIndicator(semanticsLabel: '돌아보기 불러오는 중'),
          );
        }
        final review = result.requireData.review;
        final note = result.requireData.note;
        final metric = _metric;
        final summary = review.summary(metric);
        final dates = MaterialLocalizations.of(context);
        final median = summary.median;
        final count = summary.included.length;
        final noteExists = note.decision != null || note.note.isNotEmpty;
        final currentWeek = weekStart(DateTime.now());
        final theme = Theme.of(context);
        return LatoList(
          key: ValueKey(review.start),
          maxWidth: 680,
          children: [
            LatoPeriodHeader(
              title:
                  '${dates.formatShortMonthDay(review.start)} – ${dates.formatShortMonthDay(review.end)}',
              previous: '이전 주',
              next: '다음 주',
              onPrevious: () => _move(-1),
              onNext: _start.isBefore(currentWeek) ? () => _move(1) : null,
              trailing: _start == currentWeek
                  ? null
                  : TextButton(
                      key: const ValueKey('review-this-week'),
                      onPressed: () =>
                          _move(currentWeek.difference(_start).inDays ~/ 7),
                      style: TextButton.styleFrom(
                        minimumSize: const Size(48, 48),
                        textStyle: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      child: const Text('이번 주'),
                    ),
            ),
            const SizedBox(height: AppSpacing.md),
            const AppSectionHeader('수면 추이'),
            LatoGroup(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.xs,
                    AppSpacing.lg,
                    AppSpacing.lg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DropdownButton<ReviewMetric>(
                        key: const ValueKey('review-trend-metric'),
                        underline: const SizedBox.shrink(),
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          color: theme.colorScheme.primary,
                        ),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                        value: metric,
                        isExpanded: true,
                        itemHeight: null,
                        selectedItemBuilder: (context) => [
                          for (final option in ReviewMetric.values)
                            option != metric
                                ? const SizedBox.shrink()
                                : ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      minHeight: 48,
                                    ),
                                    child: Align(
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: Text(option.label),
                                    ),
                                  ),
                        ],
                        items: [
                          for (final option in ReviewMetric.values)
                            DropdownMenuItem(
                              value: option,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacing.sm,
                                ),
                                child: Text(option.label),
                              ),
                            ),
                        ],
                        onChanged: (value) {
                          if (value != null) setState(() => _metric = value);
                        },
                      ),
                      if (metric == ReviewMetric.daily) ...[
                        Text(
                          '낮잠 포함 · 기기 현지 시각 자정 기준',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                      if (median != null) ...[
                        LatoMetricHeading(
                          _trendValue(metric, median),
                          '중앙값 · $count일 기준',
                        ),
                        if (metric == ReviewMetric.manual) ...[
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            '잠을 청한 때부터 기상까지예요. 깨어 있던 시간도 포함해요.',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                        const SizedBox(height: AppSpacing.lg),
                      ],
                      _WeekTrend(review: review, metric: metric),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),
            const AppSectionHeader('알아낸 점'),
            if (median == null) ...[
              Text(
                '유효 $count일 · ${minimumSummaryDays - count}일 더 기록하면 중앙값을 볼 수 있어요.',
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            LatoGroup(
              children: [
                for (final item in ReviewMetric.values)
                  _MetricSection(
                    summary: review.summary(item),
                    onOpenDay: _openDay,
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            if (review.days.length >= 2)
              JournalButton(
                label: '두 날짜 비교하기',
                kind: JournalButtonKind.outlined,
                onPressed: () async {
                  await Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => _CompareDays(
                        week: _start,
                        journal: widget.journal,
                        onOpenDay: _openDay,
                      ),
                    ),
                  );
                  _reload();
                },
              )
            else
              const Text('화요일부터 두 날짜를 비교할 수 있어요.'),
            const SizedBox(height: AppSpacing.xxl),
            const AppSectionHeader('다음 주에 해볼 일'),
            if (note.decision case final decision?) Text(decision.label),
            if (note.note.isNotEmpty) SelectableText(note.note),
            if (noteExists) const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: JournalButton(
                label: noteExists ? '결정·메모 수정' : '결정 또는 메모 남기기',
                onPressed: () => _editNote(note),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppDisclosure(
              title: '요약 기준',
              children: [
                Text(
                  '월요일부터 일요일까지 살펴봐요. 진행 중인 주는 오늘까지 포함해요. '
                  '유효한 기록이 $minimumSummaryDays일 이상 모이면 중앙값과 점수 분포를 표시해요.',
                ),
              ],
            ),
          ],
        );
      },
    );
    return widget.embedded ? body : LatoScaffold(title: '돌아보기', body: body);
  }
}

String _evidenceLabel(ReviewEvidence evidence, ReviewMetric metric) {
  final daily = evidence.daily;
  if (daily == null) return evidence.display(metric);
  final label = dailySleepLabel(daily);
  return daily.hasData && daily.hasIncomplete ? '$label · 일부 기록 미확인' : label;
}

String _trendValue(ReviewMetric metric, num value) => metric.isRating
    ? '${reviewNumber(value)}점'
    : formatSleepDuration(Duration(minutes: value.round()));

class _WeekTrend extends StatelessWidget {
  const _WeekTrend({required this.review, required this.metric});

  final WeekReview review;
  final ReviewMetric metric;

  @override
  Widget build(BuildContext context) {
    const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    const height = 96.0;
    final colors = Theme.of(context).colorScheme;
    final type = Theme.of(context).textTheme.labelMedium?.copyWith(
      color: colors.onSurfaceVariant,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final entries = [for (final day in review.days) day.metrics[metric]!];
    final hasRange = entries.any((e) => e.daily?.isRange == true);
    final hasIncomplete = entries.any((e) => e.daily?.hasIncomplete == true);
    if (!hasRange && !hasIncomplete && entries.every((e) => e.value == null)) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        child: Column(
          children: [
            LatoSymbol(LatoGlyph.review, color: colors.primary),
            const SizedBox(height: AppSpacing.sm),
            Text(
              '이 항목은 아직 기록이 없어요.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      );
    }
    double minutes(Duration time) =>
        time.inMicroseconds / Duration.microsecondsPerMinute;
    final highest = entries
        .map((e) {
          final daily = e.daily;
          return daily != null && daily.isRange
              ? minutes(daily.maximum)
              : e.value ?? 0;
        })
        .reduce((a, b) => a > b ? a : b);
    final scale = metric.isRating
        ? 5
        : (highest > 0 ? (highest / 60).ceil() * 60 : 60);
    final legend = [
      if (hasRange) '빈 막대는 수면 시간 범위예요. 눌러서 확인하세요.',
      if (hasIncomplete) '? 일부 기록 미확인',
      if (hasRange || hasIncomplete) '범위와 미확인 기록은 중앙값에서 제외해요.',
      if (entries.any(
        (e) =>
            e.value == null &&
            e.daily?.hasData != true &&
            e.daily?.hasIncomplete != true,
      ))
        '– 기록 없음',
      if (entries.length < weekdays.length) '· 오늘 이후',
    ];

    Widget dayMark(int index) {
      if (index >= entries.length) return Text('·', style: type);
      final entry = entries[index];
      final value = entry.value;
      final daily = entry.daily;
      if (daily != null && daily.isRange) {
        final low = height * minutes(daily.minimum) / scale;
        final high = height * minutes(daily.maximum) / scale;
        return Padding(
          padding: EdgeInsets.only(bottom: low.clamp(0.0, height - 3)),
          child: Container(
            key: ValueKey('week-sleep-range-$index'),
            width: AppSpacing.lg,
            height: (high - low).clamp(3.0, height),
            decoration: BoxDecoration(
              border: Border.all(color: colors.primary, width: 1.5),
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        );
      }
      if (daily?.hasIncomplete == true) return Text('?', style: type);
      if (value == null) return Text('–', style: type);
      if (value == 0) return Text('0', style: type);
      return Container(
        width: AppSpacing.lg,
        height: (height * value / scale).clamp(1.0, height).toDouble(),
        decoration: BoxDecoration(
          color: colors.primary,
          borderRadius: BorderRadius.circular(6),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (highest > 0 || !hasIncomplete)
          Text(_trendValue(metric, scale), style: type),
        const SizedBox(height: AppSpacing.sm),
        Stack(
          children: [
            for (final position in [0.0, height / 2, height])
              Positioned(
                left: 0,
                right: 0,
                top: position,
                child: Divider(
                  height: 1,
                  thickness: 0,
                  color: colors.outlineVariant,
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: Semantics(
                      label: i >= review.days.length
                          ? '${weekdays[i]}요일, 대상 날짜 아님'
                          : '${weekdays[i]}요일, ${_evidenceLabel(entries[i], metric)}',
                      child: ExcludeSemantics(
                        child: Tooltip(
                          message: i >= review.days.length
                              ? '대상 날짜 아님'
                              : _evidenceLabel(entries[i], metric),
                          triggerMode: TooltipTriggerMode.tap,
                          child: Column(
                            children: [
                              SizedBox(
                                height: height,
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: dayMark(i),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(weekdays[i], style: type),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  '${reviewDate(review.start, i).day}',
                                  style: type?.copyWith(
                                    color: i < entries.length
                                        ? colors.onSurface
                                        : colors.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        if (legend.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(legend.join('    '), style: type),
        ],
      ],
    );
  }
}

class _MetricSection extends StatelessWidget {
  const _MetricSection({required this.summary, required this.onOpenDay});
  final WeekMetricSummary summary;
  final Future<void> Function(DateTime date) onOpenDay;

  @override
  Widget build(BuildContext context) {
    final metric = summary.metric;
    final median = summary.median;
    final distribution = summary.distribution;
    final count = summary.included.length;
    return ExpansionTile(
      key: ValueKey('week-metric-${metric.name}'),
      tilePadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      shape: const Border(),
      collapsedShape: const Border(),
      title: Text(metric.label),
      subtitle: count == 0
          ? null
          : Text(
              '유효 $count일 / 대상 ${summary.days.length}일 · '
              '${median == null ? '요약할 기록이 부족해요' : '중앙값 ${_trendValue(metric, median)}'}',
            ),
      childrenPadding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(metric.rule),
        if (distribution.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              distribution.entries
                  .map((e) => '${e.key}점 ${e.value}일')
                  .join(' · '),
            ),
          ),
        for (final day in summary.days)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(weekDateLabel(day.date)),
            subtitle: Text(_evidenceLabel(day.metrics[metric]!, metric)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => onOpenDay(day.date),
          ),
      ],
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.onRetry});
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('회고 정보를 불러오지 못했어요.'),
        JournalButton(label: '다시 불러오기', onPressed: onRetry),
      ],
    ),
  );
}

class _WeekNoteEditor extends StatefulWidget {
  const _WeekNoteEditor({
    required this.notes,
    required this.week,
    required this.initial,
  });
  final PilotWeekNotes notes;
  final DateTime week;
  final WeekNote initial;
  @override
  State<_WeekNoteEditor> createState() => _WeekNoteEditorState();
}

class _WeekNoteEditorState extends State<_WeekNoteEditor> {
  late final _controller = TextEditingController(text: widget.initial.note);
  late WeekDecision? _decision = widget.initial.decision;
  bool _busy = false;
  bool _failed = false;

  Future<void> _save() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      await widget.notes.save(
        widget.week,
        WeekNote(_decision, _controller.text),
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _failed = true;
        });
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: const Text('다음 주 결정과 메모'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${weekDateLabel(widget.week)} 시작 주'),
        Wrap(
          spacing: 8,
          children: [
            for (final d in WeekDecision.values)
              ChoiceChip(
                label: Text(d.label),
                selected: _decision == d,
                onSelected: _busy
                    ? null
                    : (checked) =>
                          setState(() => _decision = checked ? d : null),
              ),
          ],
        ),
        TextField(
          controller: _controller,
          enabled: !_busy,
          minLines: 2,
          maxLines: 5,
          maxLength: 4000,
          decoration: const InputDecoration(labelText: '메모 (선택)'),
        ),
        if (_failed) const Text('저장하지 못했어요. 입력 내용을 확인하고 다시 저장해 주세요.'),
      ],
    ),
    actions: [
      JournalButton(
        label: '취소',
        onPressed: _busy ? null : () => Navigator.of(context).pop(false),
      ),
      JournalButton(
        label: '저장',
        kind: JournalButtonKind.primary,
        busy: _busy,
        onPressed: _busy ? null : _save,
      ),
    ],
  );
}
