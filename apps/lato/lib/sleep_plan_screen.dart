import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:sleep_journal/design/app_components.dart';
import 'package:sleep_journal/design/app_glass.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';
import 'package:sleep_journal/presentation/sleep_presentation_helpers.dart';

import 'lato_symbol.dart';
import 'pilot_daily.dart' show PilotDailyStore;
import 'sleep_evidence_store.dart';
import 'sleep_plan.dart';
import 'sleep_plan_store.dart';

part 'sleep_plan_editor.dart';

// A confirmed early wake completes this morning's plan, even before its
// target. A nap or an ambiguous set of intervals cannot advance the date.
SleepPlanSchedule _upcomingSchedule(
  SleepPlan plan,
  DateTime now,
  SleepEvidenceController evidence,
) {
  final today = evidence.snapshot?.day(now);
  final wake = today?.wakeForPlan;
  return SleepPlanSchedule.resolve(
    plan,
    now,
    evidence.snapshot?.records.sessions ?? const [],
    wokeToday:
        wake != null &&
        !wake.isAfter(now) &&
        DateUtils.isSameDay(wake.toLocal(), now.toLocal()),
  );
}

String formatPlanClock(int minute) =>
    '${(minute ~/ 60).toString().padLeft(2, '0')}:${(minute % 60).toString().padLeft(2, '0')}';

String _planDateTime(DateTime value) => DateFormat('M월 d일 HH:mm').format(value);

class SleepPlanLink extends StatelessWidget {
  const SleepPlanLink({
    required this.plan,
    required this.now,
    required this.evidence,
    required this.onOpen,
    super.key,
  });

  final SleepPlan plan;
  final DateTime now;
  final SleepEvidenceController evidence;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: evidence,
    builder: (context, _) {
      final schedule = _upcomingSchedule(plan, now, evidence);
      final attempt = schedule.attemptAt;
      return AppSurface(
        onTap: onOpen,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('수면 계획 · 목표 ${formatSleepDuration(plan.goal)}'),
                  Text(
                    attempt == null
                        ? '수면 시도 시각 미정'
                        : '수면 시도 ${_planDateTime(attempt)}',
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      );
    },
  );
}

class SleepPlanOverview extends StatelessWidget {
  const SleepPlanOverview({
    required this.plan,
    required this.now,
    required this.store,
    required this.evidence,
    required this.onEdit,
    required this.onStartRecording,
    super.key,
  });

  final SleepPlan? plan;
  final DateTime now;
  final SleepPlanStore store;
  final SleepEvidenceController evidence;
  final VoidCallback onEdit;
  final VoidCallback onStartRecording;

  @override
  Widget build(BuildContext context) => _PlanPage(
    scrollKey: const PageStorageKey('lato-sleep-plan'),
    children: [
      if (plan case final saved?) ...[
        const AppSectionHeader('다음 수면 계획'),
        ListenableBuilder(
          listenable: evidence,
          builder: (context, _) => _PlanScheduleSummary(
            plan: saved,
            schedule: _upcomingSchedule(saved, now, evidence),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        JournalButton(label: '계획 편집', onPressed: onEdit),
        const SizedBox(height: AppSpacing.xxl),
        const AppSectionHeader('취침 준비 루틴'),
        if (saved.routines.isEmpty)
          const Text('계획 편집에서 취침 전에 할 일을 추가할 수 있어요.')
        else
          ListenableBuilder(
            listenable: evidence,
            builder: (context, _) {
              final wake = _upcomingSchedule(saved, now, evidence).wakeAt;
              return _RoutineChecklist(
                key: ValueKey(wake),
                wakeAt: wake,
                plan: saved,
                store: store,
              );
            },
          ),
      ] else ...[
        const AppSectionHeader('수면 목표를 정해 보세요'),
        const Text('목표 수면량과 기상 시각을 정하면 수면을 시도할 시각을 계산할 수 있어요.'),
        const SizedBox(height: AppSpacing.md),
        JournalButton(
          label: '목표 설정',
          kind: JournalButtonKind.primary,
          onPressed: onEdit,
        ),
      ],
      const SizedBox(height: AppSpacing.xxl),
      JournalButton(
        label: '취침 기록으로 이동',
        icon: const LatoActionIcon(LatoGlyph.moon, Icons.bedtime_outlined),
        onPressed: onStartRecording,
      ),
    ],
  );
}

class _PlanScheduleSummary extends StatelessWidget {
  const _PlanScheduleSummary({required this.plan, required this.schedule});
  final SleepPlan plan;
  final SleepPlanSchedule schedule;

  @override
  Widget build(BuildContext context) => AppSurface(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('목표 수면량 ${formatSleepDuration(plan.goal)}'),
        Text('목표 기상 ${_planDateTime(schedule.wakeAt)}'),
        const SizedBox(height: AppSpacing.md),
        Text('수면을 시도할 시각', style: Theme.of(context).textTheme.titleMedium),
        Text(
          schedule.attemptAt == null
              ? '미정'
              : _planDateTime(schedule.attemptAt!),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text('예상 입면 ${_estimateLabel(schedule.latency)}'),
        Text('예상 중간 각성 ${_estimateLabel(schedule.awake)}'),
        if (schedule.exceedsDay)
          const Text('목표와 예상 시간이 24시간 이상이에요. 계획을 조정해 주세요.'),
      ],
    ),
  );

  String _estimateLabel(SleepPlanEstimate estimate) {
    final minutes = estimate.minutes;
    if (minutes == null) return '미정 · 최근 유효 일지 ${estimate.observedDays}일';
    final source = estimate.manual
        ? '직접 입력'
        : '최근 일지 ${estimate.observedDays}일 평균';
    return '${formatSleepDuration(Duration(minutes: minutes))} · $source';
  }
}

class _RoutineChecklist extends StatefulWidget {
  const _RoutineChecklist({
    required this.wakeAt,
    required this.plan,
    required this.store,
    super.key,
  });
  final DateTime wakeAt;
  final SleepPlan plan;
  final SleepPlanStore store;

