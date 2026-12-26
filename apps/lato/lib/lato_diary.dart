import 'package:flutter/material.dart';
import 'package:health_sleep/health_sleep.dart';
import 'package:intl/intl.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';

import 'daily_sleep_view.dart';
import 'journal.dart';
import 'lato_calendar.dart';
import 'lato_layout.dart';
import 'lato_moon_face.dart';
import 'lato_symbol.dart';
import 'pilot_daily.dart';
import 'session_detail.dart';
import 'sleep_evidence_store.dart';
import 'sleep_supplement.dart';

class LatoDiary extends StatefulWidget {
  const LatoDiary({
    required this.journal,
    required this.today,
    required this.selectedDate,
    required this.weekly,
    required this.revision,
    required this.onSelectDate,
    required this.onAdd,
    required this.onSupplement,
    required this.onOpenSession,
    required this.onOpenEvidence,
    super.key,
  });

  final LatoJournal journal;
  final DateTime today;
  final DateTime selectedDate;
  final bool weekly;
  final int revision;
  final ValueChanged<DateTime> onSelectDate;
  final Future<void> Function(DateTime) onAdd;
  final Future<void> Function(DateTime) onSupplement;
  final Future<void> Function(SleepSession) onOpenSession;
  final Future<void> Function(DateTime) onOpenEvidence;

  @override
  State<LatoDiary> createState() => _LatoDiaryState();
}

class _LatoDiaryState extends State<LatoDiary> {
  bool _showLegend = false;
  late Future<DiaryMarks> _data = _load();

  Future<DiaryMarks> _load() async {
    final journal = widget.journal;
    return DiaryMarks(
      await SleepEvidenceStore(journal).load(),
      await SleepSupplementStore(journal.database).recordedDates(),
    );
  }

  void _reload() => setState(() {
    _data = _load();
  });

  @override
  void initState() {
    super.initState();
    widget.journal.appleWatch.changes.addListener(_reload);
  }

  @override
  void didUpdateWidget(LatoDiary oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.journal != oldWidget.journal) {
      oldWidget.journal.appleWatch.changes.removeListener(_reload);
      widget.journal.appleWatch.changes.addListener(_reload);
    }
    if (widget.journal != oldWidget.journal ||
        widget.revision != oldWidget.revision ||
        !DateUtils.isSameDay(widget.today, oldWidget.today)) {
      _data = _load();
    }
  }

  @override
  void dispose() {
    widget.journal.appleWatch.changes.removeListener(_reload);
    super.dispose();
  }

  String _timeRange(SleepSession session) {
    final format = DateFormat('HH:mm');
    final bed = session.bedEnteredAt;
    final wake = session.finalWakeAt;
    final entries = [
      if (bed != null) '누움 ${format.format(bed.toLocal())}',
      if (wake != null) '기상 ${format.format(wake.toLocal())}',
    ];
    return entries.isEmpty ? '시각 미기록' : entries.join('  ·  ');
  }

  Future<void> _openDay(PilotDay day) async {
    await widget.onOpenEvidence(day.date);
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<DiaryMarks>(
    future: _data,
    builder: (context, result) {
      if (result.hasError) {
        return LatoList(
          children: [
            const Text('일지를 불러오지 못했어요.'),
            JournalButton(label: '다시 불러오기', onPressed: _reload),
          ],
        );
      }
      if (!result.hasData) {
        return const Center(
          child: CircularProgressIndicator(semanticsLabel: '일지 불러오는 중'),
        );
      }
      final marks = result.requireData;
      final extraDates = marks.supplementDates;
      final day = marks.evidence.records.day(widget.selectedDate);
      final mark = marks.forDate(day.date);
      final details = [
        if (day.episodes.isNotEmpty) '워치 구간 ${day.episodes.length}개',
        if (day.feelings.isNotEmpty) '체감 ${day.feelings.length}개',
      ].join('  ·  ');
      final score = marks.scores[day.date];
      final theme = Theme.of(context);
      // Keep all seven day targets at least 44 pt wide on small phones.
      final width = MediaQuery.sizeOf(context).width;
      final inset = ((width - 7 * 44) / 2).clamp(0.0, AppSpacing.page);
      return LatoList(
        key: const ValueKey('lato-diary'),
        horizontalPadding: inset,
        children: [
          LatoCalendar(
            today: widget.today,
            activeDate: widget.selectedDate,
            weekly: widget.weekly,
            marks: marks,
            onSelected: widget.onSelectDate,
          ),
          const SizedBox(height: AppSpacing.xl),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              Semantics(
                header: true,
                liveRegion: true,
                child: Text(
                  DateFormat('M월 d일 EEEE', 'ko').format(day.date),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              if (score != null)
                Text(
                  LatoMoonFace.label(score),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (mark.daily case final daily?) ...[
            DailySleepSummary(value: daily, onTap: () => _openDay(day)),
            if (details.isNotEmpty)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: AppSpacing.lg,
                  top: AppSpacing.xs,
                ),
                child: Text(
                  details,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            const SizedBox(height: AppSpacing.md),
          ],
          LatoGroup(
            children: [
              if (!mark.recorded) const LatoListRow(title: '이날은 남긴 기록이 없어요.'),
              for (final session in day.sessions)
                LatoListRow(
                  key: ValueKey(session.id),
                  title: sleepSummary(session, compact: true),
                  subtitle: _timeRange(session),
                  onTap: () => widget.onOpenSession(session),
                ),
              if (mark.daily == null &&
                  (mark.recorded ||
                      DateUtils.isSameDay(day.date, widget.today)))
                LatoListRow(
                  title: '하루 기록 보기',
                  subtitle: details.isEmpty ? null : details,
                  onTap: () => _openDay(day),
                ),
              if (!day.date.isAfter(
                    suggestedWakeDateForRecordTime(DateTime.now()),
                  ) ||
                  extraDates.contains(day.date))
                LatoListRow(
                  key: const ValueKey('diary-supplement'),
                  title: extraDates.contains(day.date)
                      ? '추가 정보 수정'
                      : '추가 정보 기록',
                  onTap: () => widget.onSupplement(day.date),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Semantics(
                expanded: _showLegend,
                child: TextButton(
                  key: const ValueKey('diary-legend'),
                  onPressed: () => setState(() => _showLegend = !_showLegend),
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.onSurfaceVariant,
                  ),
                  child: Text(_showLegend ? '기호 설명 닫기' : '달력 기호 설명'),
                ),
              ),
              if (!day.date.isAfter(pilotDate(widget.today)))
                JournalButton(
                  key: const ValueKey('diary-add'),
                  label: '수면 기록 추가',
                  icon: const LatoActionIcon(LatoGlyph.plus, Icons.add),
                  onPressed: () => widget.onAdd(day.date),
                ),
            ],
          ),
          if (_showLegend) const CalendarLegend(),
        ],
      );
    },
  );
}
