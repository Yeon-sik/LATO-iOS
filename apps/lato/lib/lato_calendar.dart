import 'package:flutter/material.dart';
import 'package:sleep_journal/design/app_spacing.dart';

import 'daily_sleep.dart';
import 'daily_sleep_view.dart';
import 'lato_layout.dart';
import 'lato_moon_face.dart';
import 'lato_selection.dart';
import 'pilot_daily_model.dart';
import 'sleep_evidence.dart';

/// One calendar index for the snapshot, including days with only a check-in.
/// Feelings are sorted by observation time, so the last morning score wins.
class DiaryMarks {
  DiaryMarks(this.evidence, this.supplementDates)
    : sleep = {
        for (final entry in evidence.records.sessions)
          pilotDate(entry.sleepDate),
        for (final episode in evidence.records.episodes)
          pilotDate(episode.date),
      },
      other = {
        for (final feeling in evidence.records.feelings)
          pilotDate(feeling.date),
        for (final link in evidence.records.orphanLinks) pilotDate(link.date),
      },
      scores = {
        for (final f in evidence.records.feelings)
          if (f.isMorningScore) pilotDate(f.date): f.value,
      };

  final SleepEvidenceSnapshot evidence;
  final Set<DateTime> supplementDates;
  final Set<DateTime> sleep;
  final Set<DateTime> other;
  final Map<DateTime, int> scores;

  // Keep the original wake-date markers. Look up local portions only for
  // visible cells and the selected date, including the night before a wake.
  ({bool recorded, bool hasSleep, DailySleep? daily}) forDate(DateTime date) {
    final daily = evidence.daily(date);
    final hasTotal = daily.hasData || daily.hasIncomplete;
    final hasSleep = sleep.contains(date) || hasTotal;
    return (
      recorded:
          hasSleep || other.contains(date) || supplementDates.contains(date),
      hasSleep: hasSleep,
      daily: hasTotal ? daily : null,
    );
  }
}

class LatoCalendarMode extends StatelessWidget {
  const LatoCalendarMode({
    required this.weekly,
    required this.onChanged,
    super.key,
  });

  final bool weekly;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final labelSize = Theme.of(context).textTheme.titleSmall!.fontSize!;
    final textWidth = MediaQuery.textScalerOf(context).scale(labelSize) * 2;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: AppSpacing.lg),
      child: SizedBox(
        width: 2.0 * (textWidth + 28).clamp(62.0, 88.0),
        child: LatoSegments(
          labels: const ['월간', '주간'],
          itemKeys: const [ValueKey('diary-month'), ValueKey('diary-week')],
          selectedIndex: weekly ? 1 : 0,
          onSelected: (index) => onChanged(index == 1),
        ),
      ),
    );
  }
}

class LatoCalendar extends StatelessWidget {
  const LatoCalendar({
    required this.today,
    required this.activeDate,
    required this.weekly,
    required this.marks,
    required this.onSelected,
    super.key,
  });

  final DateTime today;
  final DateTime activeDate;
  final bool weekly;
  final DiaryMarks marks;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final local = MaterialLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final year = activeDate.year;
    final month = activeDate.month;
    final days = DateUtils.getDaysInMonth(year, month);
    // The weekly review and both diary views share Monday–Sunday boundaries.
    final anchor = weekly ? activeDate : DateTime(year, month);
    final start = anchor.day - anchor.weekday + DateTime.monday;
    final end = weekly ? start + 6 : days;
    void move(int change) {
      final target = weekly
          ? DateTime(year, month, activeDate.day + 7 * change)
          : DateTime(year, month + change);
      onSelected(target);
    }

