import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:sleep_journal/design/app_components.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';
import 'package:sleep_journal/design/journal_disclosure.dart';
import 'package:sleep_journal/presentation/sleep_presentation_helpers.dart';

import 'apple_watch_daily.dart';
import 'apple_watch_sleep.dart';
import 'apple_watch_store.dart';
import 'health_connect_sleep_source.dart';
import 'lato_layout.dart';
import 'lato_symbol.dart';

class AppleWatchScreen extends StatefulWidget {
  const AppleWatchScreen({required this.store, super.key});
  final AppleWatchStore store;

  @override
  State<AppleWatchScreen> createState() => _AppleWatchScreenState();
}

class _AppleWatchScreenState extends State<AppleWatchScreen> {
  late Future<List<WatchSleepDay>> _days = widget.store.sleepDays();
  late Future<WatchImportStatus> _status = widget.store.status();
  bool _busy = false;
  String? _message;

  @override
  void initState() {
    super.initState();
    widget.store.changes.addListener(_reload);
  }

  @override
  void dispose() {
    widget.store.changes.removeListener(_reload);
    super.dispose();
  }

  void _reload() => setState(() {
    _days = widget.store.sleepDays();
    _status = widget.store.status();
  });

  Future<void> _import() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    String message;
    try {
      final changed = await widget.store.importSleep();
      message = changed > 0
          ? '이 기기에 수면 구간 $changed건의 변경을 반영했어요.'
          : '새로 읽을 수 있는 구간이 없어요. 예상한 기록이 있다면 건강 앱의 수면 기록과 라토의 읽기 권한을 확인해 주세요.';
    } on PlatformException catch (error) {
      message = switch (error.code) {
        'health_unavailable' =>
          latoIsIOS
              ? '이 기기에서 건강 데이터를 사용할 수 없어요.'
              : 'Android 14 이상에서 연결할 수 있어요. 직접 기록은 계속 사용할 수 있어요.',
        'health_authorization' =>
          latoIsIOS
              ? '수면 읽기 권한을 요청하지 못했어요. 건강 앱에서 라토의 접근 설정을 확인해 주세요.'
              : 'Health Connect 설정에서 라토의 수면 읽기 권한을 확인해 주세요.',
        _ => '건강 기록을 읽지 못했어요. 기기의 잠금을 해제하고 다시 시도해 주세요.',
      };
    } catch (_) {
      message = '가져오기를 마치지 못했어요. 이미 저장한 구간은 기기에 있어요. 다시 시도해 주세요.';
    }
    if (mounted) {
      setState(() {
        _days = widget.store.sleepDays();
        _status = widget.store.status();
        _message = message;
        _busy = false;
      });
    }
  }

  Future<void> _setAutomaticImport(bool enabled) async {
    if (_busy) return;
    if (enabled) return _import();
    setState(() => _busy = true);
    try {
      await widget.store.disconnect();
      if (mounted) {
        _message = null;
        _reload();
      }
    } catch (_) {
      if (mounted) _message = '중지 설정을 저장하지 못했어요. 다시 시도해 주세요.';
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => LatoScaffold(
    title: latoIsIOS ? 'Apple Watch 수면' : 'Health Connect 수면',
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: FutureBuilder<List<WatchSleepDay>>(
            future: _days,
            builder: (context, snapshot) {
              final days = snapshot.data ?? const <WatchSleepDay>[];
              return ListView.builder(
                padding: const EdgeInsets.all(AppSpacing.page),
                itemCount: days.length + 1,
                itemBuilder: (context, index) => index == 0
                    ? _header(context, snapshot)
                    : _dayRow(context, days[index - 1]),
              );
            },
          ),
        ),
      ),
    ),
  );

  Widget _header(
    BuildContext context,
    AsyncSnapshot<List<WatchSleepDay>> snapshot,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        latoIsIOS ? '건강 앱의 최근 30일 수면 중 워치에서 온 기록을 가져와요.' : 'Android 14 이상에서 최근 30일간의 수면을 읽어요. 먼저 워치 앱에서 Health Connect에 수면을 공유해 주세요.',
      ),
      if (!latoIsIOS)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            onPressed: _busy
                ? null
                : () async {
                    try {
                      await HealthConnectWatchSleepSource.openSettings();
                    } catch (_) {
                      if (mounted) {
                        setState(
                          () => _message =
                              'Android 14 이상에서 기기 설정의 Health Connect를 열어 주세요.',
                        );
                      }
                    }
                  },
            child: const Text('Health Connect 설정'),
          ),
        ),
      const SizedBox(height: AppSpacing.sm),
      const AppDisclosure(
        title: '가져오는 방식',
        children: [
          Text('연결 후 앱으로 돌아오면 변경 사항을 확인해요. 수동 일지와 체감은 연결 없이 쓸 수 있어요.'),
        ],
      ),
      const SizedBox(height: AppSpacing.md),
      JournalButton(
        kind: JournalButtonKind.primary,
        icon: const LatoActionIcon(LatoGlyph.watch, Icons.watch_outlined),
        label: _busy ? '가져오는 중…' : '수면 기록 가져오기',
        busy: _busy,
        onPressed: _busy ? null : () => _import(),
      ),
      const SizedBox(height: AppSpacing.md),
      FutureBuilder<WatchImportStatus>(
        future: _status,
        builder: (context, snapshot) {
          final state = snapshot.data;
          if (snapshot.hasError) {
            return JournalButton(label: '연결 상태 다시 확인', onPressed: _reload);
          }
          if (state == null) {
            return const LinearProgressIndicator(semanticsLabel: '연결 상태 확인 중');
          }
          final last = state.lastSuccess;
          final stale =
              last != null &&
              DateTime.now().difference(last) > const Duration(days: 1);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (last != null)
                Text(
                  '마지막 확인 ${DateFormat('M/d HH:mm', 'ko').format(last.toLocal())}${stale ? ' · 24시간 이전' : ''}',
                ),
              if (state.lastResult == 'error')
                const Text('최근 가져오기 실패 · 이전에 저장한 구간만 표시해요.')
              else if (state.lastResult == 'empty')
                const Text('확인을 마쳤어요. 읽을 수 있는 워치 구간이 없어요.')
              else if (last == null)
                const Text('아직 가져오기를 마친 적이 없어요.'),
              const SizedBox(height: AppSpacing.md),
              LatoGroup(
                children: [
                  SwitchListTile.adaptive(
                    key: const ValueKey('watch-auto-import'),
                    title: const Text('자동 가져오기'),
                    subtitle: Text(
                      state.connected
                          ? '앱을 열 때 새 기록을 확인해요.'
                          : '켜면 수면 기록을 바로 가져와요.',
                    ),
                    value: state.connected,
                    onChanged: _busy ? null : _setAutomaticImport,
                  ),
                ],
              ),
            ],
          );
        },
      ),
      if (_message != null)
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Semantics(liveRegion: true, child: Text(_message!)),
        ),
      const SizedBox(height: AppSpacing.xxl),
      const AppSectionHeader('날짜별 수면'),
      const Text('마지막 구간의 원본 시간대로 묶어요. 시간대를 알 수 없으면 UTC 날짜를 표시해요.'),
      const SizedBox(height: 12),
      if (snapshot.hasError) ...[
        const Text('저장한 수면 기록을 불러오지 못했어요.'),
        JournalButton(label: '다시 불러오기', onPressed: _reload),
      ] else if (!snapshot.hasData)
        const LinearProgressIndicator()
      else if (snapshot.requireData.isEmpty)
        const Text('아직 가져온 수면 기록이 없어요.'),
    ],
  );

  Widget _dayRow(BuildContext context, WatchSleepDay day) {
    final date = formatSleepDate(day.date);
    final summary = _sleepSummary(day.asleep);
    final count = day.episodes.length;
    final subtitle = [
      summary,
      if (day.episodes.any((episode) => !episode.sourceTimeZoneKnown)) 'UTC 기준',
      if (count > 1) '수면 구간 $count개',
    ].join(' · ');
    void open() => Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => _WatchSleepDetail(day: day, store: widget.store),
      ),
    );
    return LatoListRow(
      title: date,
      subtitle: subtitle,
      icon: LatoGlyph.moon,
      onTap: open,
    );
  }
}

