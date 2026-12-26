import 'package:flutter/material.dart';
import 'package:health_sleep/health_sleep.dart';
import 'package:intl/intl.dart';
import 'package:sleep_journal/design/app_components.dart';
import 'package:sleep_journal/design/app_glass.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/presentation/sleep_presentation_helpers.dart';

import 'daily_sleep_view.dart';
import 'journal.dart';
import 'lato_insights_section.dart';
import 'lato_layout.dart';
import 'lato_sleep_clock.dart';
import 'pilot_daily_panel.dart';
import 'sleep_evidence.dart';
import 'sleep_evidence_store.dart';
import 'sleep_supplement.dart';
import 'sleep_timeline_view.dart';

String sleepEvidenceDuration(Duration duration) => formatSleepDuration(
  Duration(
    minutes: (duration.inMicroseconds / Duration.microsecondsPerMinute).round(),
  ),
);

String sleepMeasurementLabel(SleepMeasurement value) {
  final total = value.total;
  if (total != null) {
    return '${value.source.label} ${sleepEvidenceDuration(total)}';
  }
  final upperBound = value.upperBound;
  if (upperBound != null) {
    return '일지 수면량 상한 ${sleepEvidenceDuration(upperBound)}';
  }
  return '${value.source.label} 미확인';
}

class SleepEvidenceContent extends StatelessWidget {
  const SleepEvidenceContent({
    required this.evidence,
    required this.builder,
    super.key,
  });

  final SleepEvidenceController evidence;
  final Widget Function(SleepEvidenceSnapshot) builder;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: evidence,
    builder: (context, _) {
      final snapshot = evidence.snapshot;
      if (snapshot == null && !evidence.failed) {
        return const LinearProgressIndicator(semanticsLabel: '수면 근거 불러오는 중');
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (evidence.failed)
            _EvidenceRow(
              title: snapshot == null
                  ? '수면 근거를 불러오지 못했어요'
                  : '마지막으로 확인한 수면 근거를 표시해요',
              subtitle: '다시 불러오기',
              onTap: evidence.refresh,
            ),
          if (snapshot != null) builder(snapshot),
        ],
      );
    },
  );
}

class SleepDaySummary extends StatelessWidget {
  const SleepDaySummary({required this.day, this.onOpen, super.key});

  final DaySleepEvidence day;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final representative = day.representative;
    final total = representative?.total;
    final source = switch (representative) {
      final value? =>
        value.source == SleepEvidenceSource.watch
            ? '본수면 · 워치 추정'
            : '본수면 · 내 일지',
      null when day.choiceUnavailable => '선택한 출처를 사용할 수 없어요',
      null => '본수면 미확인',
    };
    if (onOpen == null) {
      return LatoMetricHeading(
        total == null ? '—' : sleepEvidenceDuration(total),
        source,
      );
    }
    return LatoSleepClock(
      day: day,
      duration: total == null ? null : sleepEvidenceDuration(total),
      onOpen: onOpen!,
    );
  }
}

class SleepDayEvidenceScreen extends StatelessWidget {
  const SleepDayEvidenceScreen({
    required this.date,
    required this.evidence,
    required this.journal,
    required this.onOpenSession,
    required this.onSupplement,
    this.onRecord,
    super.key,
  });

  final DateTime date;
  final SleepEvidenceController evidence;
  final LatoJournal journal;
  final Future<void> Function(SleepSession) onOpenSession;
  final VoidCallback onSupplement;
  final VoidCallback? onRecord;

