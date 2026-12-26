import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';

import 'lato_layout.dart';
import 'lato_symbol.dart';
import 'sleep_evidence.dart';
import 'sleep_supplement.dart';
import 'sleep_timeline.dart';

/// Both surfaces use exactly the same events, times, labels and source hints.
/// Without editing callbacks only recorded events are visible.
class SleepTimelineView extends StatelessWidget {
  const SleepTimelineView({
    required this.timeline,
    required this.day,
    this.onEdit,
    this.onClear,
    this.onNow,
    this.doseField,
    super.key,
  });

  final SleepTimeline timeline;
  final DaySleepEvidence day;
  final ValueChanged<SleepAction>? onEdit;
  final ValueChanged<SleepAction>? onClear;
  final ValueChanged<SleepAction>? onNow;
  final Widget? doseField;

  @override
  Widget build(BuildContext context) {
    final rows = onEdit == null ? timeline.recorded.toList() : timeline.steps;
    if (rows.isEmpty) return const SizedBox.shrink();
    // A single inset list lets the line continue through an expanded dose
    // field without introducing separators between consecutive events.
    return LatoGroup(
      children: [
        Column(
          children: [
            for (var i = 0; i < rows.length; i++)
              _row(context, rows[i], first: i == 0, last: i == rows.length - 1),
          ],
        ),
      ],
    );
  }

  Widget _row(
    BuildContext context,
    SleepEvent event, {
    required bool first,
    required bool last,
  }) {
    final colors = Theme.of(context).colorScheme;
    final action = event.action;
    final editable = event.editable && onEdit != null;
    final showNow =
        editable &&
        onNow != null &&
        event.at == null &&
        (action == SleepAction.outOfBed
            ? DateUtils.isSameDay(day.date, DateTime.now())
            : day.representative == null);
    final clear = editable && event.at != null && onClear != null;
    final showDose =
        editable &&
        action == SleepAction.melatonin &&
        event.at != null &&
        doseField != null;
    const inset = AppSpacing.lg;
    const vertical = AppSpacing.md;
    const diameter = 32.0;
    const contentStart = inset + diameter + AppSpacing.md;
    const gap = AppSpacing.xs;
    final line = VerticalDivider(
      width: diameter,
      thickness: MediaQuery.highContrastOf(context) ? 2 : 1,
      color: colors.outlineVariant,
    );
    final entry = Expanded(
      child: Semantics(
        button: editable,
        hint: editable ? (event.at == null ? '시각 선택' : '시각 수정') : null,
        child: InkWell(
          key: editable ? ValueKey('edit-${action.name}') : null,
          onTap: editable ? () => onEdit!(action) : null,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              inset,
              vertical,
              clear || showNow ? AppSpacing.xs : inset,
              vertical,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _EventSymbol(event, diameter: diameter),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: diameter),
                    child: _EventDescription(event, editable: editable),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final accessory = !clear && !showNow
        ? null
        : Padding(
            padding: const EdgeInsetsDirectional.only(
              top: AppSpacing.xs,
              end: AppSpacing.sm,
            ),
            child: clear
                ? IconButton(
                    key: ValueKey('clear-${action.name}'),
                    tooltip: '${event.label} 지우기',
                    onPressed: () => onClear!(action),
                    style: IconButton.styleFrom(
                      minimumSize: const Size.square(48),
                      foregroundColor: colors.onSurfaceVariant,
                    ),
                    icon: const Icon(
                      CupertinoIcons.xmark_circle_fill,
                      size: 20,
                    ),
                  )
                : TextButton(
                    key: ValueKey('now-${action.name}'),
                    style: TextButton.styleFrom(
                      minimumSize: const Size(48, 34),
                      tapTargetSize: MaterialTapTargetSize.padded,
                      backgroundColor: colors.primaryContainer,
                      foregroundColor: colors.onPrimaryContainer,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                      ),
                    ),
                    onPressed: () => onNow!(action),
                    child: Text('지금', semanticsLabel: '${event.label} 지금 기록'),
                  ),
          );
    return Stack(
      key: event.editable ? ValueKey('event-${action.name}') : null,
      children: [
        if (!first)
          PositionedDirectional(
            start: inset,
            top: 0,
            height: vertical - gap,
            child: line,
          ),
        if (!last)
          PositionedDirectional(
            start: inset,
            top: vertical + diameter + gap,
            bottom: 0,
            child: line,
          ),
        Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [entry, ?accessory],
            ),
            if (showDose)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: contentStart,
                  end: inset,
                  bottom: AppSpacing.md,
                ),
                child: doseField,
              ),
          ],
        ),
      ],
    );
  }
}

