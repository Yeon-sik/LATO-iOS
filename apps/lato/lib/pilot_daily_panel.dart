import 'package:flutter/material.dart';
import 'package:health_sleep/health_sleep.dart';
import 'package:intl/intl.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';
import 'package:sleep_journal/presentation/sleep_presentation_helpers.dart';

import 'journal.dart';
import 'lato_layout.dart';
import 'lato_moon_face.dart';
import 'lato_refreshment.dart';
import 'lato_symbol.dart';
import 'pilot_daily.dart';
import 'sleep_evidence.dart';

const _metricLabels = {
  'refreshment': '아침 개운함',
  'sleepiness': '낮 졸림',
  'fatigue': '피로',
  'mentalClarity': '정신적 명료함',
  'physicalFatigue': '신체 피로',
  'muscleSoreness': '근육통',
  'kss': 'KSS 졸림',
  'morningSleepiness': '아침 졸림',
  'eveningSleepiness': '저녁 졸림',
  'daytimeRefreshment': '낮 개운함',
  'eveningRefreshment': '저녁 개운함',
};
const _statusLabels = {
  'auto': '시간으로 연결',
  'confirmed': '연결 확인됨',
  'ambiguous': '연결 후보 확인 필요',
  'recheck': '원본이 바뀌어 재확인 필요',
  'unlinked': '미연결',
};
const _kinds = {'main': '주수면', 'nap': '낮잠', 'unclassified': '종류 미확인'};
String _when(DateTime value) => DateFormat('M월 d일 HH:mm').format(value);
String _sessionLabel(SleepSession s) {
  final start = PilotSnapshot.sessionStart(s);
  final end = s.finalWakeAt;
  return '${start == null ? '시작 미기록' : _when(start.toLocal())} – ${end == null ? '기상 미기록' : _when(end.toLocal())}';
}

String _episodeLabel(PilotEpisode e) =>
    '${_when(e.episode.samples.first.displayStart)} – ${_when(e.episode.endSample.displayEnd)}';

class PilotDayPanel extends StatefulWidget {
  const PilotDayPanel({
    required this.journal,
    required this.date,
    required this.onOpenSession,
    this.showQuickEntry = true,
    this.focusSourceId,
    this.onChanged,
    this.onQuickSaved,
    super.key,
  }) : onOpenDay = null,
       sleepSummary = null;

  const PilotDayPanel.today({
    required this.journal,
    required this.date,
    required this.onOpenSession,
    required VoidCallback this.onOpenDay,
    required Widget this.sleepSummary,
    this.onChanged,
    this.onQuickSaved,
    super.key,
  }) : showQuickEntry = true,
       focusSourceId = null;
  final LatoJournal journal;
  final DateTime date;
  final Future<void> Function(SleepSession) onOpenSession;
  final VoidCallback? onChanged;
  final void Function(Duration)? onQuickSaved;
  final VoidCallback? onOpenDay;
  final Widget? sleepSummary;
  final bool showQuickEntry;
  final String? focusSourceId;
  @override
  State<PilotDayPanel> createState() => _PilotDayPanelState();
}

class _PilotDayPanelState extends State<PilotDayPanel> {
  PilotDailyStore get store => PilotDailyStore(widget.journal);
  late Future<PilotSnapshot> _data;
  bool _savingRefreshment = false;
  @override
  void initState() {
    super.initState();
    _data = store.load();
    widget.journal.appleWatch.changes.addListener(_refresh);
  }

  @override
  void didUpdateWidget(PilotDayPanel old) {
    super.didUpdateWidget(old);
    if (old.journal != widget.journal) {
      old.journal.appleWatch.changes.removeListener(_refresh);
      widget.journal.appleWatch.changes.addListener(_refresh);
      _data = store.load();
    } else if (pilotDate(old.date) != pilotDate(widget.date)) {
      _data = store.load();
    }
  }