  @override
  Widget build(BuildContext context) => AppGlassScaffold(
    appBar: const AppGlassAppBar(title: Text('하루 수면 상세')),
    body: _EvidencePageBody(
      child: SleepEvidenceContent(
        evidence: evidence,
        builder: (snapshot) {
          final day = snapshot.day(date);
          final daily = snapshot.daily(date);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSectionHeader(formatSleepDate(day.date)),
              DailySleepSummary(value: daily, showTimeline: true),
              if (day.measurements.isNotEmpty || day.choiceUnavailable) ...[
                const SizedBox(height: AppSpacing.md),
                SleepDaySummary(day: day),
              ],
              const Divider(height: AppSpacing.xxl, thickness: 0),
              for (final value in day.measurements)
                if (value.timeInBed != null || value.upperBound != null)
                  _EvidenceRow(
                    title: value.upperBound != null
                        ? sleepMeasurementLabel(value)
                        : '침대 체류 ${sleepEvidenceDuration(value.timeInBed!)}',
                    subtitle: value.upperBound != null
                        ? _diaryDetails(value)
                        : day.measurements.length > 1
                        ? '수동 일지'
                        : null,
                  ),
              _EvidenceRow(
                key: const ValueKey('lato-compare-sources'),
                title: '수면 출처 비교',
                subtitle: day.choiceUnavailable ? '출처를 다시 선택할 수 있어요' : null,
                onTap: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) =>
                        _SleepSourceScreen(date: date, evidence: evidence),
                  ),
                ),
              ),
              if (day.measurements.isEmpty &&
                  !daily.hasData &&
                  onRecord != null)
                _EvidenceRow(title: '수면 일지 작성', onTap: onRecord),
              SleepTimelineSection(
                date: date,
                snapshot: snapshot,
                store: SleepSupplementStore(journal.database),
                onEdit: onSupplement,
              ),
              PilotDayPanel(
                journal: journal,
                date: date,
                onOpenSession: onOpenSession,
                onChanged: evidence.refresh,
              ),
            ],
          );
        },
      ),
    ),
  );
}

class _SleepSourceScreen extends StatefulWidget {
  const _SleepSourceScreen({required this.date, required this.evidence});

  final DateTime date;
  final SleepEvidenceController evidence;

  @override
  State<_SleepSourceScreen> createState() => _SleepSourceScreenState();
}

class _SleepSourceScreenState extends State<_SleepSourceScreen> {
  bool _saving = false;

  Future<void> _choose(SleepSourceChoice? choice) async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await widget.evidence.choose(widget.date, choice);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('출처가 바뀌었거나 선택을 저장하지 못했어요. 다시 확인해 주세요.')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => AppGlassScaffold(
    appBar: const AppGlassAppBar(title: Text('수면 출처 비교')),
    body: _EvidencePageBody(
      child: SleepEvidenceContent(
        evidence: widget.evidence,
        builder: (snapshot) {
          final day = snapshot.day(widget.date);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSectionHeader(formatSleepDate(day.date)),
              SleepDaySummary(day: day),
              const SizedBox(height: AppSpacing.xxl),
              const AppSectionHeader('대표 수면량 출처'),
              _EvidenceRow(
                title: '자동 선택',
                subtitle: '확인된 본수면 값을 사용해요',
                selected: day.choice == null,
                onTap: _saving || day.choice == null
                    ? null
                    : () => _choose(null),
              ),
              for (final value in day.measurements) ...[
                const Divider(height: 1),
                _EvidenceRow(
                  title: sleepMeasurementLabel(value),
                  subtitle: _sourceDetails(value),
                  selected:
                      day.choice != null &&
                      value.matches(day.choice!) &&
                      value.total != null,
                  onTap: _saving || value.total == null
                      ? null
                      : () => _choose(value.choice),
                ),
              ],
              if (day.measurements.isEmpty) const Text('이 날짜에 비교할 수면 기록이 없어요.'),
              if (day.needsComparison && day.choice == null) ...[
                const SizedBox(height: AppSpacing.md),
                const Text(
                  '수면량이 다르거나 연결을 확인할 구간이 있어요. 원본은 하루 수면 상세에서 확인할 수 있어요.',
                ),
              ],
              if (day.otherMeasurements.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xxl),
                const AppSectionHeader('이 날짜의 다른 수면 기록'),
                const Text('별도 구간으로 표시해요. 수면 연결은 하루 상세에서 확인할 수 있어요.'),
                for (final value in day.otherMeasurements)
                  _EvidenceRow(
                    title: sleepMeasurementLabel(value),
                    subtitle: _sourceDetails(value),
                  ),
              ],
            ],
          );
        },
      ),
    ),
  );

  String? _sourceDetails(SleepMeasurement value) {
    if (value.episode != null) {
      final times = SleepClockTimes.from(value);
      if (times.start == null || times.end == null) return '수면 단계 미확인';
      final range = '추정 입면 ${times.startLabel} · 추정 기상 ${times.endLabel}';
      return times.utc ? '$range · UTC 기준' : range;
    }
    return _diaryDetails(value);
  }
}