    return Column(
      children: [
        LatoPeriodHeader(
          title: local.formatMonthYear(activeDate),
          previous: weekly ? '이전 주' : local.previousMonthTooltip,
          next: weekly ? '다음 주' : local.nextMonthTooltip,
          onPrevious: () => move(-1),
          onNext: () => move(1),
          trailing: DateUtils.isSameDay(activeDate, today)
              ? null
              : TextButton(
                  key: const ValueKey('diary-today'),
                  onPressed: () => onSelected(today),
                  style: TextButton.styleFrom(
                    minimumSize: const Size(48, 48),
                    textStyle: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('오늘'),
                ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Center(
                  child: Text(
                    local.narrowWeekdays[(DateTime.monday + i) % 7],
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: activeDate.weekday == i + 1
                          ? colors.primary
                          : colors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        for (var row = start; row <= end; row += 7)
          Row(
            children: [
              for (var d = row; d < row + 7; d++)
                Expanded(
                  child: !weekly && (d < 1 || d > days)
                      ? const SizedBox.shrink()
                      : _day(context, DateTime(year, month, d)),
                ),
            ],
          ),
      ],
    );
  }

  Widget _day(BuildContext context, DateTime date) {
    final local = MaterialLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final active = DateUtils.isSameDay(activeDate, date);
    final current = DateUtils.isSameDay(today, date);
    final mark = marks.forDate(date);
    final score = marks.scores[date];
    final numberStyle = theme.textTheme.bodyLarge!;
    final diameter =
        (MediaQuery.textScalerOf(context).scale(numberStyle.fontSize!) + 16)
            .clamp(weekly ? 36.0 : 32.0, 44.0);
    final text = [
      local.formatFullDate(date),
      if (current) '오늘',
      if (mark.recorded) '기록 있음',
      if (mark.hasSleep) '수면 기록',
      if (mark.daily case final daily?) '하루 총수면 ${dailySleepLabel(daily)}',
      if (score != null) '아침 개운함 ${LatoMoonFace.label(score)}',
    ].join(', ');
    void select() => onSelected(date);
    return Semantics(
      button: true,
      selected: active,
      label: text,
      onTap: select,
      child: InkWell(
        key: ValueKey('diary-day-${pilotDateKey(date)}'),
        excludeFromSemantics: true,
        onTap: select,
        customBorder: const StadiumBorder(),
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 160),
                  curve: Curves.easeOutCubic,
                  height: diameter,
                  width: diameter,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active
                        ? colors.primary
                        : colors.primary.withValues(alpha: 0),
                    border: current && !active
                        ? Border.all(color: colors.primary, width: 1.5)
                        : null,
                  ),
                  alignment: Alignment.center,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      local.formatDecimal(date.day),
                      style: numberStyle.copyWith(
                        height: 1.15,
                        color: active
                            ? colors.onPrimary
                            : current
                            ? colors.primary
                            : date.isAfter(today)
                            ? colors.onSurfaceVariant
                            : colors.onSurface,
                        fontWeight: active || current
                            ? FontWeight.bold
                            : FontWeight.w500,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: weekly ? 36 : 22,
                  child: Center(
                    child: !mark.recorded
                        ? null
                        : KeyedSubtree(
                            key: ValueKey('diary-mark-${pilotDateKey(date)}'),
                            child: score != null
                                ? LatoMoonFace(
                                    score: score,
                                    size: weekly ? 33 : 23,
                                    selected: active,
                                  )
                                : mark.hasSleep
                                ? const _SleepArc()
                                : const _RecordDot(),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CalendarLegend extends StatelessWidget {
  const CalendarLegend({super.key});

  @override
  Widget build(BuildContext context) => DefaultTextStyle(
    style: Theme.of(context).textTheme.labelMedium!
        .copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
    child: const Wrap(
      alignment: WrapAlignment.center,
      spacing: AppSpacing.lg,
      runSpacing: AppSpacing.sm,
      children: [
        _Legend(symbol: LatoMoonFace(score: 4, size: 21), label: '아침 개운함'),
        _Legend(symbol: _SleepArc(), label: '수면 기록'),
        _Legend(symbol: _RecordDot(), label: '기타 기록'),
      ],
    ),
  );
}

class _Legend extends StatelessWidget {
  const _Legend({required this.symbol, required this.label});
  final Widget symbol;
  final String label;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      SizedBox.square(dimension: 22, child: Center(child: symbol)),
      const SizedBox(width: 4),
      Text(label),
    ],
  );
}

class _RecordDot extends StatelessWidget {
  const _RecordDot();
  @override
  Widget build(BuildContext context) => Container(
    width: 5,
    height: 5,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Theme.of(context).colorScheme.primary,
    ),
  );
}

class _SleepArc extends StatelessWidget {
  const _SleepArc();
  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size(18, 12),
    painter: _ArcPainter(Theme.of(context).colorScheme.primary),
  );
}

class _ArcPainter extends CustomPainter {
  const _ArcPainter(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(1, 2)
      ..cubicTo(3, 12, 15, 12, 17, 2);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_ArcPainter old) => old.color != color;
}
