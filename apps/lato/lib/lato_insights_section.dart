import 'package:flutter/material.dart';
import 'package:sleep_journal/data/sleep_database.dart' show SleepAppDatabase;
import 'package:sleep_journal/design/app_spacing.dart';

import 'lato_insights.dart';
import 'pilot_week.dart';
import 'sleep_evidence.dart';
import 'sleep_plan_store.dart';

class LatoInsightsSection extends StatefulWidget {
  const LatoInsightsSection({
    required this.snapshot,
    required this.date,
    required this.database,
    super.key,
  });

  final SleepEvidenceSnapshot snapshot;
  final DateTime date;
  final SleepAppDatabase database;

  @override
  State<LatoInsightsSection> createState() => _LatoInsightsSectionState();
}

class _LatoInsightsSectionState extends State<LatoInsightsSection> {
  late LatoInsights _insights;
  Future<List<RoutineComparison>>? _routines;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(LatoInsightsSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.snapshot != widget.snapshot ||
        oldWidget.date != widget.date ||
        oldWidget.database != widget.database) {
      _load();
    }
  }

  void _load() {
    final insights = _insights = LatoInsights.from(
      widget.snapshot,
      widget.date,
    );
    _routines = insights.bands.isEmpty
        ? null
        : SleepPlanStore(widget.database)
              .answersBetween(insights.start, insights.end)
              .then(insights.compareRoutines);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final caption = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final rows = _insights.bands.entries.where((entry) => entry.value.ready);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Divider(
          height: AppSpacing.xxl,
          thickness: 0,
          color: theme.colorScheme.outlineVariant,
        ),
        Semantics(
          header: true,
          child: Text('본수면과 컨디션 · 최근 28일', style: theme.textTheme.titleMedium),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (rows.isEmpty)
          Text(
            '같은 수면 시간대에 개운함이나 낮 졸림을 $minimumSummaryDays일 이상 남기면 비교할 수 있어요.',
            style: caption,
          )
        else
          for (final row in rows) _row(context, row.key.label, row.value),
        if (_routines case final future?)
          FutureBuilder<List<RoutineComparison>>(
            future: future,
            builder: (context, result) {
              if (result.hasError) {
                return TextButton(
                  onPressed: () => setState(_load),
                  child: const Text('루틴 비교 다시 불러오기'),
                );
              }
              if (result.connectionState != ConnectionState.done ||
                  result.requireData.isEmpty) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final pair in result.requireData) ...[
                    const SizedBox(height: AppSpacing.lg),
                    Text(pair.title, style: theme.textTheme.titleMedium),
                    _row(context, '실천한 날', pair.done),
                    _row(context, '건너뛴 날', pair.skipped),
                  ],
                ],
              );
            },
          ),
        if (rows.isNotEmpty || _routines != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            '본수면에 연결된 아침 개운함과 기상 4~8시간 뒤 졸림을 비교해요. '
            '항목별 $minimumSummaryDays일 이상 기록한 점수의 중앙값이며, 원인을 뜻하지 않아요.',
            style: caption,
          ),
        ],
      ],
    );
  }

  Widget _row(BuildContext context, String label, FeelingSummary scores) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.xl,
            runSpacing: AppSpacing.xs,
            children: [
              for (final score in [scores.morning, scores.daytime])
                if (score.median case final median?)
                  Text(
                    '${score.metric == ReviewMetric.refreshment ? '개운함' : '졸림'} '
                    '${reviewNumber(median)}점 · ${score.included.length}일',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
            ],
          ),
        ],
      ),
    );
  }
}