String _diaryDetails(SleepMeasurement value) {
  final bed = value.timeInBed;
  return [
    if (value.upperBound != null) '중간 각성 시간 미기록',
    if (bed != null) '침대 체류 ${sleepEvidenceDuration(bed)}',
    if (value.total == null && value.upperBound == null) '수면량을 계산할 입력 부족',
  ].join(' · ');
}

class SleepAnalysis extends StatelessWidget {
  const SleepAnalysis({
    required this.date,
    required this.evidence,
    required this.onOpen,
    required this.onRecord,
    this.goal,
    super.key,
  });

  final DateTime date;
  final SleepEvidenceController evidence;
  final ValueChanged<DateTime> onOpen;
  final VoidCallback onRecord;
  final Duration? goal;

  @override
  Widget build(BuildContext context) => _EvidencePageBody(
    scrollKey: const PageStorageKey('lato-sleep-analysis'),
    child: SleepEvidenceContent(
      evidence: evidence,
      builder: (snapshot) {
        final week = snapshot.lastSevenDays(date);
        final mean = week.mean;
        final rangeDate = DateFormat('M월 d일', 'ko');
        final shortDate = DateFormat('M.d (E)', 'ko');
        final dayCount = week.observedDays;
        final sources = week.sources;
        final commonSource = dayCount > 1 && sources.length == 1
            ? sources.single
            : null;
        final theme = Theme.of(context);
        final secondary = theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        );
        final goalMicros = goal?.inMicroseconds;
        final maxMicros = week.observations.fold<int>(goalMicros ?? 0, (
          max,
          value,
        ) {
          final micros = value.total!.inMicroseconds;
          return micros > max ? micros : max;
        });
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.sm,
              children: [
                Semantics(
                  header: true,
                  child: Text('최근 7일 본수면', style: theme.textTheme.titleMedium),
                ),
                Text(
                  '${rangeDate.format(week.days.first.date)} – ${rangeDate.format(week.days.last.date)}',
                  style: secondary,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            LatoMetricHeading(
              mean == null ? '—' : sleepEvidenceDuration(mean),
              '평균 · 관측 $dayCount/7일',
            ),
            const SizedBox(height: AppSpacing.xs),
            if (commonSource != null)
              Text(commonSource.label, style: secondary),
            if (goal case final target?)
              Text('현재 수면 목표 ${formatSleepDuration(target)}'),
            if (sources.length > 1) const Text('날짜별로 워치와 일지 출처가 달라요.'),
            if (dayCount == 0)
              _EvidenceRow(title: '수면 일지 작성', onTap: onRecord)
            else if (dayCount < 4)
              const Text('관측일이 적어 추세를 판단하기 어려워요.'),
            Divider(
              height: AppSpacing.xxl,
              thickness: 0,
              color: theme.colorScheme.outlineVariant,
            ),
            for (final day in week.days)
              _AnalysisDay(
                day: day,
                dateLabel: shortDate.format(day.date),
                sharedSource: commonSource != null,
                maxMicros: maxMicros,
                goalMicros: goalMicros,
                onTap: () => onOpen(day.date),
              ),
            LatoInsightsSection(
              snapshot: snapshot,
              date: date,
              database: evidence.store.journal.database,
            ),
          ],
        );
      },
    ),
  );
}

class _AnalysisDay extends StatelessWidget {
  const _AnalysisDay({
    required this.day,
    required this.dateLabel,
    required this.sharedSource,
    required this.maxMicros,
    required this.goalMicros,
    required this.onTap,
  });