  @override
  void dispose() {
    widget.journal.appleWatch.changes.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() {
    if (!mounted) return;
    final next = store.load();
    setState(() {
      _data = next;
    });
  }

  void _changed() {
    if (!mounted) return;
    _refresh();
    widget.onChanged?.call();
  }

  Future<void> _mutate(Future<void> Function() write) async {
    try {
      await write();
      _changed();
    } catch (_) {
      if (!mounted) return;
      _refresh();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('저장하지 못했어요. 기록을 확인하고 다시 시도해 주세요.')),
      );
    }
  }

  Future<void> _openSession(SleepSession s) async {
    await widget.onOpenSession(s);
    _changed();
  }

  Future<void> _openRelated(DateTime date, String sourceId) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (route) => LatoScaffold(
          title: '날짜별 원본',
          body: LatoList(
            children: [
              Text(MaterialLocalizations.of(route).formatFullDate(date)),
              PilotDayPanel(
                journal: widget.journal,
                date: date,
                showQuickEntry: false,
                focusSourceId: sourceId,
                onOpenSession: widget.onOpenSession,
                onChanged: _changed,
              ),
            ],
          ),
        ),
      ),
    );
    _changed();
  }

  Future<void> _score(String metric, [PilotFeeling? current]) async {
    final elapsed = Stopwatch()..start();
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) =>
          _RatingDialog(metric: metric, current: current, store: store),
    );
    if (saved != true || !mounted) return;
    if (current == null) widget.onQuickSaved?.call(elapsed.elapsed);
    _changed();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('체감을 저장했어요.')));
  }

  Future<void> _rateRefreshment(int value, PilotFeeling? latest) async {
    final now = DateTime.now();
    if (_savingRefreshment ||
        pilotDate(widget.date) != pilotDate(now) ||
        latest?.value == value) {
      return;
    }
    // A check-in from the sleep editor remains part of its original journal.
    final current = latest?.source == 'quick' ? latest : null;
    final elapsed = Stopwatch()..start();
    setState(() => _savingRefreshment = true);
    try {
      await _mutate(() async {
        await store.saveRating(
          id: current?.id ?? PilotDailyStore.newId(),
          editing: current != null,
          metric: 'refreshment',
          value: value,
          observedAt: now,
          recordedAt: now,
        );
        if (mounted && current == null) {
          widget.onQuickSaved?.call(elapsed.elapsed);
        }
      });
    } finally {
      if (mounted) setState(() => _savingRefreshment = false);
    }
  }

  Future<void> _linkFeeling(PilotSnapshot snapshot, PilotFeeling f) async {
    final when = f.observedAt!;
    final recent = snapshot.contexts(when);
    final sessions = snapshot.sessions.where(
      (s) =>
          s.id == f.sessionId ||
          pilotDate(s.sleepDate) == f.date ||
          recent.any((c) => c.type == 'manual' && c.id == s.id),
    );
    final episodes = snapshot.episodes.where(
      (e) =>
          e.episode.hasMeasuredSleep &&
          (e.date == f.date ||
              e.memberIds.contains(f.watchAnchor) ||
              recent.any((c) => c.type == 'watch' && c.id == e.anchorId)),
    );
    final choice = await showDialog<({String type, String? id})>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('체감과 함께 볼 수면'),
        children: [
          for (final s in sessions)
            SimpleDialogOption(
              child: Text('내 일지 · ${_sessionLabel(s)}'),
              onPressed: () => Navigator.pop(ctx, (type: 'manual', id: s.id)),
            ),
          for (final e in episodes)
            SimpleDialogOption(
              child: Text(
                '워치 추정 · ${_episodeLabel(e)} · ${e.episode.dateBasisLabel}',
              ),
              onPressed: () =>
                  Navigator.pop(ctx, (type: 'watch', id: e.anchorId)),
            ),
          SimpleDialogOption(
            child: const Text('연결 없이 보관'),
            onPressed: () => Navigator.pop(ctx, (type: 'none', id: null)),
          ),
          SimpleDialogOption(
            child: const Text('시간 기준으로 다시 찾기'),
            onPressed: () => Navigator.pop(ctx, (type: 'auto', id: null)),
          ),
          SimpleDialogOption(
            child: const Text('취소'),
            onPressed: () => Navigator.pop(ctx),
          ),
        ],
      ),
    );
    if (choice != null && mounted) {
      final shown = episodes.where((e) => e.anchorId == choice.id).firstOrNull;
      await _mutate(
        () => store.linkObservation(
          f.id,
          choice.type,
          choice.id,
          shownWatch: shown,
        ),
      );
    }
  }

  Future<void> _linkEpisode(PilotSnapshot snapshot, PilotEpisode e) async {
    var selected = e.sessionId;
    var kind = e.kind;
    final options = snapshot.sessions
        .where(
          (s) =>
              pilotDate(s.sleepDate) == e.date ||
              e.candidates.any((c) => c.id == s.id) ||
              s.id == selected,
        )
        .toList();
    final save = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialog) => AlertDialog(
          scrollable: true,
          title: const Text('워치 구간 확인'),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${_episodeLabel(e)} · ${e.episode.dateBasisLabel}'),
              const SizedBox(height: 12),
              const Text('이 구간을 어떻게 기억하세요?'),
              Wrap(
                spacing: 8,
                children: [
                  for (final item in _kinds.entries)
                    ChoiceChip(
                      label: Text(item.value),
                      selected: kind == item.key,
                      onSelected: (_) => setDialog(() => kind = item.key),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              const Text('함께 볼 수동 일지'),
              for (final s in options)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(_sessionLabel(s)),
                  subtitle: Text('기록 ${s.id}'),
                  value: selected == s.id,
                  onChanged: (_) => setDialog(() => selected = s.id),
                ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('일지와 따로 보기'),
                value: selected == null,
                onChanged: (_) => setDialog(() => selected = null),
              ),
            ],
          ),
          actions: [
            JournalButton(label: '취소', onPressed: () => Navigator.pop(ctx)),
            JournalButton(
              label: '선택 저장',
              onPressed: () => Navigator.pop(ctx, true),
            ),
          ],
        ),
      ),
    );
    if (save == true && mounted) {
      await _mutate(
        () => store.chooseEpisode(e, sessionId: selected, kind: kind),
      );
    }
  }

  Future<void> _delete(PilotFeeling f) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('이 체감을 삭제할까요?'),
        actions: [
          JournalButton(label: '취소', onPressed: () => Navigator.pop(ctx)),
          JournalButton(
            label: '체감 삭제',
            destructive: true,
            onPressed: () => Navigator.pop(ctx, true),
          ),
        ],
      ),
    );
    if (yes == true && mounted) {
      await _mutate(() => store.deleteObservation(f.id));
    }
  }

  Widget _heading(String title) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.sm),
    child: Semantics(
      header: true,
      child: Text(title, style: Theme.of(context).textTheme.titleMedium),
    ),
  );

  Widget _overview(PilotDay day, VoidCallback openDay, {required bool ready}) {
    final session = day.sessions.length == 1 ? day.sessions.single : null;
    final manual = session == null
        ? null
        : SleepMeasurement.diary(session, DateTime.now());
    final overnight = day.episodes
        .where((entry) => entry.kind != 'nap')
        .toList();
    final confirmed = overnight.where((entry) => entry.kind == 'main').toList();
    final candidates = confirmed.isEmpty ? overnight : confirmed;
    final watch = candidates.length == 1 ? candidates.single : null;
    final measured = watch?.episode.hasMeasuredSleep == true;
    // One measured watch interval is already shown in the clock. Keep the
    // separate rows for incomplete nights and for comparing multiple records.
    final showWatchDetails =
        day.episodes.isNotEmpty &&
        (!measured ||
            day.episodes.length > 1 ||
            day.sessions.isNotEmpty ||
            widget.sleepSummary == null);
    final bedAt = session?.bedEnteredAt;
    final wakeAt = session?.finalWakeAt;
    final showInterval =
        bedAt != null && wakeAt != null && manual?.total != null;
    final refreshment = day.feelings.reversed
        .where((f) => f.isMorningScore)
        .firstOrNull;
    final time = DateFormat('HH:mm');
    final manualText = switch (day.sessions.length) {
      1 when showInterval =>
        '누움 ${time.format(bedAt.toLocal())}  ·  기상 ${time.format(wakeAt.toLocal())}',
      0 => '남긴 일지 없음',
      1 when manual?.total != null => formatSleepDuration(manual!.total!),
      1 when manual?.upperBound != null =>
        '${formatSleepDuration(manual!.upperBound!)} 이하 · 중간 각성 미기록',
      1 => '기록을 보완하면 수면량을 볼 수 있어요.',
      final count => '수동 일지 $count개',
    };
    final watchText = switch (candidates.length) {
      0 when day.episodes.isNotEmpty => '이날은 낮잠 구간만 있어요',
      0 => '가져온 기록 없음',
      1 when measured => formatSleepDuration(watch!.episode.asleep),
      1 => '수면 단계 미확인',
      final count => '수면 구간 $count개',
    };
    final watchBasis = [
      watchText,
      if (watch?.kind == 'unclassified' && measured) '종류 미확인',
      if (watch?.episode.sourceTimeZoneKnown == false) 'UTC 기준',
    ].join(' · ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ?widget.sleepSummary,
        const SizedBox(height: AppSpacing.xxl),
        LatoGroup(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: LatoRefreshment(
                key: const ValueKey('pilot-quick-refreshment'),
                value: refreshment?.value,
                onSelected: ready && !_savingRefreshment
                    ? (value) => _rateRefreshment(value, refreshment)
                    : null,
              ),
            ),
            _dayActions(day, openDay),
          ],
        ),
        if (showWatchDetails ||
            (day.sessions.isNotEmpty &&
                !showInterval &&
                (manual?.recordedInterval?.inMinutes ?? 0) < 1)) ...[
          const SizedBox(height: AppSpacing.md),
          LatoGroup(
            children: [
              if (day.sessions.isNotEmpty)
                LatoListRow(
                  title: showInterval ? '취침과 기상' : '내 기록 기준 수면',
                  subtitle: manualText,
                  icon: LatoGlyph.diary,
                  onTap: openDay,
                ),
              if (day.episodes.isNotEmpty)
                LatoListRow(
                  title: '워치 추정 수면',
                  subtitle: watchBasis,
                  icon: LatoGlyph.watch,
                  onTap: openDay,
                ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _dayActions(PilotDay day, VoidCallback openDay) {
    const metric = 'sleepiness';
    final latest = day.feelings.reversed
        .where((f) => f.metric == metric)
        .firstOrNull;
    final editable = latest?.source == 'quick' ? latest : null;
    final label = _metricLabels[metric]!;
    final text = switch (latest) {
      null => '$label 기록',
      final entry when editable != null => '$label ${entry.value}/5 · 수정',
      final entry => '$label ${entry.value}/5 · 일지',
    };
    final actions = [
      TextButton.icon(
        key: const ValueKey('pilot-quick-$metric'),
        icon: const LatoSymbol(LatoGlyph.cloud, size: 21),
        label: Text(text),
        onPressed: () => _score(metric, editable),
      ),
      TextButton.icon(
        icon: const LatoSymbol(LatoGlyph.diary, size: 20),
        label: const Text('오늘 일지 보기'),
        onPressed: openDay,
      ),
    ];
    return LayoutBuilder(
      builder: (context, bounds) {
        final font = MediaQuery.textScalerOf(context).scale(14);
        if (bounds.maxWidth < font * 20 ||
            (latest != null && bounds.maxWidth < font * 25)) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: actions,
          );
        }
        return Row(
          children: [
            Expanded(child: actions.first),
            const SizedBox(height: 18, child: VerticalDivider(width: 1)),
            Expanded(child: actions.last),
          ],
        );
      },
    );
  }

  Widget _feeling(PilotSnapshot snapshot, PilotFeeling f) {
    final s = snapshot.session(f.sessionId);
    final e = snapshot.episodes
        .where((e) => e.memberIds.contains(f.watchAnchor))
        .firstOrNull;
    final time = f.observedAt;
    final basis = f.offsetMinutes == null ? '원래 시간대 미상 · UTC' : '관찰 당시 현지 시각';
    final displayTime = time?.toUtc().add(
      Duration(minutes: f.offsetMinutes ?? 0),
    );
    final observed = displayTime == null
        ? '관찰 시각 미기록'
        : '${_when(displayTime)} ($basis)';
    final source = switch (f.source) {
      'quick' => '빠른 입력',
      'legacy_session' => '기존 일지 항목',
      _ => '일지 체크인',
    };
    return ExpansionTile(
      key: ValueKey('feeling-${f.id}'),
      initiallyExpanded: f.id == widget.focusSourceId,
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(bottom: 8),
      title: Text(
        '${_metricLabels[f.metric] ?? f.metric}  ${f.value}/${f.metric == 'kss' ? 9 : 5}',
      ),
      leading: f.isMorningScore ? LatoMoonFace(score: f.value, size: 34) : null,
      subtitle: Text('$source · ${_statusLabels[f.status]}'),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(observed),
        SelectableText('원본 ID ${f.id}'),
        if (f.recordedAt != null)
          Text('입력 시각 ${_when(f.recordedAt!.toUtc())} UTC'),
        if (s != null) Text('내 일지 · ${_sessionLabel(s)}'),
        if (e != null)
          Text('워치 추정 · ${_episodeLabel(e)} · ${e.episode.dateBasisLabel}'),
        if (f.source == 'quick')
          Wrap(
            children: [
              JournalButton(
                label: '응답 수정',
                onPressed: () => _score(f.metric, f),
              ),
              JournalButton(
                label: '수면 연결',
                onPressed: () => _linkFeeling(snapshot, f),
              ),
              JournalButton(
                label: '체감 삭제',
                destructive: true,
                onPressed: () => _delete(f),
              ),
            ],
          )
        else if (s != null)
          JournalButton(label: '원본 일지 열기', onPressed: () => _openSession(s)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<PilotSnapshot>(
    future: _data,
    builder: (context, result) {
      if (result.hasError) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('하루 기록을 불러올 수 없어요.'),
            JournalButton(label: '하루 기록 다시 불러오기', onPressed: _refresh),
          ],
        );
      }
      if (!result.hasData) {
        return const LinearProgressIndicator(semanticsLabel: '하루 기록 불러오는 중');
      }
      final snapshot = result.requireData;
      final day = snapshot.day(widget.date);
      if (widget.onOpenDay case final openDay?) {
        return _overview(
          day,
          openDay,
          ready: result.connectionState == ConnectionState.done,
        );
      }
      final related = snapshot.relatedDates(day);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.showQuickEntry &&
              day.date == pilotDate(DateTime.now())) ...[
            _heading('지금 느끼는 체감'),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final metric in ['refreshment', 'sleepiness'])
                  JournalButton(
                    key: ValueKey('pilot-quick-$metric'),
                    kind: JournalButtonKind.outlined,
                    label: '${_metricLabels[metric]} 기록',
                    onPressed: () => _score(metric),
                  ),
              ],
            ),
          ],
          _heading('내가 응답한 체감'),
          if (day.feelings.isEmpty) const Text('이 날의 체감 응답이 없어요.'),
          for (final f in day.feelings.reversed) _feeling(snapshot, f),
          _heading('내가 기록한 수면'),
          if (day.sessions.isEmpty) const Text('이 날의 수동 일지가 없어요.'),
          for (final s in day.sessions)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(_sessionLabel(s)),
              subtitle: const Text('직접 입력 · 현재 기기 시각'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openSession(s),
            ),
          _heading('워치가 추정한 수면'),
          if (day.episodes.isEmpty) const Text('이 날짜에 끝난 것으로 표시되는 워치 구간이 없어요.'),
          for (final e in day.episodes)
            ExpansionTile(
              key: ValueKey('watch-episode-${e.anchorId}'),
              initiallyExpanded: e.memberIds.contains(widget.focusSourceId),
              tilePadding: EdgeInsets.zero,
              title: Text(
                '${_kinds[e.kind]} · ${e.episode.hasMeasuredSleep ? '워치 추정 수면 ${formatSleepDuration(e.episode.asleep)}' : '수면 단계 미확인'}',
              ),
              subtitle: Text(
                '${_episodeLabel(e)}\n${e.episode.dateBasisLabel} · ${_statusLabels[e.status]}',
              ),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (e.sessionId != null &&
                    snapshot.session(e.sessionId) != null)
                  Text(
                    '연결 일지 · ${_sessionLabel(snapshot.session(e.sessionId)!)}',
                  ),
                if (e.status == 'ambiguous')
                  Text('시간이 겹치는 일지 ${e.candidates.length}개 · 확인해 주세요.'),
                JournalButton(
                  label: '구간·일지 연결 확인',
                  onPressed: () => _linkEpisode(snapshot, e),
                ),
                _EpisodeSamples(key: ValueKey(e.anchorId), source: e),
              ],
            ),
          if (related.isNotEmpty) _heading('다른 날짜에 연결된 원본'),
          for (final source in related)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('${pilotDateKey(source.date)} · ${source.label}'),
              subtitle: Text('원본 ID ${source.id}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openRelated(source.date, source.id),
            ),
          for (final l in day.orphanLinks)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('연결했던 워치 원본이 사라졌어요.'),
              subtitle: Text('구간 ${l.anchorId}'),
              trailing: JournalButton(
                label: '연결 해제',
                onPressed: () => _mutate(() => store.forgetOrphan(l.anchorId)),
              ),
            ),
        ],
      );
    },
  );
}