String _sleepSummary(Duration duration) {
  if (duration == Duration.zero) return '수면으로 추정된 구간 없음';
  return '워치 추정 수면 ${_durationLabel(duration)}';
}

String _durationLabel(Duration duration) =>
    duration.inMinutes == 0 ? '1분 미만' : formatSleepDuration(duration);

class _WatchSleepDetail extends StatefulWidget {
  const _WatchSleepDetail({required this.day, required this.store});
  final WatchSleepDay day;
  final AppleWatchStore store;

  @override
  State<_WatchSleepDetail> createState() => _WatchSleepDetailState();
}

class _WatchSleepDetailState extends State<_WatchSleepDetail> {
  late Future<WatchSleepDay?> _day = _read();

  Future<WatchSleepDay?> _read() async => (await widget.store.sleepDays())
      .where((day) => DateUtils.isSameDay(day.date, widget.day.date))
      .firstOrNull;

  void _reload() => setState(() {
    _day = _read();
  });

  @override
  void initState() {
    super.initState();
    widget.store.changes.addListener(_reload);
  }

  @override
  void dispose() {
    widget.store.changes.removeListener(_reload);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<WatchSleepDay?>(
    future: _day,
    builder: (context, snapshot) {
      final day = snapshot.data;
      if (day != null && snapshot.connectionState == ConnectionState.done) {
        return _WatchEvidence(day: day, store: widget.store);
      }
      return LatoScaffold(
        title: formatSleepDate(widget.day.date),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: snapshot.hasError
                ? JournalButton(label: '구간 다시 불러오기', onPressed: _reload)
                : snapshot.connectionState != ConnectionState.done
                ? const LinearProgressIndicator()
                : const Text('이 날짜에 남아 있는 워치 구간이 없어요.'),
          ),
        ),
      );
    },
  );
}

