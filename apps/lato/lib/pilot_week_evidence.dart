part of 'pilot_week_screen.dart';

class _DayEvidenceScreen extends StatefulWidget {
  const _DayEvidenceScreen({
    required this.date,
    required this.journal,
    required this.onOpenSession,
  });
  final DateTime date;
  final LatoJournal journal;
  final Future<void> Function(SleepSession session) onOpenSession;
  @override
  State<_DayEvidenceScreen> createState() => _DayEvidenceScreenState();
}

class _DayEvidenceScreenState extends State<_DayEvidenceScreen> {
  late var _day = _load();
  Future<DayReview> _load() async => DayReview.fromSnapshot(
    await SleepEvidenceStore(widget.journal).load(),
    widget.date,
  );
  void _reload() {
    if (mounted) {
      setState(() {
        _day = _load();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    widget.journal.appleWatch.changes.addListener(_reload);
  }

  @override
  void dispose() {
    widget.journal.appleWatch.changes.removeListener(_reload);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LatoScaffold(
    title: '날짜별 근거',
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            weekDateLabel(widget.date),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          FutureBuilder<DayReview>(
            future: _day,
            builder: (context, snapshot) {
              if (snapshot.hasError) return _LoadError(onRetry: _reload);
              if (snapshot.connectionState != ConnectionState.done) {
                return const LinearProgressIndicator(
                  semanticsLabel: '근거 불러오는 중',
                );
              }
              return Column(
                children: [
                  for (final metric in ReviewMetric.values)
                    Builder(
                      builder: (context) {
                        final e = snapshot.requireData.metrics[metric]!;
                        return ExpansionTile(
                          title: Text(metric.label),
                          subtitle: Text(_evidenceLabel(e, metric)),
                          expandedCrossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.reason),
                            for (final source in e.sources)
                              SelectableText('포함 · $source'),
                            for (final excluded in e.excluded)
                              SelectableText('제외 · $excluded'),
                            const SizedBox(height: 10),
                          ],
                        );
                      },
                    ),
                ],
              );
            },
          ),
          const Divider(),
          PilotDayPanel(
            journal: widget.journal,
            date: widget.date,
            showQuickEntry: false,
            onChanged: _reload,
            onOpenSession: widget.onOpenSession,
          ),
        ],
      ),
    ),
  );
}

class _CompareDays extends StatefulWidget {
  const _CompareDays({
    required this.week,
    required this.journal,
    required this.onOpenDay,
  });
  final DateTime week;
  final LatoJournal journal;
  final Future<void> Function(DateTime date) onOpenDay;
  @override
  State<_CompareDays> createState() => _CompareDaysState();
}

class _CompareDaysState extends State<_CompareDays> {
  late final dates = [
    for (var i = 0; i < 7; i++)
      if (!reviewDate(widget.week, i).isAfter(reviewDate(DateTime.now())))
        reviewDate(widget.week, i),
  ];
  late DateTime left = dates.first;
  late DateTime right = dates.last;
  late var _sources = SleepEvidenceStore(widget.journal).load();

  void _reload() {
    if (mounted) {
      setState(() {
        _sources = SleepEvidenceStore(widget.journal).load();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    widget.journal.appleWatch.changes.addListener(_reload);
  }

  @override
  void dispose() {
    widget.journal.appleWatch.changes.removeListener(_reload);
    super.dispose();
  }

  Widget _selector(DateTime selected, DateTime other, bool first) =>
      DropdownButton<DateTime>(
        value: selected,
        isExpanded: true,
        items: [
          for (final date in dates.where((day) => day != other))
            DropdownMenuItem(value: date, child: Text(weekDateLabel(date))),
        ],
        onChanged: (date) {
          if (date != null) {
            setState(() {
              if (first) {
                left = date;
              } else {
                right = date;
              }
            });
          }
        },
      );

  Widget _pair(
    BuildContext context,
    ReviewMetric metric,
    DayReview a,
    DayReview b,
  ) {
    final values = [
      for (final day in [a, b])
        Text(
          '${weekDateLabel(day.date)} · ${_evidenceLabel(day.metrics[metric]!, metric)}'
          '${metric == ReviewMetric.comparable && day.metrics[metric]!.value != null ? ' · ${day.metrics[metric]!.reason}' : ''}',
        ),
    ];
    return LayoutBuilder(
      builder: (context, bounds) {
        if (bounds.maxWidth < MediaQuery.textScalerOf(context).scale(300)) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: values,
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: values.first),
            const SizedBox(width: 12),
            Expanded(child: values.last),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => LatoScaffold(
    title: '두 날짜 비교',
    body: SafeArea(
      child: FutureBuilder<SleepEvidenceSnapshot>(
        future: _sources,
        builder: (context, result) {
          if (result.hasError) return _LoadError(onRetry: _reload);
          if (result.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(semanticsLabel: '날짜 불러오는 중'),
            );
          }
          final a = DayReview.fromSnapshot(result.requireData, left);
          final b = DayReview.fromSnapshot(result.requireData, right);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('첫째 날짜'),
              _selector(left, right, true),
              const Text('둘째 날짜'),
              _selector(right, left, false),
              const Text('응답 시각과 수면 구간을 함께 보세요. 두 날의 차이만으로 원인을 판단하기는 어려워요.'),
              const SizedBox(height: 16),
              for (final metric in ReviewMetric.values)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        metric.label,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      _pair(context, metric, a, b),
                    ],
                  ),
                ),
              Wrap(
                children: [
                  for (final day in [a, b])
                    JournalButton(
                      label: '${day.date.month}월 ${day.date.day}일 원본',
                      onPressed: () async {
                        await widget.onOpenDay(day.date);
                        _reload();
                      },
                    ),
                ],
              ),
            ],
          );
        },
      ),
    ),
  );
}
