import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';

import '../application/sleep_editor_notifications.dart';

import 'package:uuid/uuid.dart';

import '../design/app_glass.dart';
import '../design/app_components.dart';
import '../design/app_spacing.dart';
import '../design/journal_button.dart';
import '../design/journal_disclosure.dart';
import '../application/sleep_write_service.dart';
import '../data/sleep_repository.dart';
import '../data/sleep_check_in_repository.dart';
import '../application/sleep_draft_submission.dart';
import '../data/sleep_entry_draft.dart';

import 'package:health_sleep/domain/sleep_date.dart';
import 'package:health_sleep/domain/sleep_timeline_order.dart';
import 'package:health_sleep/domain/sleep_awakening.dart';
import 'package:health_sleep/domain/sleep_session.dart';
import 'package:health_sleep/domain/sleep_check_in.dart';

import 'sleep_check_ins_editor.dart';
import 'sleep_date_time_field.dart';
import 'sleep_presentation_helpers.dart';
import 'sleep_rating_picker.dart';
import 'sleep_awakenings_editor.dart';
import 'sleep_planned_wake_date_field.dart';

import 'package:health_sleep/domain/sleep_entry_stage.dart';
import 'package:health_sleep/domain/sleep_home_action.dart';

import 'sleep_entry_widgets.dart';
import 'sleep_record_timeline.dart';

part 'sleep_entry_state.dart';
part 'sleep_entry_timeline.dart';

/// A tap belongs to the draft and stage the user saw, even if the database
/// changes while the editor opens.
typedef SleepQuickRecord = ({
  SleepEntryStage stage,
  DateTime at,
  String? draftId,
  bool wakeOnly,
});

bool canRecordSleepNow(DateTime wakeDate, DateTime now) =>
    localSleepDate(wakeDate) == suggestedWakeDateForRecordTime(now) ||
    localSleepDate(wakeDate) == localSleepDate(now);

class SleepJournalEditor extends StatefulWidget {
  const SleepJournalEditor({
    required this.drafts,
    required this.sessions,
    required this.checkIns,
    required this.submission,
    required this.writer,
    required this.onSaved,
    this.onExitAtRoot,
    this.notifications,
    this.sessionId,
    this.initialSleepDate,
    this.initialRecord,
    this.saveInitialWake = false,
    this.quickActionBuilder,
    this.continueRecording = false,
    this.floatingActions = false,
    this.chronologicalSteps = false,
    super.key,
  });

  final SleepEntryDraftRepository drafts;
  final SleepRepository sessions;
  final SleepCheckInRepository checkIns;
  final SleepDraftSubmissionService submission;
  final SleepWriteService writer;
  final SleepEditorNotifications? notifications;
  final VoidCallback onSaved;
  final VoidCallback? onExitAtRoot;
  final String? sessionId;

  /// Calendar date suggested by the diary for a new entry. A saved draft and
  /// the final wake timestamp still take precedence.
  final DateTime? initialSleepDate;
  final SleepQuickRecord? initialRecord;

  /// Only a button explicitly offering to save a wake time opts into this.
  /// Opening the editor or entering a wake time without a start stays manual.
  final bool saveInitialWake;
  final Widget Function(SleepEntryStage, VoidCallback)? quickActionBuilder;
  final bool continueRecording;
  final bool floatingActions;
  final bool chronologicalSteps;

  @override
  State<SleepJournalEditor> createState() => _SleepEntryScreenState();
}