class _WatchEvidence extends StatelessWidget {
  const _WatchEvidence({required this.day, required this.store});
  final WatchSleepDay day;
  final AppleWatchStore store;

  String _period(DateTime start, DateTime end) {
    String localTime(DateTime value) {
      final local = value;
      final pattern = DateUtils.isSameDay(local, day.date)
          ? 'HH:mm'
          : 'M/d HH:mm';
      return DateFormat(pattern, 'ko').format(local);
    }

    return '${localTime(start)} – ${localTime(end)}';
  }

  @override
  Widget build(BuildContext context) => LatoScaffold(
    title: formatSleepDate(day.date),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        children: [
          Text(
            _sleepSummary(day.asleep),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 20),
          Text(day.dateBasisLabel),
          const Text('각 시간대는 90분을 넘는 공백으로 나눴어요. 주수면·낮잠 여부는 미분류예요.'),
          Text('단계별 추정 시간', style: Theme.of(context).textTheme.titleMedium),
          for (final stage in const [
            WatchSleepStage.core,
            WatchSleepStage.deep,
            WatchSleepStage.rem,
            WatchSleepStage.unspecified,
            WatchSleepStage.awake,
            WatchSleepStage.inBed,
            WatchSleepStage.unknown,
          ])
            if (day.stageDurations[stage] case final duration?)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(
                  stage == WatchSleepStage.unspecified
                      ? '수면 (단계 미지정)'
                      : stage.label,
                ),
                trailing: Text(_durationLabel(duration)),
              ),
          if (day.hasOverlappingSleepStages)
            const Text('겹치는 수면 단계는 총 수면 시간에서 한 번만 계산했어요.'),
          if (day.hasConflictingWakeIntervals)
            const Text(
              '같은 시간에 각성과 수면이 함께 기록됐어요. 총 추정 시간에는 수면 구간의 겹친 부분을 한 번 포함했어요.',
            ),
          const SizedBox(height: 20),
          Text('원본 시간대', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final episode in day.episodes)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: JournalDisclosure(
                title: _period(
                  episode.samples.first.displayStart,
                  episode.endSample.displayEnd,
                ),
                subtitle:
                    '${_sleepSummary(episode.asleep)} · ${episode.samples.length}구간',
                children: [
                  for (final sample in episode.samples)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(sample.stage.label),
                      subtitle: Text(
                        [
                          _period(sample.displayStart, sample.displayEnd),
                          sample.timeZoneLabel,
                          sample.sourceBundle ?? '출처 앱 정보 없음',
                          sample.sourceLabel,
                          '시작 ${sample.start.toUtc().toIso8601String()}',
                          '종료 ${sample.end.toUtc().toIso8601String()}',
                          '원본 ID ${sample.originalId} · 단계 값 ${sample.metadata['rawStage'] ?? sample.value}',
                        ].join('\n'),
                      ),
                      trailing: IconButton(
                        tooltip: '이 구간의 라토 사본 삭제',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _remove(context, sample),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    ),
  );

  Future<void> _remove(BuildContext context, WatchSleepSample sample) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('이 구간의 라토 사본을 삭제할까요?'),
        content: const Text(
          '건강 앱의 원본은 유지돼요. 이 구간을 다시 가져오지 않도록 라토에 원본 ID를 남겨요.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('사본 삭제'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await store.removeLocalSample(sample.id);
      if (context.mounted) Navigator.pop(context);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('삭제하지 못했어요. 다시 시도해 주세요.')));
      }
    }
  }
}
