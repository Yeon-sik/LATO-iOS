import 'daily_sleep.dart';
import 'pilot_daily.dart';
import 'sleep_evidence.dart';

/// A calendar coordinate. Never subtract a Duration from a local midnight across DST.
DateTime reviewDate(DateTime day, [int offset = 0]) =>
    DateTime.utc(day.year, day.month, day.day + offset);

DateTime weekStart(DateTime day) => reviewDate(day, 1 - day.weekday);

String weekDateLabel(DateTime day) =>
    '${day.year}.${day.month.toString().padLeft(2, '0')}.${day.day.toString().padLeft(2, '0')}';

enum ReviewMetric {
  comparable(
    '기상 후 낮 졸림',
    '점',
    '기상 후 6시간에서 앞뒤 2시간 안에 관찰한 낮 졸림 1~5예요. 목표 시각과 가장 가까운 응답을 골라요. 동률이면 이른 관찰, 같은 시각이면 원본 ID 순이에요.',
  ),
  sleepiness(
    '낮 졸림',
    '점',
    '기상 시각이 없어도 실제로 남긴 낮 졸림 1~5를 봐요. 하루 첫 관찰을 쓰고 같은 시각이면 원본 ID 순이에요.',
  ),
  refreshment(
    '아침 개운함',
    '점',
    '하루 첫 개운함 1~5 응답을 써요. 별도 응답이 없고 일지의 예전 개운함 값이 하나면 그 값을 써요.',
  ),
  watch(
    '워치 수면 합계 (낮잠 포함)',
    '분',
    '그 날에 속한 에피소드의 수면 단계 구간을 합쳐요. 겹친 시간은 한 번만 세고, 낮잠을 포함할 수 있어요.',
  ),
  manual(
    '수동 일지 구간',
    '분',
    '한 일지에 직접 입력한 취침 시도부터 최종 기상까지의 간격이에요. 여러 일지가 있으면 하나를 임의로 고르지 않아요.',
  ),
  daily(
    '하루 총수면',
    '분',
    '기기의 현지 시각으로 자정부터 다음 자정까지 잔 시간에 낮잠도 포함해요. 범위로 표시되거나 일부만 확인된 날은 중앙값에서 제외해요.',
  );

  const ReviewMetric(this.label, this.unit, this.rule);
  final String label;
  final String unit;
  final String rule;

  bool get isRating => unit == '점';
}

String reviewNumber(num number) => number == number.roundToDouble()
    ? number.toStringAsFixed(0)
    : number.toStringAsFixed(1);

/// All displayed values and exclusions refer to this date's original sources.
/// Identifiers live in memory only and are never included in usage events.
class ReviewEvidence {
  const ReviewEvidence(
    this.value,
    this.reason, {
    this.sources = const [],
    this.excluded = const [],
    this.daily,
  });

  final num? value;
  final String reason;
  final List<String> sources;
  final List<String> excluded;
  final DailySleep? daily;

  String display(ReviewMetric metric) =>
      value == null ? reason : '${reviewNumber(value!)}${metric.unit}';
}

const reviewWakeTarget = Duration(hours: 6);
const reviewWakeTolerance = Duration(hours: 2);
const minimumSummaryDays = 3;
const reviewVersion = 2;

String _candidate(PilotFeeling f) {
  final source = switch (f.source) {
    'quick' => '빠른 입력',
    'journal_checkin' => '일지 체크인',
    _ => '수동 일지',
  };
  return '$source ${f.id}';
}

