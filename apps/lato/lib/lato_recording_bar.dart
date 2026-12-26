import 'package:flutter/material.dart';
import 'package:health_sleep/health_sleep.dart';
import 'package:intl/intl.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';
import 'package:sleep_journal/presentation/sleep_entry_screen.dart';

import 'journal.dart';
import 'lato_colors.dart';
import 'lato_symbol.dart';

class LatoRecordingBar extends StatefulWidget {
  const LatoRecordingBar({
    required this.journal,
    required this.onOpen,
    this.onWatchSupplement,
    super.key,
  });

  final LatoJournal journal;
  final Future<void> Function(String?, SleepQuickRecord?) onOpen;
  final VoidCallback? onWatchSupplement;

  @override
  State<LatoRecordingBar> createState() => _LatoRecordingBarState();
}

class _LatoRecordingBarState extends State<LatoRecordingBar> {
  late var _sessions = widget.journal.sessions.watchAll();
  late var _draft = widget.journal.drafts.watch();
  bool _opening = false;

  Future<void> _open(String? id, [SleepQuickRecord? tap]) async {
    if (_opening) return;
    _opening = true;
    try {
      await widget.onOpen(id, tap);
    } finally {
      _opening = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).scaffoldBackgroundColor;
    return ColoredBox(
      color: base,
      child: SafeArea(
        bottom: false,
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.page,
                AppSpacing.md,
                AppSpacing.page,
                AppSpacing.sm,
              ),
              child: StreamBuilder<List<SleepSession>>(
                stream: _sessions,
                builder: (context, sessions) => StreamBuilder<SleepEntryDraft?>(
                  stream: _draft,
                  builder: (context, draft) {
                    if (sessions.hasError || draft.hasError) {
                      return JournalButton(
                        label: '작성 중인 기록 다시 불러오기',
                        icon: const Icon(Icons.refresh),
                        onPressed: () => setState(() {
                          _sessions = widget.journal.sessions.watchAll();
                          _draft = widget.journal.drafts.watch();
                        }),
                      );
                    }
                    if (!sessions.hasData ||
                        draft.connectionState == ConnectionState.waiting) {
                      return const LinearProgressIndicator(
                        semanticsLabel: '초안 확인 중',
                      );
                    }
                    return _actions(context, sessions.requireData, draft.data);
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _actions(
    BuildContext context,
    List<SleepSession> sessions,
    SleepEntryDraft? entry,
  ) {
    final now = DateTime.now();
    final draft = entry?.submitted == false ? entry : null;
    final action = SleepHomeAction.resolve(
      draft: draft,
      sessions: sessions,
      now: now,
    );
    final newNight = draft == null && action.stage == SleepEntryStage.completed;
    final id = newNight ? null : action.sessionId;
    final stage = newNight ? SleepEntryStage.notStarted : action.stage;
    final session = id == null
        ? null
        : sessions.where((s) => s.id == id).firstOrNull;
    final bed = draft?.bedEnteredAt ?? session?.bedEnteredAt;
    final attempt = draft?.attemptSleepAt ?? session?.attemptSleepAt;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final secondarySurface = colors.surfaceContainer;
    final secondaryEdge = BorderSide(
      color: colors.onSurface.withValues(
        alpha: theme.brightness == Brightness.dark ? .13 : .07,
      ),
      width: .8,
    );
    Widget manualEntry(String? sessionId) => SizedBox.square(
      dimension: 56,
      child: JournalButton.icon(
        key: const ValueKey('lato-open-journal'),
        label: '시간 직접 입력',
        icon: const LatoActionIcon(LatoGlyph.pencil, Icons.edit_outlined),
        style: IconButton.styleFrom(
          backgroundColor: secondarySurface,
          side: secondaryEdge,
          foregroundColor: colors.primary,
        ),
        onPressed: () => _open(sessionId),
      ),
    );
    if (widget.onWatchSupplement != null &&
        draft == null &&
        (session == null || session.finalWakeAt != null)) {
      return Row(
        children: [
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: JournalButton(
                key: const ValueKey('watch-supplement'),
                kind: JournalButtonKind.primary,
                label: '추가 정보 기록',
                icon: const LatoActionIcon(LatoGlyph.plus, Icons.add),
                onPressed: widget.onWatchSupplement,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          manualEntry(action.sessionId),
        ],
      );
    }
    final historical =
        draft != null && !canRecordSleepNow(draft.sleepDate, now);
    if (historical ||
        stage.quickActionLabel == null ||
        (bed?.isAfter(now) ?? false) ||
        (attempt?.isAfter(now) ?? false)) {
      return SizedBox(
        width: double.infinity,
        child: JournalButton(
          key: const ValueKey('lato-open-journal'),
          icon: const LatoActionIcon(LatoGlyph.pencil, Icons.edit_outlined),
          kind: JournalButtonKind.primary,
          label: !historical && stage == SleepEntryStage.morningCheckIn
              ? '아침 컨디션 남기기'
              : '잠 기록 이어쓰기',
          onPressed: () => _open(id),
        ),
      );
    }
    void record({bool wakeOnly = false}) => _open(id, (
      stage: stage,
      at: DateTime.now(),
      draftId: draft?.sessionId,
      wakeOnly: wakeOnly,
    ));

    final showWakeLabel =
        MediaQuery.sizeOf(context).width >= 390 &&
        MediaQuery.textScalerOf(context).scale(16) <= 17;
    final last = attempt ?? bed;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (last != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(
              '${attempt == null ? '누운 시각' : '잠을 청한 시각'}  ${DateFormat('HH:mm').format(last.toLocal())}',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
        Row(
          children: [
            Expanded(
              child: LatoRecordButton(
                key: const ValueKey('lato-record-now'),
                stage: stage,
                saveWake: true,
                onPressed: record,
              ),
            ),
            if (stage != SleepEntryStage.inProgress) ...[
              const SizedBox(width: AppSpacing.sm),
              SizedBox(
                key: const ValueKey('lato-wake-only'),
                height: 56,
                width: showWakeLabel ? null : 56,
                child: showWakeLabel
                    ? JournalButton(
                        label: '기상',
                        accessibilityLabel: '지금 기상 시각 기록',
                        kind: JournalButtonKind.outlined,
                        icon: const LatoActionIcon(
                          LatoGlyph.wake,
                          Icons.wb_sunny_outlined,
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                          ),
                          side: secondaryEdge,
                          backgroundColor: secondarySurface,
                        ),
                        onPressed: () => record(wakeOnly: true),
                      )
                    : JournalButton.icon(
                        label: '지금 기상 시각 기록',
                        icon: const LatoActionIcon(
                          LatoGlyph.wake,
                          Icons.wb_sunny_outlined,
                        ),
                        style: IconButton.styleFrom(
                          foregroundColor: colors.primary,
                          side: secondaryEdge,
                          backgroundColor: secondarySurface,
                        ),
                        onPressed: () => record(wakeOnly: true),
                      ),
              ),
            ],
            const SizedBox(width: AppSpacing.sm),
            manualEntry(id),
          ],
        ),
      ],
    );
  }
}

class LatoRecordButton extends StatelessWidget {
  const LatoRecordButton({
    required this.stage,
    required this.onPressed,
    this.saveWake = false,
    super.key,
  });

  final SleepEntryStage stage;
  final bool saveWake;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final bedtime = LatoColors.of(context);
    final wake = stage == SleepEntryStage.inProgress;
    final (label, icon) = switch (stage) {
      SleepEntryStage.notStarted => (
        '지금 누웠어요',
        const LatoActionIcon(LatoGlyph.bed, Icons.bed_outlined),
      ),
      SleepEntryStage.inBed => (
        '지금 잠을 청해요',
        const LatoActionIcon(LatoGlyph.moon, Icons.bedtime_outlined),
      ),
      SleepEntryStage.inProgress => (
        saveWake ? '지금 기상하고 저장' : '지금 일어났어요',
        const LatoActionIcon(LatoGlyph.wake, Icons.wb_sunny_outlined),
      ),
      _ => throw StateError('No timestamp for $stage'),
    };
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: JournalButton(
        label: label,
        kind: wake ? JournalButtonKind.primary : JournalButtonKind.bedtime,
        icon: icon,
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          textStyle: Theme.of(context).textTheme.titleMedium,
          backgroundColor: wake ? null : bedtime.bedtime,
          foregroundColor: wake ? null : bedtime.onBedtime,
        ),
        onPressed: onPressed,
      ),
    );
  }
}