class _EpisodeSamples extends StatefulWidget {
  const _EpisodeSamples({required this.source, super.key});
  final PilotEpisode source;
  @override
  State<_EpisodeSamples> createState() => _EpisodeSamplesState();
}

class _EpisodeSamplesState extends State<_EpisodeSamples> {
  static const pageSize = 20;
  int first = 0;
  @override
  Widget build(BuildContext context) {
    final samples = widget.source.episode.samples;
    final start = first < samples.length ? first : 0;
    final end = (start + pageSize).clamp(0, samples.length);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('원본 구간 ${start + 1}–$end / ${samples.length}'),
        for (final sample in samples.getRange(start, end))
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              '${sample.stage.label} · ${_when(sample.displayStart)} → ${_when(sample.displayEnd)}',
            ),
            subtitle: SelectableText(
              '원본 ${sample.originalId}\n${sample.sourceBundle ?? '원본 앱 정보 없음'} · ${sample.timeZoneLabel}',
            ),
          ),
        if (samples.length > pageSize)
          Wrap(
            children: [
              JournalButton(
                label: '이전 구간',
                onPressed: start == 0
                    ? null
                    : () => setState(() => first = start - pageSize),
              ),
              JournalButton(
                label: '다음 구간',
                onPressed: end == samples.length
                    ? null
                    : () => setState(() => first = end),
              ),
            ],
          ),
      ],
    );
  }
}