ReviewEvidence _rating(
  List<PilotFeeling> feelings,
  ReviewMetric metric,
  DateTime asOf,
) {
  final compared = metric == ReviewMetric.comparable;
  final wanted = metric == ReviewMetric.refreshment
      ? 'refreshment'
      : 'sleepiness';
  final candidates = <PilotFeeling>[];
  final excluded = <String>[];
  final reasons = <String>{};
  final legacy = <PilotFeeling>[];
  for (final f in feelings.where((item) => item.metric == wanted)) {
    String? reason;
    if (f.value < 1 || f.value > 5) {
      reason = '척도 범위 밖';
    } else if (f.recordedAt?.isAfter(asOf) == true ||
        f.observedAt?.isAfter(asOf) == true) {
      reason = '미래 시각';
    } else if (f.source == 'legacy_session' &&
        metric == ReviewMetric.refreshment) {
      legacy.add(f);
      continue;
    } else if (f.observedAt == null) {
      reason = '관찰 시각 미확인';
    } else if (compared) {
      if (f.wakeAt == null) {
        reason = '연결된 기상 시각 미확인';
      } else if ((f.observedAt!.difference(f.wakeAt!) - reviewWakeTarget)
              .abs() >
          reviewWakeTolerance) {
        reason = '기상 후 4~8시간 밖';
      }
    }
    if (reason == null) {
      candidates.add(f);
    } else {
      reasons.add(reason);
      excluded.add('${_candidate(f)} · $reason');
    }
  }
  if (legacy.isNotEmpty) {
    if (candidates.isEmpty && legacy.length == 1) {
      final only = legacy.single;
      return ReviewEvidence(
        only.value,
        '일지의 예전 값 · 관찰 시각 미확인',
        sources: [_candidate(only)],
        excluded: excluded,
      );
    }
    final reason = candidates.isEmpty ? '날짜에 여러 예전 값' : '별도 응답 우선';
    reasons.add(reason);
    for (final f in legacy) {
      excluded.add('${_candidate(f)} · $reason');
    }
  }
  if (candidates.isEmpty) {
    return ReviewEvidence(
      null,
      reasons.isEmpty ? '응답 없음' : (reasons.toList()..sort()).join(' / '),
      excluded: excluded..sort(),
    );
  }
  candidates.sort((a, b) {
    if (compared) {
      final first = (a.observedAt!.difference(a.wakeAt!) - reviewWakeTarget)
          .abs();
      final second = (b.observedAt!.difference(b.wakeAt!) - reviewWakeTarget)
          .abs();
      final order = first.compareTo(second);
      if (order != 0) return order;
    }
    final time = a.observedAt!.compareTo(b.observedAt!);
    if (time != 0) return time;
    final id = a.id.compareTo(b.id);
    return id == 0 ? a.source.compareTo(b.source) : id;
  });
  final selected = candidates.first;
  for (final other in candidates.skip(1)) {
    excluded.add(
      '${_candidate(other)} · ${compared ? '목표 시각·동률 규칙으로 제외' : '하루 첫 응답 선택'}',
    );
  }
  final reason = compared
      ? '${selected.wakeSource == 'manual' ? '일지 기상' : '워치 추정 기상'} 후 ${selected.observedAt!.difference(selected.wakeAt!).inMinutes}분'
      : '하루 첫 관찰';
  final wakeId = selected.wakeSource == 'manual'
      ? selected.sessionId
      : selected.watchAnchor;
  return ReviewEvidence(
    selected.value,
    reason,
    sources: [
      _candidate(selected),
      if (compared && wakeId != null) '기상 근거 $wakeId',
    ],
    excluded: excluded..sort(),
  );
}

ReviewEvidence _manual(PilotDay day, DateTime now) {
  final sessions = day.sessions;
  if (sessions.isEmpty) return const ReviewEvidence(null, '일지 없음');
  if (sessions.length > 1) {
    return ReviewEvidence(
      null,
      '같은 날짜에 일지 여러 개',
      excluded: [
        for (final session in sessions) '수동 일지 ${session.id} · 구간 선택 보류',
      ],
    );
  }
  final session = sessions.single;
  final start = session.attemptSleepAt;
  final wake = session.finalWakeAt;
  final reason = start == null || wake == null
      ? '취침 시도 또는 최종 기상 시각 없음'
      : wake.isAfter(now)
      ? '미래 기상 시각'
      : !wake.isAfter(start)
      ? '구간 순서 확인 필요'
      : null;
  if (reason != null) {
    return ReviewEvidence(
      null,
      reason,
      excluded: ['수동 일지 ${session.id} · $reason'],
    );
  }
  return ReviewEvidence(
    wake!.difference(start!).inMicroseconds / Duration.microsecondsPerMinute,
    '취침 시도부터 최종 기상까지',
    sources: ['수동 일지 ${session.id}'],
  );
}

