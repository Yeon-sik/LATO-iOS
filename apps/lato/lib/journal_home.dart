import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:health_sleep/health_sleep.dart';
import 'package:intl/intl.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:sleep_journal/data/sleep_database.dart' show NewerDatabaseError;
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';
import 'package:sleep_journal/presentation/sleep_entry_screen.dart';

import 'apple_watch_screen.dart';
import 'daily_sleep_view.dart';
import 'journal.dart';
import 'lato_calendar.dart';
import 'lato_clock_face.dart';
import 'lato_diary.dart';
import 'lato_layout.dart';
import 'lato_night_sky.dart';
import 'lato_recording_bar.dart';
import 'lato_selection.dart';
import 'lato_symbol.dart';
import 'lato_today.dart';
import 'pilot_controls.dart';
import 'pilot_settings_screen.dart';
import 'pilot_week_screen.dart';
import 'session_detail.dart';
import 'sleep_evidence.dart';
import 'sleep_evidence_screen.dart';
import 'sleep_evidence_store.dart';
import 'sleep_plan.dart';
import 'sleep_plan_screen.dart';
import 'sleep_plan_store.dart';
import 'sleep_supplement.dart';
import 'sleep_supplement_editor.dart';

enum _Tab {
  today('오늘', LatoGlyph.today),
  diary('일지', LatoGlyph.diary),
  review('돌아보기', LatoGlyph.review),
  settings('설정', LatoGlyph.settings);

  const _Tab(this.label, this.glyph);
  final String label;
  final LatoGlyph glyph;

  Widget symbol({bool active = false}) =>
      LatoSymbol(glyph, selected: active, size: 27);
}

enum _ReviewPage {
  week('주간'),
  analysis('분석'),
  plan('개선');

  const _ReviewPage(this.label);
  final String label;
}

class JournalHome extends StatefulWidget {
  const JournalHome({
    required this.journal,
    required this.appearance,
    required this.onAppearanceChanged,
    this.personalSettings,
    this.accountSettings,
    this.onOpenRetry,
    super.key,
  });

  final LatoJournal journal;
  final LatoAppearance appearance;
  final Future<void> Function(LatoAppearance) onAppearanceChanged;
  final WidgetBuilder? personalSettings;
  final WidgetBuilder? accountSettings;
  final VoidCallback? onOpenRetry;

  @override
  State<JournalHome> createState() => _JournalHomeState();
}

class _JournalHomeState extends State<JournalHome> with WidgetsBindingObserver {
  static const _todayChannel = MethodChannel('lato/today');
  late final _controls = PilotControls(widget.journal);
  late final _evidence = SleepEvidenceController(
    SleepEvidenceStore(widget.journal),
  );
  late final _planStore = SleepPlanStore(widget.journal.database);
  late Future<bool> _started = _controls.started;
  _Tab _tab = _Tab.today;
  _ReviewPage _reviewPage = _ReviewPage.week;
  bool _starting = false;
  bool _settingsBusy = false;
  int _revision = 0;
  String? _startError;
  String? _watchError;
  Timer? _rollover;
  DateTime _today = DateUtils.dateOnly(DateTime.now());
  DateTime? _diaryDate;
  bool _weeklyDiary = false;
  DateTime? _reviewWeek;
  DateTime _planClock = DateTime.now();
  SleepPlan? _plan;
  bool _loadingPlan = true;
  bool _planLoadFailed = false;

  void _scheduleDayChange({bool rebuild = false}) {
    _rollover?.cancel();
    final now = DateTime.now();
    final date = DateUtils.dateOnly(now);
    final changedDay = date != _today;
    if (rebuild || changedDay) {
      setState(() {
        _today = date;
        _planClock = now;
      });
    }
    if (changedDay) unawaited(_evidence.refresh());
    final midnight = DateTime(now.year, now.month, now.day + 1);
    final evening = DateTime(now.year, now.month, now.day, 18);
    final nextBoundary = now.isBefore(evening) ? evening : midnight;
    final wake = _plan?.nextWakeAfter(now);
    final next = wake != null && wake.isBefore(nextBoundary)
        ? wake
        : nextBoundary;
    _rollover = Timer(
      next.difference(now),
      () => _scheduleDayChange(rebuild: true),
    );
  }