class _EventSymbol extends StatelessWidget {
  const _EventSymbol(this.event, {required this.diameter});
  final SleepEvent event;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final recorded = event.at != null;
    final anchor =
        event.action == SleepAction.asleep || event.action == SleepAction.wake;
    final icon = switch (event.action) {
      SleepAction.melatonin => CupertinoIcons.capsule,
      SleepAction.bed => CupertinoIcons.bed_double,
      SleepAction.phoneOff => CupertinoIcons.device_phone_portrait,
      SleepAction.attempt => CupertinoIcons.moon,
      SleepAction.asleep || SleepAction.resumed => CupertinoIcons.moon_stars,
      SleepAction.awake => CupertinoIcons.eye,
      SleepAction.wake => CupertinoIcons.sunrise,
      SleepAction.outOfBed => CupertinoIcons.arrow_up_right,
      SleepAction.refreshment => CupertinoIcons.smiley,
      SleepAction.sleepiness => CupertinoIcons.zzz,
    };
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: recorded ? null : Border.all(color: colors.outlineVariant),
        color: anchor
            ? colors.primary
            : recorded
            ? colors.primaryContainer
            : null,
      ),
      child: Icon(
        icon,
        size: 18,
        color: anchor
            ? colors.onPrimary
            : recorded
            ? colors.primary
            : colors.onSurfaceVariant,
      ),
    );
  }
}

class _EventDescription extends StatelessWidget {
  const _EventDescription(this.event, {required this.editable});
  final SleepEvent event;
  final bool editable;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // A mixed timeline uses one device clock for all sources.
    final at = event.at?.toLocal();
    final title = Text(event.label, style: theme.textTheme.titleMedium);
    final value = Text(
      at == null ? '시각 선택' : DateFormat('HH:mm').format(at),
      style:
          (at == null
                  ? theme.textTheme.bodyMedium
                  : theme.textTheme.titleMedium)
              ?.copyWith(
                color: editable ? colors.primary : colors.onSurface,
                fontWeight: at == null ? FontWeight.w500 : FontWeight.w600,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
    );
    final details = [
      if (at != null) DateFormat('M월 d일').format(at),
      if (event.origin == ObservationOrigin.watch) '워치 추정',
      if (event.origin == ObservationOrigin.diary) '수동 일지',
      if (!editable && event.detail != null) event.detail!,
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact =
            constraints.maxWidth <
            MediaQuery.textScalerOf(context).scale(17) * 12;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (compact) ...[
              title,
              const SizedBox(height: AppSpacing.xs),
              value,
            ] else
              Row(
                children: [
                  Expanded(child: title),
                  const SizedBox(width: AppSpacing.sm),
                  value,
                ],
              ),
            if (details.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                details.join(' · '),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 13,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Analysis detail loads only the selected night, never every note in history.
class SleepTimelineSection extends StatefulWidget {
  const SleepTimelineSection({
    required this.snapshot,
    required this.date,
    required this.store,
    required this.onEdit,
    super.key,
  });
  final SleepEvidenceSnapshot snapshot;
  final DateTime date;
  final SleepSupplementStore store;
  final VoidCallback onEdit;
  @override
  State<SleepTimelineSection> createState() => _SleepTimelineSectionState();
}

class _SleepTimelineSectionState extends State<SleepTimelineSection> {
  late Future<SleepSupplement> _load = widget.store.read(widget.date);

  @override
  void didUpdateWidget(SleepTimelineSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.snapshot != widget.snapshot ||
        oldWidget.date != widget.date) {
      _load = widget.store.read(widget.date);
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<SleepSupplement>(
    future: _load,
    builder: (context, state) {
      if (state.hasError) {
        return JournalButton(
          label: '추가 정보 다시 불러오기',
          onPressed: () =>
              setState(() => _load = widget.store.read(widget.date)),
        );
      }
      if (state.connectionState != ConnectionState.done) {
        return const LinearProgressIndicator();
      }
      final theme = Theme.of(context);
      final extra = state.requireData;
      final day = widget.snapshot.day(widget.date);
      final timeline = SleepTimeline.forNight(
        day,
        extra,
        feelings: widget.snapshot.records.day(widget.date).feelings,
      );
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (timeline.recorded.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            Semantics(
              header: true,
              child: Wrap(
                spacing: AppSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text('시간순 기록', style: theme.textTheme.titleMedium),
                  Text(
                    '기기 시각',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SleepTimelineView(timeline: timeline, day: day),
          ],
          if (extra.note case final note?) ...[
            const SizedBox(height: AppSpacing.lg),
            Text(
              '메모',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(note, style: theme.textTheme.bodyLarge),
          ],
          const SizedBox(height: AppSpacing.sm),
          JournalButton(
            label: extra.isEmpty ? '추가 정보 기록' : '추가 정보 수정',
            icon: const LatoActionIcon(LatoGlyph.pencil, Icons.edit_outlined),
            onPressed: widget.onEdit,
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      );
    },
  );
}
