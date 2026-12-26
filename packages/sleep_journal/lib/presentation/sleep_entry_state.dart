part of 'sleep_entry_screen.dart';

/// Owns entry values, draft persistence, and interruption recovery.
abstract class _SleepEntryState extends State<SleepJournalEditor>
    with WidgetsBindingObserver {
  final _latencyController = TextEditingController();
  final _awakeController = TextEditingController();
  final _napController = TextEditingController();
  final _melatoninController = TextEditingController();
  final _noteController = TextEditingController();

  DateTime get _initialSleepDate {
    final day = widget.initialSleepDate;
    return day == null
        ? suggestedWakeDateForRecordTime(
            widget.initialRecord?.at ?? DateTime.now(),
          )
        : DateTime(day.year, day.month, day.day);
  }

  late DateTime _temporarySleepDate = _initialSleepDate;
  DateTime? _bedEnteredAt;
  DateTime? _attemptSleepAt;
  DateTime? _firstMorningWakeAt;
  String? _firstMorningWakeReason;
  DateTime? _finalWakeAt;
  DateTime? _outOfBedAt;
  DateTime? _plannedWakeAt;
  DateTime? _plannedWakeDate;
  bool _plannedWakeWasEntered = false;
  DateTime? _melatoninTakenAt;
  DateTime? _napEndAt;
  int? _sleepLatencyMinutes;
  int? _awakeningCount;
  int? _awakeMinutesTotal;
  List<SleepAwakening> _awakenings = const [];
  int? _subjectiveSleepQuality;
  int? _morningRefreshment;
  List<SleepCheckIn> _checkIns = const [];
  bool _latencyCustom = false;
  bool _awakeCustom = false;
  bool _hasFirstWake = false;
  bool _hasNap = false;
  bool _hasDisturbance = false;
  final _disturbanceTags = <String>{};
  SleepSession? _existing;
  DateTime get _sleepDate => resolveSleepDate(
    temporaryDate: _temporarySleepDate,
    finalWakeAt: _finalWakeAt,
    plannedWakeAt: _plannedWakeAt,
    plannedWakeDate: _plannedWakeDate,
  );
  bool _loading = false;
  bool _loadFailed = false;
  bool _saving = false;
  bool _resetting = false;
  bool _allowExit = false;
  bool _confirmingExit = false;
  String? _editBaseline;
  SleepDraftValidationException? _validationIssue;
  String? _saveFailure;

  bool get _hasUnsavedEdits =>
      widget.sessionId != null &&
      _editBaseline != null &&
      _editBaseline != _editSnapshot();

  String _editSnapshot() {
    final values = _captureDraft().toJson();
    values['disturbanceTags'] = _disturbanceTags.toList()..sort();
    return jsonEncode(values);
  }

  bool get _canLeave =>
      _allowExit ||
      (!_saving &&
          !_resetting &&
          (widget.sessionId != null
              ? !_hasUnsavedEdits
              : !_draftTouched ||
                    (_draftStatus == '임시저장 완료' &&
                        !_draftWriteFailed &&
                        _textDebounce?.isActive != true)));

  Future<void> _requestExit() async {
    if (_saving || _resetting || _confirmingExit) return;
    _confirmingExit = true;
    try {
      if (_hasUnsavedEdits) {
        final discard = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('수정 내용을 버릴까요?'),
            content: const Text('아직 저장하지 않은 변경 사항이 있습니다.'),
            actions: [
              JournalButton(
                onPressed: () => Navigator.of(context).pop(false),
                label: '계속 수정',
              ),
              JournalButton(
                destructive: true,
                onPressed: () => Navigator.of(context).pop(true),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                label: '버리고 나가기',
              ),
            ],
          ),
        );
        if (discard != true || !mounted) return;
      } else if (widget.sessionId == null && _draftTouched) {
        try {
          await _flushDraft();
        } catch (_) {
          if (mounted) {
            setState(() => _saveFailure = '임시저장하지 못했어요. 다시 저장한 뒤 나가주세요.');
          }
          return;
        }
      }
      if (!mounted) return;
      setState(() => _allowExit = true);
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
      final navigator = Navigator.of(context);
      if (navigator.canPop()) {
        navigator.pop();
      } else {
        widget.onExitAtRoot?.call();
      }
    } finally {
      _confirmingExit = false;
    }
  }

  Future<void> _retryLoad() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    if (widget.sessionId case final id?) {
      await _loadSession(id);
    } else {
      await _loadDraft();
    }
  }

  List<SleepSession> _savedSessions = const [];
  bool _draftTouched = false;
  bool _draftSubmitted = false;
  String _draftSessionId = const Uuid().v4();
  late final SleepEntryDraftRepository _draftRepository;
  late final SleepEditorNotifications? _notifications;
  Future<void> _draftWrites = Future<void>.value();
  Timer? _textDebounce;
  bool _draftWriteFailed = false;
  String? _draftStatus;
  SleepEntryDraft? _lastQueuedDraft;
  StreamSubscription<SleepEntryDraft?>? _draftSubscription;
  bool _refreshingDraft = false;
  bool _refreshAgain = false;
  int _editorRevision = 0;
  final _disclosureControllers = <String, ExpansibleController>{};

  // Keep expansion across scrolling without sharing a PageStorage value with
  // the scroll positions inside TextFields. These controllers are UI-only.
  ExpansibleController _disclosureController(String id) =>
      _disclosureControllers.putIfAbsent(id, ExpansibleController.new);

  SleepEntryStage get _stage => SleepEntryStage.derive(
    bedEnteredAt: _bedEnteredAt,
    attemptSleepAt: _attemptSleepAt,
    finalWakeAt: _finalWakeAt,
    subjectiveSleepQuality: _subjectiveSleepQuality,
    morningRefreshment: _morningRefreshment,
  );

  Duration? get _recordedAwakeTime {
    if (_awakenings.isNotEmpty) return calculateRecordedAwakeTime(_awakenings);
    final minutes = _awakeCustom
        ? int.tryParse(_awakeController.text.trim())
        : _awakeMinutesTotal;
    if (minutes == null) {
      return (_awakeningCount ?? 0) == 0 ? Duration.zero : null;
    }
    return minutes < 0 ? null : Duration(minutes: minutes);
  }

  void _changePlannedWakeDate(DateTime? selected) => _change(() {
    _plannedWakeDate = selected == null ? null : localSleepDate(selected);
    final previous = _plannedWakeAt;
    if (previous != null) {
      final date =
          _plannedWakeDate ?? suggestedWakeDateForRecordTime(DateTime.now());
      _plannedWakeAt = DateTime(
        date.year,
        date.month,
        date.day,
        previous.hour,
        previous.minute,
      );
      if (selected != null) _plannedWakeWasEntered = true;
    }
  });

  bool get _hasDuplicateTargetWakeDate {
    final plannedWakeAt = _plannedWakeAt ?? _plannedWakeDate;
    return plannedWakeAt != null &&
        hasExistingSleepDate(
          plannedWakeAt,
          _savedSessions,
          excludingSessionId: widget.sessionId,
        );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _draftRepository = widget.drafts;
    _notifications = widget.notifications;
    if (widget.sessionId case final id?) {
      _loading = true;
      _loadSession(id);
    } else {
      _loading = true;
      _notifications?.registerEditor(_flushDraft);
      _loadDraft();
    }
  }

  Future<void> _loadDraft() async {
    try {
      await widget.submission.reconcileSubmittedDraft();
      final draft = await _draftRepository.read();
      _lastQueuedDraft = draft;
      final savedSessions = await widget.sessions.getAll();
      if (!mounted) return;
      if (draft == null) {
        setState(() {
          _savedSessions = savedSessions;
          _loading = false;
        });
        _loadReusableDefaults();
      } else {
        setState(() {
          _savedSessions = savedSessions;
          _restoreDraft(draft);
          _draftStatus = '임시저장 완료';
          _loading = false;
        });
      }
      _applyInitialRecord(draft?.sessionId);
      _draftSubscription = _draftRepository.watch().listen(
        (_) => unawaited(_refreshDraftFromStore()),
        onError: (Object _) {},
      );
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _loadFailed = true;
        });
      }
    }
  }

  void _restoreDraft(SleepEntryDraft draft) {
    _draftTouched = true;
    _draftSubmitted = draft.submitted;
    _draftSessionId = draft.sessionId;
    _temporarySleepDate = draft.sleepDate;
    _bedEnteredAt = draft.bedEnteredAt;
    _attemptSleepAt = draft.attemptSleepAt;
    _sleepLatencyMinutes = draft.sleepLatencyMinutes;
    _latencyController.text = draft.latencyText;
    _latencyCustom = draft.latencyCustom;
    _firstMorningWakeAt = draft.firstMorningWakeAt;
    _firstMorningWakeReason = draft.firstMorningWakeReason;
    _hasFirstWake = draft.hasFirstWake;
    _finalWakeAt = draft.finalWakeAt;
    _outOfBedAt = draft.outOfBedAt;
    _plannedWakeAt = draft.plannedWakeAt;
    _plannedWakeDate = draft.plannedWakeDate;
    _plannedWakeWasEntered = draft.plannedWakeWasEntered;
    _melatoninTakenAt = draft.melatoninTakenAt;
    _melatoninController.text = draft.melatoninText;
    _awakeningCount = draft.awakeningCount;
    _awakeMinutesTotal = draft.awakeMinutesTotal;
    _awakenings = List.of(draft.awakenings);
    _awakeController.text = draft.awakeText;
    _awakeCustom = draft.awakeCustom;
    _hasNap = draft.hasNap;
    _napController.text = draft.napText;
    _napEndAt = draft.napEndAt;
    _subjectiveSleepQuality = draft.subjectiveSleepQuality;
    _morningRefreshment = draft.morningRefreshment;
    _checkIns = List.of(draft.checkIns);
    _hasDisturbance = draft.hasDisturbance;
    _disturbanceTags
      ..clear()
      ..addAll(draft.disturbanceTags);
    _noteController.text = draft.note;
  }

  SleepEntryDraft _captureDraft() => SleepEntryDraft(
    sessionId: _existing?.id ?? _draftSessionId,
    sleepDate: _sleepDate,
    bedEnteredAt: _bedEnteredAt,
    attemptSleepAt: _attemptSleepAt,
    sleepLatencyMinutes: _sleepLatencyMinutes,
    latencyText: _latencyController.text,
    latencyCustom: _latencyCustom,
    firstMorningWakeAt: _firstMorningWakeAt,
    firstMorningWakeReason: _firstMorningWakeReason,
    hasFirstWake: _hasFirstWake,
    finalWakeAt: _finalWakeAt,
    outOfBedAt: _outOfBedAt,
    plannedWakeAt: _plannedWakeAt,
    plannedWakeDate: _plannedWakeDate,
    plannedWakeWasEntered: _plannedWakeWasEntered,
    melatoninTakenAt: _melatoninTakenAt,
    melatoninText: _melatoninController.text,
    awakeningCount: _awakeningCount,
    awakeMinutesTotal: _awakeMinutesTotal,
    awakenings: List.of(_awakenings),
    awakeText: _awakeController.text,
    awakeCustom: _awakeCustom,
    hasNap: _hasNap,
    napText: _napController.text,
    napEndAt: _napEndAt,
    subjectiveSleepQuality: _subjectiveSleepQuality,
    morningRefreshment: _morningRefreshment,
    checkIns: List.of(_checkIns),
    hasDisturbance: _hasDisturbance,
    disturbanceTags: _disturbanceTags.toList(),
    note: _noteController.text,
    submitted: _draftSubmitted,
  );

  bool _initialRecordHandled = false;
  DateTime? _lastQuickTap;

  bool _canRecordNow(DateTime at) =>
      (widget.sessionId == null || widget.continueRecording) &&
      widget.initialSleepDate == null &&
      _stage.quickActionLabel != null &&
      canRecordSleepNow(_sleepDate, at) &&
      !(_bedEnteredAt?.isAfter(at) ?? false) &&
      !(_attemptSleepAt?.isAfter(at) ?? false);

  void _applyInitialRecord(String? draftId) {
    final tap = widget.initialRecord;
    if (tap == null || _initialRecordHandled) return;
    _initialRecordHandled = true;
    if (tap.draftId == draftId &&
        _recordNow(tap.stage, tap.at, wakeOnly: tap.wakeOnly)) {
      if (widget.saveInitialWake &&
          tap.stage == SleepEntryStage.inProgress &&
          !tap.wakeOnly) {
        unawaited(_save());
      }
      return;
    }
    _error('기록이 바뀌었어요. 시각을 확인해 주세요.');
  }

  bool _recordNow(SleepEntryStage stage, DateTime at, {bool wakeOnly = false}) {
    if (_saving || _resetting || stage != _stage || !_canRecordNow(at)) {
      return false;
    }
    if (_lastQuickTap != null &&
        at.difference(_lastQuickTap!) < const Duration(milliseconds: 450)) {
      return false;
    }
    _lastQuickTap = at;
    _change(() {
      if (wakeOnly) {
        _finalWakeAt = at;
        return;
      }
      switch (stage) {
        case SleepEntryStage.notStarted:
          _bedEnteredAt = at;
        case SleepEntryStage.inBed:
          _attemptSleepAt = at;
        case SleepEntryStage.inProgress:
          _finalWakeAt = at;
        case SleepEntryStage.morningCheckIn:
        case SleepEntryStage.completed:
          break;
      }
    });
    return true;
  }

  void _change(VoidCallback change) {
    setState(() {
      change();
      _validationIssue = null;
      _saveFailure = null;
      if (widget.sessionId == null) _draftStatus = '임시저장 중…';
    });
    if (widget.sessionId != null) return;
    _editorRevision++;
    _draftTouched = true;
    _draftSubmitted = false;
    _queueDraftSave();
  }

  void _textChanged(String _) {
    setState(() {
      _validationIssue = null;
      _saveFailure = null;
      if (widget.sessionId == null) _draftStatus = '임시저장 중…';
    });
    if (widget.sessionId != null) return;
    _editorRevision++;
    _draftTouched = true;
    _draftSubmitted = false;
    _textDebounce?.cancel();
    _textDebounce = Timer(const Duration(milliseconds: 400), _queueDraftSave);
  }

  void _queueDraftSave() {
    if (widget.sessionId != null || !_draftTouched || _loading) return;
    final snapshot = _captureDraft();
    final revision = _editorRevision;
    _draftWrites = _draftWrites
        .then((_) async {
          // Advance the merge baseline only after a successful write. A failed
          // first write must remain retryable, including edits queued behind it.
          final saved = await _draftRepository.saveChanges(
            snapshot,
            previous: _lastQueuedDraft,
          );
          if (saved != null && saved.sessionId == snapshot.sessionId) {
            _lastQueuedDraft = snapshot;
          }
        })
        .then(
          (_) {
            _draftWriteFailed = false;
            if (mounted && revision == _editorRevision) {
              setState(() => _draftStatus = '임시저장 완료');
            }
          },
          onError: (Object _) {
            _draftWriteFailed = true;
            if (mounted && revision == _editorRevision) {
              setState(() => _draftStatus = '임시저장 실패');
              _error('임시 보관에 실패했어요. 입력 내용을 확인해 주세요.');
            }
          },
        );
  }

  Future<void> _refreshDraftFromStore() async {
    if (widget.sessionId != null ||
        !mounted ||
        _loading ||
        _saving ||
        _resetting) {
      return;
    }
    if (_refreshingDraft) {
      _refreshAgain = true;
      return;
    }
    _refreshingDraft = true;
    try {
      do {
        _refreshAgain = false;
        final revision = _editorRevision;
        await _flushDraft();
        final latest = await _draftRepository.read();
        if (!mounted || _saving || _resetting) return;
        if (revision != _editorRevision) {
          _refreshAgain = true;
          continue;
        }
        if (latest == null && _lastQueuedDraft != null) {
          setState(() {
            _restoreDraft(
              SleepEntryDraft(
                sessionId: const Uuid().v4(),
                sleepDate: _initialSleepDate,
              ),
            );
            _draftTouched = false;
            _draftSubmitted = false;
            _lastQueuedDraft = null;
          });
          unawaited(_loadReusableDefaults());
        } else if (latest != null) {
          final changed =
              jsonEncode(latest.toJson()) !=
              jsonEncode(_captureDraft().toJson());
          _lastQueuedDraft = latest;
          if (changed) setState(() => _restoreDraft(latest));
        }
      } while (_refreshAgain);
    } catch (_) {
      // Saving errors are surfaced by _queueDraftSave; retain the editor values.
    } finally {
      _refreshingDraft = false;
    }
  }

  Future<void> _flushDraft() async {
    _textDebounce?.cancel();
    _queueDraftSave();
    await _draftWrites;
    if (_draftWriteFailed) throw StateError('Draft write failed');
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_resetting) return;
    if (state == AppLifecycleState.resumed && widget.sessionId == null) {
      unawaited(_refreshDraftFromStore());
    }
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _textDebounce?.cancel();
      _queueDraftSave();
    }
  }

  Future<void> _loadSession(String id) async {
    try {
      final session = await widget.sessions.getById(id);
      final savedSessions = await widget.sessions.getAll();
      final checkIns = await widget.checkIns.getForSession(id);
      if (!mounted) return;
      setState(() {
        _savedSessions = savedSessions;
        _loading = false;
        if (session == null) {
          _loadFailed = true;
        } else {
          _existing = session;
          _checkIns = checkIns;
          _temporarySleepDate = session.sleepDate;
          _bedEnteredAt = session.bedEnteredAt;
          _attemptSleepAt = session.attemptSleepAt;
          _sleepLatencyMinutes = session.sleepLatencyMinutes;
          _latencyCustom =
              _sleepLatencyMinutes != null &&
              !const [5, 10, 20, 30, 45, 60].contains(_sleepLatencyMinutes);
          _latencyController.text = _latencyCustom
              ? _sleepLatencyMinutes.toString()
              : '';
          _firstMorningWakeAt = session.firstMorningWakeAt;
          _firstMorningWakeReason = session.firstMorningWakeReason;
          _hasFirstWake = session.firstMorningWakeAt != null;
          _finalWakeAt = session.finalWakeAt;
          _outOfBedAt = session.outOfBedAt;
          _plannedWakeAt = session.plannedWakeAt;
          _plannedWakeDate = session.plannedWakeDate;
          _melatoninTakenAt = session.melatoninTakenAt;
          _melatoninController.text = session.melatoninMg?.toString() ?? '';
          _awakeningCount = session.awakeningCount;
          _awakeMinutesTotal = session.awakeMinutesTotal;
          _awakenings = List.of(session.awakenings);
          _awakeCustom =
              _awakeMinutesTotal != null &&
              !const [0, 10, 20, 30, 60].contains(_awakeMinutesTotal);
          _awakeController.text = _awakeCustom
              ? _awakeMinutesTotal.toString()
              : '';
          _hasNap = session.napMinutes != null || session.napEndAt != null;
          _napController.text = session.napMinutes?.toString() ?? '';
          _napEndAt = session.napEndAt;
          _subjectiveSleepQuality = session.subjectiveSleepQuality;
          _morningRefreshment = session.morningRefreshment;
          _disturbanceTags
            ..clear()
            ..addAll(session.disturbanceTags);
          _hasDisturbance = _disturbanceTags.isNotEmpty;
          _noteController.text = session.note ?? '';
          _editBaseline = _editSnapshot();
        }
      });
      if (session != null && widget.continueRecording) {
        _applyInitialRecord(null);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _loadFailed = true;
        });
      }
    }
  }

  Future<void> _loadReusableDefaults() async {
    if (widget.initialSleepDate != null) return;
    try {
      final sessions = await widget.sessions.getAll();
      final previousWake = sessions
          .where((session) => session.plannedWakeAt != null)
          .firstOrNull
          ?.plannedWakeAt;
      final previousMelatoninDose = sessions
          .where(
            (session) =>
                session.melatoninMg != null &&
                session.melatoninMg!.isFinite &&
                session.melatoninMg! > 0,
          )
          .firstOrNull
          ?.melatoninMg;
      if (!mounted) return;
      final shouldReuseWake = _plannedWakeAt == null && previousWake != null;
      final shouldReuseDose =
          _melatoninController.text.trim().isEmpty &&
          previousMelatoninDose != null;
      if (!shouldReuseWake && !shouldReuseDose) return;
      setState(() {
        if (_plannedWakeAt == null && previousWake != null) {
          final wakeDate =
              _plannedWakeDate ??
              suggestedWakeDateForRecordTime(DateTime.now());
          _plannedWakeAt = DateTime(
            wakeDate.year,
            wakeDate.month,
            wakeDate.day,
            previousWake.hour,
            previousWake.minute,
          );
          _plannedWakeWasEntered = false;
        }
        if (_melatoninController.text.trim().isEmpty &&
            previousMelatoninDose != null) {
          _melatoninController.text = previousMelatoninDose.toString();
        }
      });
      if (_draftTouched) _queueDraftSave();
    } catch (_) {
      // Default reuse is optional; saving still works without it.
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _textDebounce?.cancel();
    _queueDraftSave();
    unawaited(_draftSubscription?.cancel());
    if (widget.sessionId == null) {
      _notifications?.unregisterEditor(_flushDraft);
    }
    _latencyController.dispose();
    _awakeController.dispose();
    _napController.dispose();
    _melatoninController.dispose();
    _noteController.dispose();
    for (final controller in _disclosureControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _error(String message);
  Future<void> _save();
}
