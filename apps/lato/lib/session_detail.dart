import 'package:flutter/material.dart';
import 'package:health_sleep/health_sleep.dart';
import 'package:intl/intl.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';
import 'package:sleep_journal/presentation/sleep_presentation_helpers.dart';

import 'journal.dart';
import 'lato_layout.dart';
import 'lato_symbol.dart';
import 'sleep_evidence.dart';
import 'sleep_evidence_screen.dart';
import 'sleep_timeline.dart';

String sleepSummary(SleepSession session, {bool compact = false}) {
  final measurement = SleepMeasurement.diary(session, DateTime.now());
  if (compact && measurement.upperBound == null) {
    // The diary row already lists each available timestamp beneath the title.
    final total = measurement.total;
    return total == null ? '내 일지' : '내 일지  ·  ${sleepEvidenceDuration(total)}';
  }
  if (measurement.total != null || measurement.upperBound != null) {
    return sleepMeasurementLabel(measurement);
  }
  final bed = session.bedEnteredAt;
  return bed == null
      ? '내 기록 기준 수면 미확인'
      : '침대에 들어옴  ${DateFormat('HH:mm').format(bed.toLocal())}';
}

class SessionDetail extends StatelessWidget {
  const SessionDetail({
    required this.session,
    required this.journal,
    super.key,
  });

  final SleepSession session;
  final LatoJournal journal;

  Future<void> _remove(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('이 수면 기록을 삭제할까요?'),
        content: const Text(
          '일지 안에 작성한 체크인도 함께 지워져요. 따로 남긴 추가 정보와 체감, 워치 원본은 보관돼요.',
        ),
        actions: [
          JournalButton(
            onPressed: () => Navigator.pop(dialog, false),
            label: '취소',
          ),
          JournalButton(
            destructive: true,
            onPressed: () => Navigator.pop(dialog, true),
            label: '삭제',
          ),
        ],
      ),
    );
    if (!context.mounted || confirmed != true) return;
    try {
      await journal.writer.deleteSleepSession(session.id);
      if (context.mounted) Navigator.pop(context);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('삭제하지 못했어요. 다시 시도해 주세요.')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final time = DateFormat('M월 d일 HH:mm');
    final latency = calculateSleepLatency(session);
    final awake = calculateAwakeTime(session);
    final measurement = SleepMeasurement.diary(session, DateTime.now());
    final efficiency = measurement.total == null
        ? null
        : calculateSleepEfficiency(session);
    final timeline = SleepTimeline.forDiary(session);
    final values = <String, String?>{
      '잠드는 데 걸린 시간': latency == null ? null : formatSleepDuration(latency),
      '중간에 깬 시간': awake == null ? null : formatSleepDuration(awake),
      if (session.subjectiveSleepQuality != null)
        '수면 만족도': sleepQualityMeanings[session.subjectiveSleepQuality],
      if (session.morningRefreshment != null)
        '기상 직후 개운함': morningRefreshmentMeanings[session.morningRefreshment],
    };
    return LatoScaffold(
      title: '수면 상세',
      actions: [
        JournalButton.icon(
          label: '기록 삭제',
          destructive: true,
          icon: const Icon(Icons.delete_outline),
          onPressed: () => _remove(context),
        ),
      ],
      body: LatoList(
        children: [
          Text(
            formatSleepDate(session.sleepDate),
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(sleepSummary(session), style: theme.textTheme.headlineSmall),
          if (efficiency != null)
            Text('수면 효율 ${efficiency.toStringAsFixed(1)}% · 내 기록 기준'),
          const SizedBox(height: AppSpacing.lg),
          JournalButton(
            kind: JournalButtonKind.primary,
            icon: const LatoActionIcon(LatoGlyph.pencil, Icons.edit_outlined),
            onPressed: () => Navigator.pop(context, true),
            label: '기록 수정',
          ),
          const SizedBox(height: AppSpacing.xxl),
          LatoListSection(
            title: '수동 일지',
            children: [
              for (final event in timeline.recorded)
                LatoListRow(
                  title: event.label,
                  subtitle: [
                    time.format(event.at!.toLocal()),
                    ?event.detail,
                  ].join(' · '),
                ),
              for (final item in values.entries)
                LatoListRow(title: item.key, subtitle: item.value ?? '미기록'),
              if (session.note case final note?)
                LatoListRow(title: '메모', subtitle: note),
            ],
          ),
        ],
      ),
    );
  }
}