class _SleepEntryScreenState extends _SleepEntryState {
  final _scrollController = ScrollController();
  final _issueFocus = FocusNode();
  final _issueKey = GlobalKey();
  final _morningRatingsKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    _issueFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.sessionId != null;
    final busy = _saving || _resetting;
    // Keep the home clock visible during a one-tap save. Validation or a
    // changed draft falls through to the normal, editable review screen.
    if (widget.saveInitialWake && (_loading || _saving || _allowExit)) {
      return PopScope<void>(
        canPop: _allowExit,
        child: const SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: LinearProgressIndicator(semanticsLabel: '기상 기록 저장 중'),
          ),
        ),
      );
    }
    return PopScope<void>(
      canPop: _canLeave,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_requestExit());
      },
      child: AppGlassScaffold(
        extendBodyBehindBottomNavigationBar: widget.floatingActions,
        appBar: AppGlassAppBar(
          title: Text(
            widget.continueRecording
                ? '수면 이어 기록'
                : isEditing
                ? '수면 기록 수정'
                : '수면 기록',
          ),
          actions: [
            if (!isEditing && _notifications?.enabled == true)
              ValueListenableBuilder<bool?>(
                valueListenable: _notifications!.permissionGranted,
                builder: (context, granted, _) => granted == true
                    ? const SizedBox.shrink()
                    : JournalButton.icon(
                        label: '수면 기록 알림 허용',
                        onPressed: busy
                            ? null
                            : _notifications.requestPermission,
                        icon: const Icon(Icons.notification_add_outlined),
                      ),
              ),
          ],
          leading: JournalButton.icon(
            label: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: busy ? null : _requestExit,
            icon: const Icon(Icons.arrow_back_ios_new),
            fallback: IconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: busy ? null : _requestExit,
              icon: const BackButtonIcon(),
            ),
          ),
        ),
        bottomNavigationBar: _loading || _loadFailed
            ? null
            : AbsorbPointer(
                absorbing: busy,
                child: SleepEntryFooter(
                  floating: widget.floatingActions,
                  nextAction: _nextAction(),
                  saveButton: _saveButton(
                    _finalWakeAt != null ||
                        (isEditing && !widget.continueRecording),
                  ),
                  status: isEditing
                      ? (_hasUnsavedEdits ? '저장하지 않은 수정 내용' : null)
                      : _draftStatus,
                  onReset: isEditing ? null : _resetDraft,
                  onReviewError:
                      _validationIssue != null || _saveFailure != null
                      ? () => unawaited(_reviewIssue())
                      : null,
                ),
              ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _loadFailed
            ? Center(
                child: SleepEntryWidth(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.page),
                    child: SleepEntryNotice(
                      message: '수면 기록을 불러오지 못했어요.',
                      onRetry: _retryLoad,
                    ),
                  ),
                ),
              )
            : AbsorbPointer(
                absorbing: busy,
                child: SafeArea(
                  bottom: false,
                  child: SleepEntryWidth(
                    child: Builder(
                      builder: (context) => ListView(
                        controller: _scrollController,
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.page,
                          AppSpacing.sm,
                          AppSpacing.page,
                          AppSpacing.xxl +
                              (widget.floatingActions
                                  ? MediaQuery.paddingOf(context).bottom
                                  : 0),
                        ),
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (_saveFailure != null)
                                _issueNotice(_saveFailure!),
                              ..._entryFields(
                                isEditing && !widget.continueRecording,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _issueNotice(String message) => Focus(
    focusNode: _issueFocus,
    child: SleepEntryNotice(key: _issueKey, message: message),
  );

  List<Widget> _issuesFor(Set<SleepDraftInput> inputs) {
    final issue = _validationIssue;
    return issue != null && inputs.contains(issue.input)
        ? [_issueNotice(issue.message)]
        : const [];
  }

  Future<void> _reviewIssue() async {
    final issue = _validationIssue;
    if (issue != null) {
      switch (issue.input) {
        case SleepDraftInput.entry:
        case SleepDraftInput.timing:
          break;
        case SleepDraftInput.awakenings:
        case SleepDraftInput.latency:
        case SleepDraftInput.melatonin:
          break;
        case SleepDraftInput.nap:
        case SleepDraftInput.firstWake:
          _disclosureController('sleep-details-disclosure').expand();
          await WidgetsBinding.instance.endOfFrame;
          if (!mounted) return;
          if (issue.input == SleepDraftInput.nap) {
            _disclosureController('sleep-preparation-details').expand();
          } else if (issue.input == SleepDraftInput.firstWake) {
            _disclosureController('sleep-morning-details').expand();
          }
      }
    }
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    final target = _issueKey.currentContext;
    if (target != null && target.mounted) {
      await Scrollable.ensureVisible(
        target,
        alignment: .15,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 200),
      );
      if (mounted) _issueFocus.requestFocus();
    }
  }

  Widget? _nextAction() {
    final builder = widget.quickActionBuilder;
    final stage = _stage;
    if (builder == null || !_canRecordNow(DateTime.now())) return null;
    return builder(stage, () => _recordNow(stage, DateTime.now()));
  }

  Widget _saveButton(bool primary) => JournalButton(
    key: const ValueKey('sleep-save'),
    kind: primary ? JournalButtonKind.primary : JournalButtonKind.outlined,
    label: _saving ? '저장 중' : '저장',
    onPressed: _saving || _resetting ? null : _save,
    icon: const Icon(Icons.check),
    busy: _saving,
  );

  List<Widget> _entryFields(bool isEditing) => [
    // The record date is the wake date, so a bedtime entry started in the
    // evening shows tomorrow. Say so next to the date.
    MergeSemantics(
      child: Wrap(
        spacing: AppSpacing.xs,
        children: [
          Text(
            formatSleepDate(_sleepDate),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            '· 기상일 기준',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    ),
    const SizedBox(height: AppSpacing.md),
    ..._issuesFor({SleepDraftInput.entry, SleepDraftInput.timing}),
    ..._recordTimeline(),
    const SizedBox(height: AppSpacing.md),
    ..._latencyFields(),
    const SizedBox(height: AppSpacing.lg),
    _title('중간 각성'),
    ..._issuesFor({SleepDraftInput.awakenings}),
    SleepAwakeningsEditor(
      awakenings: _awakenings,
      defaultDate: _finalWakeAt ?? _plannedWakeAt ?? DateTime.now(),
      showGuidance: false,
      allowRecordNow: true,
      onChanged: (values) => _change(() {
        _awakenings = values;
        _awakeningCount = null;
        _awakeMinutesTotal = null;
        _awakeCustom = false;
        _awakeController.clear();
      }),
    ),
    if (widget.submission.preserveUnknownAwakeTime &&
        _finalWakeAt != null &&
        _awakenings.isEmpty &&
        (_awakeningCount ?? 0) == 0 &&
        !_awakeCustom &&
        (_awakeMinutesTotal ?? 0) == 0)
      CheckboxListTile(
        key: const ValueKey('sleep-no-awakenings'),
        contentPadding: EdgeInsets.zero,
        title: const Text('중간에 깨지 않았어요'),
        subtitle: const Text('기억나지 않으면 비워 두세요.'),
        value: _awakeMinutesTotal == 0,
        onChanged: (checked) => _change(() {
          _awakeningCount = checked == true ? 0 : null;
          _awakeMinutesTotal = checked == true ? 0 : null;
        }),
      ),
    if (_awakenings.isNotEmpty ||
        _awakeningCount != null ||
        _awakeMinutesTotal != null)
      Padding(
        padding: const EdgeInsets.only(top: AppSpacing.sm),
        child: Wrap(
          spacing: AppSpacing.lg,
          runSpacing: AppSpacing.sm,
          children: [
            Text(
              '${_awakenings.isEmpty ? _awakeningCount ?? 0 : _awakenings.length}회 (자동 계산)',
            ),
            Text(
              _recordedAwakeTime == null
                  ? '소요 시간 미입력'
                  : '${formatSleepDuration(_recordedAwakeTime)} (자동 합산)',
            ),
          ],
        ),
      ),
    if (_awakenings.isEmpty &&
        !(widget.submission.preserveUnknownAwakeTime &&
            _awakeMinutesTotal == 0 &&
            (_awakeningCount ?? 0) == 0) &&
        (_awakeningCount != null || _awakeMinutesTotal != null || _awakeCustom))
      const Text('이전 기록의 합계입니다. 각성을 추가하면 회차별로 계산해요.'),
    if (isEditing || _finalWakeAt != null) ..._morningRatings(),
    const SizedBox(height: AppSpacing.lg),
    JournalDisclosure(
      tileKey: const ValueKey('sleep-details-disclosure'),
      controller: _disclosureController('sleep-details-disclosure'),
      title: '상세 기록',
      subtitle: _detailsSummary,
      children: [
        if (_finalWakeAt == null &&
            _plannedWakeAt == null &&
            _plannedWakeDate == null)
          JournalButton(
            onPressed: _pickTemporarySleepDate,
            icon: const Icon(Icons.edit_calendar_outlined),
            label: '임시 날짜 변경',
          ),
        _preparationFields(),
        JournalDisclosure(
          tileKey: const ValueKey('sleep-morning-details'),
          controller: _disclosureController('sleep-morning-details'),
          title: '기상 후 추가 기록',
          subtitle: '첫 기상 · 아침 졸림과 피로 · 메모',
          children: [
            ..._issuesFor({SleepDraftInput.firstWake}),
            if (!isEditing && _finalWakeAt == null) ..._morningRatings(),
            SwitchListTile(
              title: const Text('첫 아침 기상 따로 기록'),
              value: _hasFirstWake,
              onChanged: (value) => _change(() {
                _hasFirstWake = value;
                if (!value) {
                  _firstMorningWakeAt = null;
                  _firstMorningWakeReason = null;
                }
              }),
            ),
            if (_hasFirstWake) ...[
              _timeField(
                '처음 깬 시각',
                _firstMorningWakeAt,
                (value) => _change(() => _firstMorningWakeAt = value),
                nextDay: true,
              ),
              _title('깬 이유'),
              _choices<String>(
                FirstMorningWakeReasons.labels,
                _firstMorningWakeReason,
                (value) => _change(() => _firstMorningWakeReason = value),
              ),
            ],
            SleepCheckInsEditor(
              sessionId: _existing?.id ?? _draftSessionId,
              type: SleepCheckInType.morning,
              checkIns: _checkIns,
              finalWakeAt: _finalWakeAt,
              legacySleepiness: _existing?.morningSleepiness,
              onChanged: (values) => _change(() => _checkIns = values),
            ),
            TextField(
              controller: _noteController,
              onChanged: _textChanged,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: '메모 (선택)',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ],
    ),
    JournalDisclosure(
      tileKey: const ValueKey('sleep-daytime-details'),
      controller: _disclosureController('sleep-daytime-details'),
      title: '낮 상태',
      subtitle:
          '${_checkIns.where((entry) => entry.type == SleepCheckInType.daytime).length}회 기록 · 기상 후 컨디션',
      children: [
        SleepCheckInsEditor(
          sessionId: _existing?.id ?? _draftSessionId,
          type: SleepCheckInType.daytime,
          checkIns: _checkIns,
          finalWakeAt: _finalWakeAt,
          onChanged: (values) => _change(() => _checkIns = values),
        ),
      ],
    ),
  ];

  String get _detailsSummary {
    final recorded = <String>[
      if (_hasNap) '낮잠 기록됨',
      if (_hasFirstWake) '첫 기상 기록됨',
      if (_hasDisturbance) '평소와 다른 요인 기록됨',
      if (_noteController.text.isNotEmpty) '메모 있음',
    ];
    return recorded.isEmpty ? '수면 계획 · 낮잠 · 컨디션 · 메모' : recorded.join(' · ');
  }

  List<Widget> _morningRatings() => [
    const SizedBox(height: AppSpacing.md),
    Padding(
      key: _morningRatingsKey,
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Text('아침 평가', style: Theme.of(context).textTheme.bodySmall),
    ),
    SleepRatingPicker(
      key: const ValueKey('sleep-quality-rating'),
      label: '수면 만족도',
      value: _subjectiveSleepQuality,
      meanings: sleepQualityMeanings,
      onChanged: (value) => _change(() => _subjectiveSleepQuality = value),
    ),
    const SizedBox(height: AppSpacing.md),
    SleepRatingPicker(
      key: const ValueKey('sleep-refreshment-rating'),
      label: '기상 직후 개운함',
      value: _morningRefreshment,
      meanings: morningRefreshmentMeanings,
      onChanged: (value) => _change(() => _morningRefreshment = value),
    ),
  ];

  Widget _preparationFields() => JournalDisclosure(
    tileKey: const ValueKey('sleep-preparation-details'),
    controller: _disclosureController('sleep-preparation-details'),
    title: '추가 기록',
    subtitle: '수면 계획 · 낮잠 · 평소와 다른 요인',
    children: [
      ..._issuesFor({SleepDraftInput.nap}),
      SleepPlannedWakeDateField(
        date:
            _plannedWakeDate ??
            _plannedWakeAt ??
            suggestedWakeDateForRecordTime(DateTime.now()),
        isManual: _plannedWakeDate != null,
        onChanged: _changePlannedWakeDate,
      ),
      _timeField(
        '목표 기상 시각',
        _plannedWakeAt,
        (value) => _change(() {
          _plannedWakeAt = value;
          _plannedWakeDate = value == null ? null : localSleepDate(value);
          _plannedWakeWasEntered = value != null;
        }),
        nextDay: true,
        defaultDate: _plannedWakeDate,
      ),
      if (_hasDuplicateTargetWakeDate)
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.md,
            top: AppSpacing.xs,
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '이미 기상 기록이 있는 날짜입니다.',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ),
      SwitchListTile(
        title: const Text('낮잠'),
        value: _hasNap,
        onChanged: (value) => _change(() {
          _hasNap = value;
          if (!value) {
            _napController.clear();
            _napEndAt = null;
          }
        }),
      ),
      if (_hasNap) ...[
        _numberField(_napController, '낮잠 시간 (분)'),
        _timeField(
          '낮잠 종료 시각',
          _napEndAt,
          (value) => _change(() => _napEndAt = value),
          nextDay: true,
        ),
      ],
      SwitchListTile(
        title: const Text('평소와 다른 요인'),
        value: _hasDisturbance,
        onChanged: (value) => _change(() {
          _hasDisturbance = value;
          if (!value) _disturbanceTags.clear();
        }),
      ),
      if (_hasDisturbance)
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final entry in SleepDisturbanceTags.labels.entries)
              _disturbanceChoice(entry.key, entry.value),
          ],
        ),
    ],
  );

  Widget _disturbanceChoice(String tag, String label) {
    final selected = _disturbanceTags.contains(tag);
    void toggle() => _change(() {
      if (selected) {
        _disturbanceTags.remove(tag);
      } else {
        _disturbanceTags.add(tag);
      }
    });
    return JournalButton(
      label: label,
      selected: selected,
      onPressed: toggle,
      fallback: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => toggle(),
      ),
    );
  }

  Widget _title(String value) => Padding(
    padding: const EdgeInsets.fromLTRB(0, 16, 0, 8),
    child: Semantics(header: true, child: AppSectionHeader(value)),
  );

  Widget _timeField(
    String label,
    DateTime? value,
    ValueChanged<DateTime?> onChanged, {
    bool nextDay = false,
    DateTime? defaultDate,
  }) {
    final now = DateTime.now();
    final day = nextDay
        ? suggestedWakeDateForRecordTime(now)
        : localSleepDate(now);
    return SleepDateTimeField(
      label: label,
      value: value,
      defaultDate: defaultDate ?? day,
      onChanged: onChanged,
    );
  }

  Widget _numberField(
    TextEditingController controller,
    String label, {
    bool decimal = false,
  }) => TextField(
    controller: controller,
    onChanged: _textChanged,
    keyboardType: TextInputType.numberWithOptions(decimal: decimal),
    textInputAction: TextInputAction.done,
    onSubmitted: (_) => FocusScope.of(context).unfocus(),
    decoration: InputDecoration(labelText: label),
  );

  Future<void> _pickTemporarySleepDate() async {
    final selected = await pickSleepDate(context, initial: _temporarySleepDate);
    if (selected == null || !mounted) return;
    _change(() {
      _temporarySleepDate = DateTime(
        selected.year,
        selected.month,
        selected.day,
      );
    });
  }

  Widget _choices<T>(
    Map<T, String> labels,
    T? selected,
    ValueChanged<T?> onChanged,
  ) => Wrap(
    spacing: 8,
    runSpacing: 4,
    children: [
      for (final entry in labels.entries)
        AppChoiceChip(
          label: entry.value,
          selected: selected == entry.key,
          onSelected: (chosen) => onChanged(chosen ? entry.key : null),
        ),
    ],
  );

  @override
  void _error(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _resetDraft() async {
    if (widget.sessionId != null || _resetting) return;
    setState(() => _resetting = true);
    try {
      await _flushDraft();
      final existingDraft = await _draftRepository.read();
      if (!mounted) return;
      if (existingDraft != null) {
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('작성 중인 내용을 모두 지울까요?'),
            actions: [
              JournalButton(
                onPressed: () => Navigator.of(context).pop(false),
                label: '취소',
              ),
              JournalButton(
                kind: JournalButtonKind.primary,
                destructive: true,
                onPressed: () => Navigator.of(context).pop(true),
                label: '초기화',
              ),
            ],
          ),
        );
        if (confirmed != true || !mounted) return;
      }
      _textDebounce?.cancel();
      await _draftWrites;
      await _draftRepository.delete();
      if (!mounted) return;
      setState(() {
        _restoreDraft(
          SleepEntryDraft(
            sessionId: const Uuid().v4(),
            sleepDate: _initialSleepDate,
          ),
        );
        _draftTouched = false;
        _draftSubmitted = false;
        _draftStatus = null;
        _lastQueuedDraft = null;
        _validationIssue = null;
        _saveFailure = null;
      });
      _loadReusableDefaults();
    } catch (_) {
      if (mounted) _error('입력 내용을 초기화하지 못했어요. 다시 시도해 주세요.');
    } finally {
      if (mounted) setState(() => _resetting = false);
    }
  }

  @override
  Future<void> _save() async {
    if (_saving || _resetting) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _validationIssue = null;
      _saveFailure = null;
    });
    try {
      if (widget.sessionId == null) {
        await _flushDraft();
        final result = await widget.submission.submit(_draftSessionId);
        if (!mounted) return;
        switch (result) {
          case SleepDraftSubmissionResult.changed:
            setState(
              () => _saveFailure = '저장 중 입력값이 변경됐어요. 작성 중인 내용을 확인해 주세요.',
            );
            unawaited(_reviewIssue());
            return;
          case SleepDraftSubmissionResult.missing:
            setState(() => _saveFailure = '작성 중인 기록이 이미 처리됐어요.');
            unawaited(_reviewIssue());
            return;
          case SleepDraftSubmissionResult.complete:
            _draftTouched = false;
            _lastQueuedDraft = null;
        }
      } else {
        final session = sleepSessionFromDraft(
          _captureDraft(),
          existing: _existing,
          preserveUnknownAwakeTime: widget.submission.preserveUnknownAwakeTime,
        );
        await widget.writer.updateSleepSession(session, checkIns: _checkIns);
      }
      if (!mounted) return;
      setState(() {
        _allowExit = true;
        _editBaseline = _editSnapshot();
      });
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
      _error('저장 완료');
      widget.onSaved();
    } on SleepDraftValidationException catch (error) {
      if (mounted) {
        setState(() => _validationIssue = error);
        unawaited(_reviewIssue());
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saveFailure = '기록을 저장하지 못했어요. 입력은 유지됩니다. 다시 시도해 주세요.');
        unawaited(_reviewIssue());
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
        unawaited(_refreshDraftFromStore());
      }
    }
  }
}