  Future<void> _loadPlan() async {
    try {
      final saved = await _planStore.load();
      if (!mounted) return;
      setState(() {
        _plan = saved;
        _planClock = DateTime.now();
        _planLoadFailed = false;
        _loadingPlan = false;
      });
      _scheduleDayChange();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _plan = null;
        _planLoadFailed = true;
        _loadingPlan = false;
      });
    }
  }

  Future<void> _openPlanEditor() async {
    final saved = await Navigator.of(context).push<SleepPlan>(
      MaterialPageRoute(
        builder: (_) => SleepPlanEditor(
          plan: _plan,
          store: _planStore,
          evidence: _evidence,
        ),
      ),
    );
    if (!mounted || saved == null) return;
    setState(() {
      _plan = saved;
      _planClock = DateTime.now();
    });
    _scheduleDayChange();
  }

  void _recordsChanged() {
    if (!mounted) return;
    setState(() {
      _revision++;
      _planClock = DateTime.now();
    });
    unawaited(_evidence.refresh());
  }

  void _recordsErased() {
    _recordsChanged();
    setState(() {
      _plan = null;
      _loadingPlan = true;
    });
    unawaited(_loadPlan());
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _todayChannel.setMethodCallHandler((call) async {
      if (call.method == 'showToday' &&
          mounted &&
          !_settingsBusy &&
          ModalRoute.of(context)?.isCurrent == true) {
        _select(_Tab.today.index);
      }
    });
    widget.journal.appleWatch.changes.addListener(_evidence.refresh);
    unawaited(_evidence.refresh());
    unawaited(_loadPlan());
    _scheduleDayChange();
    _refreshWatch();
  }

  @override
  void dispose() {
    _todayChannel.setMethodCallHandler(null);
    _rollover?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    widget.journal.appleWatch.changes.removeListener(_evidence.refresh);
    _evidence.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _scheduleDayChange(rebuild: true);
      unawaited(_evidence.refresh());
      _refreshWatch();
    }
  }

  Future<void> _refreshWatch() async {
    if (!latoSupportsSleepImport) return;
    try {
      await widget.journal.appleWatch.refreshIfConnected();
      if (mounted && _watchError != null) setState(() => _watchError = null);
    } catch (_) {
      if (mounted) {
        setState(() => _watchError = '워치 기록을 갱신하지 못했어요. 설정에서 다시 가져올 수 있어요.');
      }
    }
  }

  Future<void> _start({bool watch = false}) async {
    if (_starting) return;
    setState(() {
      _starting = true;
      _startError = null;
    });
    try {
      await _controls.start();
      if (!mounted) return;
      setState(() {
        _started = Future.value(true);
      });
      if (watch) {
        await Navigator.of(context).push<void>(
          MaterialPageRoute(
            builder: (_) => AppleWatchScreen(store: widget.journal.appleWatch),
          ),
        );
        if (mounted) setState(() => _revision++);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _startError = '시작 설정을 저장하지 못했어요. 다시 시도해 주세요.');
      }
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  Future<void> _openEditor({
    String? id,
    bool continueRecording = false,
    DateTime? initialSleepDate,
    SleepQuickRecord? initialRecord,
  }) async {
    final journal = widget.journal;
    final saveWake =
        initialRecord?.stage == SleepEntryStage.inProgress &&
        initialRecord?.wakeOnly == false;
    final watch = saveWake ? (Stopwatch()..start()) : null;
    if (saveWake) unawaited(_controls.record('wake_start'));
    Widget editor(BuildContext route) => SleepJournalEditor(
      sessionId: id,
      continueRecording: continueRecording,
      initialSleepDate: initialSleepDate,
      initialRecord: initialRecord,
      saveInitialWake: saveWake,
      quickActionBuilder: (stage, record) =>
          LatoRecordButton(stage: stage, onPressed: record),
      floatingActions: true,
      chronologicalSteps: true,
      drafts: journal.drafts,
      sessions: journal.sessions,
      checkIns: journal.checkIns,
      submission: journal.submission,
      writer: journal.writer,
      onSaved: () {
        if (watch != null) {
          unawaited(_controls.record('wake_saved', elapsed: watch.elapsed));
        }
        Navigator.of(route).pop();
      },
    );
    await Navigator.of(context).push<void>(
      saveWake
          ? PageRouteBuilder<void>(
              opaque: false,
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
              pageBuilder: (context, _, _) => editor(context),
            )
          : MaterialPageRoute<void>(builder: editor),
    );
    _recordsChanged();
  }

  Future<void> _addForDate(DateTime date) async {
    try {
      final draft = await widget.journal.drafts.read();
      if (!mounted) return;
      if (draft != null &&
          !draft.submitted &&
          !DateUtils.isSameDay(draft.sleepDate, date)) {
        final resume = await showDialog<bool>(
          context: context,
          builder: (dialog) => AlertDialog(
            title: const Text('이어서 쓸 잠 기록이 있어요'),
            content: const Text('다른 날짜의 초안을 먼저 마친 뒤 선택한 날의 기록을 추가할 수 있어요.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialog, false),
                child: const Text('닫기'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialog, true),
                child: const Text('이어서 쓰기'),
              ),
            ],
          ),
        );
        if (resume == true && mounted) await _openEditor();
        return;
      }
      await _openEditor(initialSleepDate: date);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('초안을 확인하지 못했어요. 잠금을 해제하고 다시 시도해 주세요.')),
        );
      }
    }
  }

  Future<void> _openDetail(SleepSession session) async {
    final edit = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) =>
            SessionDetail(session: session, journal: widget.journal),
      ),
    );
    if (!mounted) return;
    if (edit == true) {
      await _openEditor(id: session.id);
    } else {
      _recordsChanged();
    }
  }

  bool _openingSupplement = false;

  Future<void> _openSupplement(DateTime date) async {
    if (_openingSupplement) return;
    _openingSupplement = true;
    try {
      final store = SleepSupplementStore(widget.journal.database);
      final initial = await store.read(date);
      final snapshot = _evidence.snapshot ?? await _evidence.store.load();
      if (!mounted) return;
      final saved = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => SleepSupplementEditor(
            date: date,
            snapshot: snapshot,
            initial: initial,
            onSave: (value) => store.save(date, value),
          ),
        ),
      );
      if (saved == true) _recordsChanged();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('추가 정보를 열지 못했어요. 잠시 후 다시 시도해 주세요.')),
        );
      }
    } finally {
      _openingSupplement = false;
    }
  }

  Future<void> _openEvidence(DateTime date) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => SleepDayEvidenceScreen(
          date: date,
          evidence: _evidence,
          journal: widget.journal,
          onOpenSession: _openDetail,
          onSupplement: () => _openSupplement(date),
          onRecord: !date.isAfter(_today) ? () => _addForDate(date) : null,
        ),
      ),
    );
  }

  Widget _onboarding() => LatoScaffold(
    title: 'LATO',
    heading: const _LatoWordmark(),
    body: LatoList(
      children: [
        LatoClockFace(
          compact: true,
          diameter: (MediaQuery.sizeOf(context).height * .32).clamp(164, 282),
          center: const LatoNightSky(),
        ),
        const SizedBox(height: AppSpacing.xxl),
        Text(
          '잠들기 전부터\n아침까지',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          '워치를 연결하면 수면 시간을 가져와요.\n직접 기록하거나 필요한 정보만 더해도 돼요.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.xxl),
        JournalButton(
          key: const ValueKey('pilot-start'),
          label: '수동으로 시작',
          kind: JournalButtonKind.primary,
          onPressed: _starting ? null : () => _start(),
        ),
        if (latoSupportsSleepImport) ...[
          const SizedBox(height: AppSpacing.sm),
          JournalButton(
            label: '워치 연결 안내 보기',
            icon: const Icon(Icons.watch_outlined),
            onPressed: _starting ? null : () => _start(watch: true),
          ),
        ],
        if (_startError case final error?)
          Semantics(liveRegion: true, child: Text(error)),
        const SizedBox(height: AppSpacing.lg),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.lock_outline,
              size: 18,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                '기록은 이 기기에 저장돼요. 앱을 삭제하거나 기기를 바꾸기 전에 백업해 주세요.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );

  void _select(int index) {
    if (_settingsBusy || _tab.index == index) return;
    setState(() => _tab = _Tab.values[index]);
  }

  Widget _rail() => NavigationRail(
    selectedIndex: _tab.index,
    onDestinationSelected: _settingsBusy ? null : _select,
    scrollable: true,
    labelType: NavigationRailLabelType.all,
    indicatorColor: Theme.of(context).colorScheme.primaryContainer,
    destinations: [
      for (final tab in _Tab.values)
        NavigationRailDestination(
          icon: tab.symbol(),
          selectedIcon: tab.symbol(active: true),
          label: Text(tab.label),
        ),
    ],
  );

  Widget _navigation({required bool useRail}) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (_tab == _Tab.today)
        ListenableBuilder(
          listenable: _evidence,
          builder: (context, _) {
            final date = suggestedWakeDateForRecordTime(_planClock);
            final day = _evidence.snapshot?.day(date);
            final watch =
                day?.representative?.source == SleepEvidenceSource.watch;
            return LatoRecordingBar(
              journal: widget.journal,
              onWatchSupplement: watch ? () => _openSupplement(date) : null,
              onOpen: (id, tap) => _openEditor(
                id: id,
                continueRecording: id != null,
                initialRecord: tap,
              ),
            );
          },
        ),
      if (!useRail) _tabs(),
    ],
  );

  Widget _tabs() {
    final colors = Theme.of(context).colorScheme;
    final highContrast = MediaQuery.highContrastOf(context);
    final selectedInk = highContrast ? colors.onPrimary : colors.primary;
    final compact =
        MediaQuery.sizeOf(context).width < 350 ||
        MediaQuery.textScalerOf(context).scale(12) > 16;
    return AbsorbPointer(
      absorbing: _settingsBusy,
      child: latoIsIOS
          ? SafeArea(
              top: false,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: GlassTabBar.bottom(
                  selectedIndex: _tab.index,
                  onTabSelected: _select,
                  quality: GlassQuality.standard,
                  backgroundQuality: GlassQuality.standard,
                  interactionBehavior: _glassInteraction,
                  horizontalPadding: AppSpacing.md,
                  verticalPadding: AppSpacing.sm,
                  barHeight:
                      64.0 +
                      (MediaQuery.textScalerOf(context).scale(12) - 12).clamp(
                        0,
                        28,
                      ),
                  labelFontSize: 12,
                  selectedIconColor: selectedInk,
                  selectedLabelColor: selectedInk,
                  unselectedIconColor: colors.onSurfaceVariant,
                  unselectedLabelColor: colors.onSurfaceVariant,
                  indicatorColor: highContrast
                      ? colors.primary
                      : colors.primaryContainer,
                  magnification: MediaQuery.disableAnimationsOf(context)
                      ? 1
                      : 1.05,
                  glowOpacity: 0,
                  tabs: [
                    for (final tab in _Tab.values)
                      GlassTab(
                        icon: tab.symbol(),
                        activeIcon: tab.symbol(active: true),
                        label: tab == _Tab.review && compact ? '회고' : tab.label,
                        semanticLabel: tab.label,
                      ),
                  ],
                ),
              ),
            )
          : SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: LatoSelectionTrack(
                  selectedIndex: _tab.index,
                  count: _Tab.values.length,
                  navigation: true,
                  child: NavigationBar(
                    backgroundColor: Colors.transparent,
                    surfaceTintColor: Colors.transparent,
                    elevation: 0,
                    height: MediaQuery.textScalerOf(context).scale(12) > 16
                        ? 80
                        : 68,
                    selectedIndex: _tab.index,
                    onDestinationSelected: _settingsBusy ? null : _select,
                    indicatorColor: Colors.transparent,
                    destinations: [
                      for (final tab in _Tab.values)
                        NavigationDestination(
                          icon: tab.symbol(),
                          selectedIcon: tab.symbol(active: true),
                          label: tab.label,
                        ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  void _openTodayInDiary() => setState(() {
    _diaryDate = _today;
    _tab = _Tab.diary;
  });

  Widget _dateAction() {
    final dates = MaterialLocalizations.of(context);
    final hint = '${dates.formatFullDate(_today)} 일지 열기';
    final width = MediaQuery.sizeOf(context).width;
    final fontSize = MediaQuery.textScalerOf(context).scale(17);
    const icon = LatoActionIcon(
      LatoGlyph.calendar,
      Icons.calendar_today_outlined,
    );
    if (fontSize > 24 || (width < 360 && fontSize > 20)) {
      return JournalButton.icon(
        label: hint,
        icon: icon,
        onPressed: _openTodayInDiary,
      );
    }
    final short = width < 360 || fontSize > 18;
    return JournalButton(
      label: short
          ? dates.formatShortMonthDay(_today)
          : DateFormat('M월 d일 EEEE', 'ko').format(_today),
      accessibilityLabel: hint,
      icon: icon,
      onPressed: _openTodayInDiary,
      style: TextButton.styleFrom(
        foregroundColor: Theme.of(context).colorScheme.primary,
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
        textStyle: Theme.of(context).textTheme.labelLarge,
      ),
    );
  }

  Widget _tabBody() => switch (_tab) {
    _Tab.today => LatoToday(
      journal: widget.journal,
      today: _today,
      revision: _revision,
      watchError: _watchError,
      onOpenSession: _openDetail,
      onOpenDiary: _openTodayInDiary,
      onOpenReview: (week) => setState(() {
        _reviewWeek = week;
        _reviewPage = _ReviewPage.week;
        _tab = _Tab.review;
      }),
      onChanged: _evidence.refresh,
      onQuickSaved: (elapsed) =>
          _controls.record('quick_save', elapsed: elapsed),
      sleepSummary: SleepEvidenceContent(
        evidence: _evidence,
        builder: (snapshot) {
          final day = snapshot.day(_today);
          final daily = snapshot.daily(_today);
          final dailyOnly =
              daily.hasData &&
              day.measurements.isEmpty &&
              !day.choiceUnavailable;
          final partial = day.partialDiary;
          final target = suggestedWakeDateForRecordTime(_planClock);
          final watch =
              snapshot.day(target).representative?.source ==
              SleepEvidenceSource.watch;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!dailyOnly)
                SleepDaySummary(
                  key: const ValueKey('lato-today-sleep-summary'),
                  day: day,
                  onOpen: partial == null
                      ? () => _openEvidence(_today)
                      : () => _openEditor(id: partial.recordId),
                ),
              if (daily.hasData ||
                  daily.hasIncomplete ||
                  day.representative != null) ...[
                if (!dailyOnly) const SizedBox(height: AppSpacing.lg),
                DailySleepSummary(
                  key: ValueKey(
                    dailyOnly
                        ? 'lato-today-sleep-summary'
                        : 'today-daily-sleep',
                  ),
                  title: '오늘 총수면',
                  value: daily,
                  onTap: () => _openEvidence(_today),
                ),
              ],
              if (!watch)
                TextButton.icon(
                  key: const ValueKey('today-supplement'),
                  onPressed: () => _openSupplement(target),
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(target == _today ? '추가 정보 기록' : '오늘 밤 추가 정보 기록'),
                ),
            ],
          );
        },
      ),
      sleepPlan: switch (_plan) {
        final plan? => SleepPlanLink(
          plan: plan,
          now: _planClock,
          evidence: _evidence,
          onOpen: () => setState(() {
            _reviewPage = _ReviewPage.plan;
            _tab = _Tab.review;
          }),
        ),
        null => null,
      },
    ),
    _Tab.diary => LatoDiary(
      journal: widget.journal,
      today: _today,
      selectedDate: _diaryDate ?? _today,
      weekly: _weeklyDiary,
      revision: _revision,
      onSelectDate: (date) => setState(() => _diaryDate = date),
      onAdd: _addForDate,
      onSupplement: _openSupplement,
      onOpenSession: _openDetail,
      onOpenEvidence: _openEvidence,
    ),
    _Tab.review => _review(),
    _Tab.settings => PilotSettingsScreen(
      journal: widget.journal,
      appearance: widget.appearance,
      onAppearanceChanged: widget.onAppearanceChanged,
      embedded: true,
      personalSettings: widget.personalSettings,
      accountSettings: widget.accountSettings,
      onBusyChanged: (busy) => setState(() => _settingsBusy = busy),
      onRecordsErased: _recordsErased,
      onRecordsRestored: _recordsErased,
    ),
  };

  GlassInteractionBehavior get _glassInteraction =>
      MediaQuery.disableAnimationsOf(context)
      ? GlassInteractionBehavior.none
      : GlassInteractionBehavior.full;

  Widget _review() => Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.page,
          vertical: AppSpacing.xs,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: LatoSegments(
            labels: [for (final page in _ReviewPage.values) page.label],
            selectedIndex: _reviewPage.index,
            onSelected: (index) =>
                setState(() => _reviewPage = _ReviewPage.values[index]),
          ),
        ),
      ),
      Expanded(
        child: switch (_reviewPage) {
          _ReviewPage.week => PilotWeekScreen(
            journal: widget.journal,
            embedded: true,
            initialWeek: _reviewWeek,
            onWeekChanged: (week) => _reviewWeek = week,
            onOpenSession: _openDetail,
            onEvent: _controls.record,
          ),
          _ReviewPage.analysis => SleepAnalysis(
            date: _today,
            evidence: _evidence,
            onOpen: _openEvidence,
            onRecord: _openEditor,
            goal: _plan?.goal,
          ),
          _ReviewPage.plan => _planPage(),
        },
      ),
    ],
  );

  Widget _planPage() {
    if (_loadingPlan) {
      return const Center(
        child: CircularProgressIndicator(semanticsLabel: '계획 불러오는 중'),
      );
    }
    if (_planLoadFailed) {
      return Center(
        child: JournalButton(label: '수면 계획 다시 불러오기', onPressed: _loadPlan),
      );
    }
    return SleepPlanOverview(
      plan: _plan,
      now: _planClock,
      store: _planStore,
      evidence: _evidence,
      onEdit: _openPlanEditor,
      onStartRecording: () => setState(() => _tab = _Tab.today),
    );
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<bool>(
    future: _started,
    builder: (context, state) {
      if (state.hasError) {
        if (state.error is NewerDatabaseError) {
          return const LatoScaffold(
            title: 'LATO',
            body: Center(
              child: Text('더 최신 버전에서 저장한 기록이에요. 앱을 삭제하지 말고 업데이트해 주세요.'),
            ),
          );
        }
        return LatoScaffold(
          title: 'LATO',
          body: LatoList(
            children: [
              const Text('기록을 불러오지 못했어요. 기기의 잠금을 해제하고 다시 시도해 주세요.'),
              const SizedBox(height: AppSpacing.md),
              JournalButton(
                onPressed:
                    widget.onOpenRetry ??
                    () => setState(() {
                      _started = _controls.started;
                    }),
                label: '다시 불러오기',
              ),
            ],
          ),
        );
      }
      if (!state.hasData) {
        return const LatoScaffold(
          title: 'LATO',
          body: Center(
            child: CircularProgressIndicator(semanticsLabel: '기록 여는 중'),
          ),
        );
      }
      if (!state.requireData) return _onboarding();
      final useRail = !latoIsIOS && MediaQuery.sizeOf(context).width >= 600;
      final page = LatoScaffold(
        title: _tab.label,
        heading: _tab == _Tab.today ? const _LatoWordmark() : null,
        actions: _tab == _Tab.today
            ? [_dateAction()]
            : _tab == _Tab.diary
            ? [
                LatoCalendarMode(
                  weekly: _weeklyDiary,
                  onChanged: (weekly) => setState(() => _weeklyDiary = weekly),
                ),
              ]
            : null,
        navigation: useRail
            ? SafeArea(top: false, child: _navigation(useRail: true))
            : _navigation(useRail: false),
        body: KeyedSubtree(key: ValueKey(_tab), child: _tabBody()),
      );
      if (!useRail) return page;
      return Row(
        children: [
          _rail(),
          Expanded(child: page),
        ],
      );
    },
  );
}

class _LatoWordmark extends StatelessWidget {
  const _LatoWordmark();

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Semantics(
      label: '라토',
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const LatoMoon(),
            const SizedBox(width: AppSpacing.xs),
            Text(
              'lato',
              textScaler: TextScaler.noScaling,
              style: TextStyle(
                color: primary,
                fontWeight: FontWeight.w800,
                fontSize: 27,
                letterSpacing: -.9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