extension on PilotDailyStore {
  Future<void> saveRating({
    required String id,
    required bool editing,
    required String metric,
    required int value,
    required DateTime observedAt,
    required DateTime recordedAt,
  }) => editing
      ? editValue(id, value, recordedAt)
      : add(
          id: id,
          metric: metric,
          value: value,
          observedAt: observedAt,
          recordedAt: recordedAt,
          offsetMinutes: observedAt.timeZoneOffset.inMinutes,
        );
}

class _RatingDialog extends StatefulWidget {
  const _RatingDialog({
    required this.metric,
    required this.current,
    required this.store,
  });
  final String metric;
  final PilotFeeling? current;
  final PilotDailyStore store;
  @override
  State<_RatingDialog> createState() => _RatingDialogState();
}

class _RatingDialogState extends State<_RatingDialog> {
  late final id = widget.current?.id ?? PilotDailyStore.newId();
  DateTime? pressedAt;
  bool saving = false;
  bool failed = false;
  Future<void> _save(int value) async {
    if (saving) return;
    setState(() => saving = true);
    final now = DateTime.now();
    final moment = pressedAt ??= now;
    try {
      await widget.store.saveRating(
        id: id,
        editing: widget.current != null,
        metric: widget.metric,
        value: value,
        observedAt: moment,
        recordedAt: now,
      );
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        setState(() {
          failed = true;
          saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !saving,
    child: AlertDialog(
      scrollable: true,
      title: Text(_metricLabels[widget.metric]!),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.metric == 'sleepiness'
                ? '1 전혀 졸리지 않음 · 5 매우 졸림'
                : '1 전혀 개운하지 않음 · 5 매우 개운함',
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 1; i <= 5; i++)
                JournalButton(
                  label: '$i',
                  accessibilityLabel:
                      '${_metricLabels[widget.metric]} 5점 중 $i점 저장',
                  selected: widget.current?.value == i,
                  kind: JournalButtonKind.outlined,
                  onPressed: saving ? null : () => _save(i),
                ),
            ],
          ),
          if (failed) const Text('저장하지 못했어요. 값을 눌러 다시 시도해 주세요.'),
        ],
      ),
      actions: [
        JournalButton(
          label: '취소',
          onPressed: saving ? null : () => Navigator.pop(context),
        ),
      ],
    ),
  );
}