ReviewEvidence _watch(PilotDay day, DateTime now) {
  if (day.episodes.isEmpty) return const ReviewEvidence(null, '워치 구간 없음');
  final included = <String>[];
  final excluded = <String>[];
  var duration = Duration.zero;
  for (final item in day.episodes) {
    final episode = item.episode;
    if (episode.end.isAfter(now)) {
      excluded.add('워치 ${item.anchorId} · 아직 끝나지 않은 구간');
      continue;
    }
    for (final sample in episode.samples) {
      if (sample.stage.isAsleep) {
        included.add('워치 ${sample.id}');
      } else {
        excluded.add('워치 ${sample.id} · ${sample.stage.label}');
      }
    }
    duration += episode.asleep;
  }
  if (included.isEmpty) {
    return ReviewEvidence(null, '수면으로 추정된 완료 구간 없음', excluded: excluded);
  }
  return ReviewEvidence(
    duration.inMicroseconds / Duration.microsecondsPerMinute,
    '에피소드별 겹침을 제거한 수면 구간',
    sources: included,
    excluded: excluded,
  );
}

ReviewEvidence _daily(DailySleep? sleep) {
  if (sleep == null || !sleep.hasData) {
    return ReviewEvidence(
      null,
      sleep?.hasIncomplete == true ? '수면량을 계산할 정보가 부족해요.' : '수면 기록 없음',
      daily: sleep,
    );
  }
  final exact = sleep.isRange || sleep.hasIncomplete ? null : sleep.total;
  return ReviewEvidence(
    exact == null
        ? null
        : exact.inMicroseconds / Duration.microsecondsPerMinute,
    ReviewMetric.daily.rule,
    daily: sleep,
  );
}

class DayReview {
  DayReview(this.date, this.metrics);
  final DateTime date;
  final Map<ReviewMetric, ReviewEvidence> metrics;

  // Daily totals need adjacent nights, which a single PilotDay cannot provide.
  factory DayReview.fromSnapshot(
    SleepEvidenceSnapshot snapshot,
    DateTime date,
  ) => DayReview.from(
    snapshot.records.day(date),
    snapshot.now,
    daily: snapshot.daily(pilotDate(date)),
  );

  factory DayReview.from(PilotDay day, DateTime asOf, {DailySleep? daily}) =>
      DayReview(day.date, {
        for (final metric in ReviewMetric.values)
          metric: switch (metric) {
            ReviewMetric.manual => _manual(day, asOf),
            ReviewMetric.watch => _watch(day, asOf),
            ReviewMetric.daily => _daily(daily),
            _ => _rating(day.feelings, metric, asOf),
          },
      });
}

class WeekMetricSummary {
  WeekMetricSummary(this.metric, this.days);
  final ReviewMetric metric;
  final List<DayReview> days;
  List<DayReview> get included =>
      days.where((day) => day.metrics[metric]!.value != null).toList();
  num? get median {
    final sorted = included.map((day) => day.metrics[metric]!.value!).toList()
      ..sort();
    if (sorted.length < minimumSummaryDays) return null;
    final mid = sorted.length ~/ 2;
    return sorted.length.isOdd
        ? sorted[mid]
        : (sorted[mid - 1] + sorted[mid]) / 2;
  }

  Map<int, int> get distribution {
    if (!metric.isRating || median == null) return {};
    final counts = <int, int>{for (var i = 1; i <= 5; i++) i: 0};
    for (final day in included) {
      final score = day.metrics[metric]!.value!.toInt();
      counts[score] = counts[score]! + 1;
    }
    return counts;
  }
}

class WeekReview {
  WeekReview._(this.start, this.days);
  final DateTime start;
  final List<DayReview> days;
  DateTime get end => reviewDate(start, 6);
  WeekMetricSummary summary(ReviewMetric metric) =>
      WeekMetricSummary(metric, days);

  factory WeekReview.from(PilotSnapshot sources, DateTime week, DateTime now) =>
      WeekReview.fromSnapshot(
        SleepEvidenceSnapshot(sources, const {}, now),
        week,
      );

  factory WeekReview.fromSnapshot(
    SleepEvidenceSnapshot snapshot,
    DateTime week,
  ) {
    final monday = weekStart(week);
    final today = reviewDate(snapshot.now);
    return WeekReview._(monday, [
      for (int i = 0; i < 7; i++)
        if (!reviewDate(monday, i).isAfter(today))
          DayReview.fromSnapshot(snapshot, reviewDate(monday, i)),
    ]);
  }
}