  @override
  State<_RoutineChecklist> createState() => _RoutineChecklistState();
}

class _RoutineChecklistState extends State<_RoutineChecklist> {
  late var _answers = _load();
  final _saving = <String>{};

  Future<Map<String, bool>> _load() async => {
    for (final item in await widget.store.answersBetween(
      widget.wakeAt,
      widget.wakeAt,
    ))
      item.id: item.done,
  };

  Future<void> _toggle(SleepRoutineItem item, bool? done) async {
    if (_saving.contains(item.id)) return;
    setState(() => _saving.add(item.id));
    try {
      await widget.store.setAnswer(widget.wakeAt, item.id, done);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('루틴 상태를 저장하지 못했어요. 다시 선택해 주세요.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving.remove(item.id);
          _answers = _load();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, bool>>(
    future: _answers,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return JournalButton(
          label: '루틴 다시 불러오기',
          onPressed: () => setState(() => _answers = _load()),
        );
      }
      final answers = snapshot.data;
      if (answers == null) {
        return const LinearProgressIndicator(semanticsLabel: '루틴 불러오는 중');
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('${DateFormat('M월 d일').format(widget.wakeAt)} 기상 계획'),
          for (final item in widget.plan.routines)
            _tile(
              item,
              answers[item.id],
              !_saving.contains(item.id) &&
                  snapshot.connectionState == ConnectionState.done,
            ),
        ],
      );
    },
  );

  Widget _tile(SleepRoutineItem item, bool? answer, bool enabled) {
    final skipped = answer == false;
    final check = CheckboxListTile(
      key: ValueKey('lato-routine-${item.id}'),
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(item.title),
      subtitle: item.minuteOfDay == null
          ? null
          : Text(formatPlanClock(item.minuteOfDay!)),
      value: answer == true,
      onChanged: enabled
          ? (checked) => _toggle(item, checked == true ? true : null)
          : null,
    );
    final skip = Semantics(
      selected: skipped,
      child: TextButton(
        key: ValueKey('lato-routine-skip-${item.id}'),
        onPressed: enabled ? () => _toggle(item, skipped ? null : false) : null,
        child: Text(
          skipped ? '건너뜀 취소' : '건너뛰기',
          semanticsLabel: '${item.title} ${skipped ? '건너뜀 취소' : '건너뛰기'}',
        ),
      ),
    );
    if (MediaQuery.textScalerOf(context).scale(16) > 20) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [check, skip],
      );
    }
    return Row(
      children: [
        Expanded(child: check),
        skip,
      ],
    );
  }
}

class _PlanPage extends StatelessWidget {
  const _PlanPage({
    required this.children,
    this.scrollKey,
    this.shrinkWrap = false,
  });
  final List<Widget> children;
  final Key? scrollKey;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Align(
      alignment: Alignment.topCenter,
      heightFactor: shrinkWrap ? 1 : null,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: ListView(
          key: scrollKey,
          shrinkWrap: shrinkWrap,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            AppSpacing.md,
            AppSpacing.page,
            AppSpacing.xxl,
          ),
          children: children,
        ),
      ),
    ),
  );
}