  final DaySleepEvidence day;
  final String dateLabel;
  final bool sharedSource;
  final int maxMicros;
  final int? goalMicros;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reading = day.representative;
    final label = reading != null
        ? sleepMeasurementLabel(reading)
        : day.choiceUnavailable
        ? '선택한 출처 없음'
        : day.partialDiary != null
        ? '취침·기상 기록됨 · 평균 제외'
        : '확인된 수면량 없음';
    final bar = reading == null || maxMicros == 0
        ? null
        : _SleepDurationBar(
            fraction: reading.total!.inMicroseconds / maxMicros,
            goalFraction: goalMicros == null ? null : goalMicros! / maxMicros,
          );
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return LayoutBuilder(
      builder: (context, bounds) {
        // All days use the same track width, including weeks with mixed sources.
        if (!sharedSource || bounds.maxWidth < 300 * scale) {
          return _EvidenceRow(
            title: dateLabel,
            subtitle: sharedSource && reading != null
                ? sleepEvidenceDuration(reading.total!)
                : label,
            subtitleSemantics: label,
            onTap: onTap,
            indicator: bar == null
                ? null
                : ExcludeSemantics(
                    child: FractionallySizedBox(
                      alignment: AlignmentDirectional.centerStart,
                      widthFactor: .65,
                      child: bar,
                    ),
                  ),
          );
        }
        final type = theme.textTheme.bodyMedium?.copyWith(
          fontFeatures: const [FontFeature.tabularFigures()],
        );
        return Semantics(
          button: true,
          label:
              '${MaterialLocalizations.of(context).formatMediumDate(day.date)}, $label',
          onTap: onTap,
          excludeSemantics: true,
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Row(
                children: [
                  SizedBox(
                    width: 88 * scale,
                    child: Text(dateLabel, style: type),
                  ),
                  if (reading == null)
                    Expanded(
                      child: Text(
                        label,
                        textAlign: TextAlign.end,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  else ...[
                    Expanded(child: bar ?? const SizedBox.shrink()),
                    SizedBox(
                      width: 96 * scale,
                      child: Text(
                        sleepEvidenceDuration(reading.total!),
                        textAlign: TextAlign.end,
                        style: type?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                  const SizedBox(width: AppSpacing.xs),
                  Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: theme.colorScheme.outline,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SleepDurationBar extends StatelessWidget {
  const _SleepDurationBar({required this.fraction, this.goalFraction});
  final double fraction;
  final double? goalFraction;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, bounds) => Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: LinearProgressIndicator(
              value: fraction,
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
              stopIndicatorRadius: 0,
              trackGap: 0,
              color: colors.primary.withValues(alpha: .8),
              backgroundColor: colors.primary.withValues(alpha: .10),
            ),
          ),
          if (goalFraction case final mark?)
            PositionedDirectional(
              top: 0,
              bottom: 0,
              start: bounds.maxWidth > 2 ? (bounds.maxWidth - 2) * mark : 0,
              child: SizedBox(
                key: const ValueKey('lato-sleep-goal-marker'),
                width: 2,
                child: ColoredBox(color: colors.onSurface),
              ),
            ),
        ],
      ),
    );
  }
}

class _EvidencePageBody extends StatelessWidget {
  const _EvidencePageBody({required this.child, this.scrollKey});
  final Widget child;
  final Key? scrollKey;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: ListView(
          key: scrollKey,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            AppSpacing.md,
            AppSpacing.page,
            AppSpacing.xxl,
          ),
          children: [child],
        ),
      ),
    ),
  );
}

class _EvidenceRow extends StatelessWidget {
  const _EvidenceRow({
    required this.title,
    this.subtitle,
    this.subtitleSemantics,
    this.selected,
    this.onTap,
    this.indicator,
    super.key,
  });

  final String title;
  final String? subtitle;
  final String? subtitleSemantics;
  final bool? selected;
  final VoidCallback? onTap;
  final Widget? indicator;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: onTap != null,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.bodyLarge),
                      if (subtitle != null && subtitle!.isNotEmpty)
                        Text(
                          subtitle!,
                          semanticsLabel: subtitleSemantics,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      if (indicator != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        indicator!,
                      ],
                    ],
                  ),
                ),
                if (selected == true)
                  const Icon(Icons.check)
                else if (onTap != null)
                  Icon(
                    selected == null
                        ? Icons.chevron_right
                        : Icons.radio_button_unchecked,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
