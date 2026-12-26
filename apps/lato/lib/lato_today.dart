import 'package:flutter/material.dart';
import 'package:health_sleep/health_sleep.dart';
import 'package:sleep_journal/design/app_spacing.dart';

import 'journal.dart';
import 'lato_layout.dart';
import 'lato_symbol.dart';
import 'pilot_daily_panel.dart';
import 'pilot_week.dart';
import 'pilot_week_notes.dart';

class LatoToday extends StatefulWidget {
  const LatoToday({
    required this.journal,
    required this.today,
    required this.revision,
    required this.onOpenSession,
    required this.onOpenDiary,
    required this.onOpenReview,
    required this.onChanged,
    required this.onQuickSaved,
    required this.sleepSummary,
    this.sleepPlan,
    this.watchError,
    super.key,
  });

  final LatoJournal journal;
  final DateTime today;
  final int revision;
  final Future<void> Function(SleepSession) onOpenSession;
  final VoidCallback onOpenDiary;
  final ValueChanged<DateTime> onOpenReview;
  final VoidCallback onChanged;
  final void Function(Duration) onQuickSaved;
  final Widget sleepSummary;
  final Widget? sleepPlan;
  final String? watchError;

  @override
  State<LatoToday> createState() => _LatoTodayState();
}

class _LatoTodayState extends State<LatoToday> {
  late var _plan = _readPlan();

  DateTime get _planWeek => reviewDate(weekStart(widget.today), -7);

  Future<WeekNote> _readPlan() =>
      PilotWeekNotes(widget.journal.database).read(_planWeek);

  @override
  void didUpdateWidget(LatoToday oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.today != widget.today) _plan = _readPlan();
  }

  Widget _todayPlan() => FutureBuilder<WeekNote>(
    future: _plan,
    builder: (context, result) {
      final note = result.data;
      if (!result.hasError &&
          (note == null || (note.decision == null && note.note.isEmpty))) {
        return const SizedBox.shrink();
      }
      return LatoListSection(
        title: '오늘 해볼 일',
        children: [
          if (result.hasError)
            LatoListRow(
              title: '계획을 다시 불러오기',
              onTap: () => setState(() {
                _plan = _readPlan();
              }),
            )
          else if (note != null)
            LatoListRow(
              icon: LatoGlyph.flag,
              title: note.decision?.label ?? '지난주에 남긴 계획',
              subtitle: note.note.isEmpty ? null : note.note,
              onTap: () => widget.onOpenReview(_planWeek),
            ),
        ],
      );
    },
  );

  @override
  Widget build(BuildContext context) => LatoList(
    key: const ValueKey('lato-today'),
    children: [
      if (widget.watchError case final error?) ...[
        Semantics(liveRegion: true, child: Text(error)),
        const SizedBox(height: AppSpacing.md),
      ],
      PilotDayPanel.today(
        key: ValueKey(widget.revision),
        journal: widget.journal,
        date: widget.today,
        onOpenSession: widget.onOpenSession,
        onOpenDay: widget.onOpenDiary,
        onChanged: widget.onChanged,
        onQuickSaved: widget.onQuickSaved,
        sleepSummary: widget.sleepSummary,
      ),
      const SizedBox(height: AppSpacing.xxl),
      if (widget.sleepPlan case final plan?) ...[
        plan,
        const SizedBox(height: AppSpacing.xl),
      ],
      _todayPlan(),
    ],
  );
}
