import 'package:health_sleep/health_sleep.dart';

import 'apple_watch_daily.dart';

DateTime pilotDate(DateTime date) => DateTime(date.year, date.month, date.day);
String pilotDateKey(DateTime date) =>
    pilotDate(date).toIso8601String().substring(0, 10);

class EpisodeChoice {
  EpisodeChoice(
    this.anchorId,
    this.memberIds,
    this.date,
    this.sessionId,
    this.kind,
  );
  final String anchorId;
  final Set<String> memberIds;
  final DateTime date;
  final String? sessionId;
  final String kind;
}

class PilotObservation {
  const PilotObservation({
    required this.id,
    required this.metric,
    required this.value,
    required this.observedAt,
    required this.recordedAt,
    required this.offsetMinutes,
    this.contextType = 'auto',
    this.contextId,
    this.contextMembers,
  });
  final String id;
  final String metric;
  final int value;
  final DateTime observedAt;
  final DateTime recordedAt;
  final int offsetMinutes;
  final String contextType;
  final String? contextId;
  final Set<String>? contextMembers;
  DateTime get date =>
      pilotDate(observedAt.toUtc().add(Duration(minutes: offsetMinutes)));
}

class PilotEpisode {
  PilotEpisode(
    this.date,
    this.episode,
    this.candidates,
    this.choices,
    Set<String> sessionIds,
  ) : memberIds = episode.samples.map((s) => s.id).toSet() {
    if (choices.isEmpty) return;
    if (choices.length != 1 || !memberIds.contains(choices.first.anchorId)) {
      status = 'recheck';
      return;
    }
    final saved = choices.single;
    kind = saved.kind;
    if (saved.sessionId != null && !sessionIds.contains(saved.sessionId)) {
      status = 'recheck';
      return;
    }
    sessionId = saved.sessionId;
    status = 'confirmed';
  }

  final DateTime date;
  final WatchSleepEpisode episode;
  final List<SleepSession> candidates;
  final List<EpisodeChoice> choices;
  final Set<String> memberIds;
  String? sessionId;
  String status = 'unlinked';
  String kind = 'unclassified';
  String get anchorId =>
      choices.length == 1 && memberIds.contains(choices.single.anchorId)
      ? choices.single.anchorId
      : episode.samples.first.id;
  bool matchesMembers(Set<String>? ids) =>
      ids != null &&
      ids.length == memberIds.length &&
      memberIds.containsAll(ids);
}

class PilotFeeling {
  const PilotFeeling({
    required this.id,
    required this.metric,
    required this.source,
    required this.value,
    required this.date,
    this.observedAt,
    this.recordedAt,
    this.offsetMinutes,
    this.sessionId,
    this.watchAnchor,
    this.wakeAt,
    this.wakeSource,
    required this.status,
  });
  final String id, metric, source, status;
  final int value;
  final DateTime date;
  final int? offsetMinutes;
  final DateTime? observedAt, recordedAt, wakeAt;
  final String? wakeSource, sessionId, watchAnchor;

  bool get isMorningScore =>
      metric == 'refreshment' && value >= 1 && value <= 5;
}

class PilotDay {
  const PilotDay(
    this.date,
    this.sessions,
    this.episodes,
    this.feelings,
    this.orphanLinks,
  );
  final DateTime date;
  final List<SleepSession> sessions;
  final List<PilotEpisode> episodes;
  final List<PilotFeeling> feelings;
  final List<EpisodeChoice> orphanLinks;
}

class PilotSnapshot {
  PilotSnapshot({
    required this.sessions,
    required List<WatchSleepDay> watchDays,
    required List<SleepCheckIn> checkIns,
    required List<PilotObservation> observations,
    required List<EpisodeChoice> links,
  }) {
    final sessionIds = _sessionsById.keys.toSet();
    final bySample = <String, List<EpisodeChoice>>{};
    for (final link in links) {
      for (final id in link.memberIds) {
        (bySample[id] ??= []).add(link);
      }
    }
    final overlapsByEpisode = <WatchSleepEpisode, List<SleepSession>>{};
    final orderedEpisodes = watchDays.expand((d) => d.episodes).toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    final orderedSessions =
        sessions
            .where((s) => sessionStart(s) != null && s.finalWakeAt != null)
            .toList()
          ..sort((a, b) => sessionStart(a)!.compareTo(sessionStart(b)!));
    var cursor = 0;
    final active = <SleepSession>[];
    for (final e in orderedEpisodes) {
      active.removeWhere((s) => !s.finalWakeAt!.isAfter(e.start));
      while (cursor < orderedSessions.length &&
          sessionStart(orderedSessions[cursor])!.isBefore(e.end)) {
        final s = orderedSessions[cursor++];
        if (s.finalWakeAt!.isAfter(e.start)) active.add(s);
      }
      overlapsByEpisode[e] = active.where((s) => overlaps(s, e)).toList();
    }
    final matchedChoices = <EpisodeChoice>{};
    final claims = <String, int>{};
    for (final day in watchDays) {
      for (final episode in day.episodes) {
        final choices = {
          for (final sample in episode.samples) ...?bySample[sample.id],
        }.toList();
        matchedChoices.addAll(choices);
        final resolved = PilotEpisode(
          day.date,
          episode,
          overlapsByEpisode[episode]!,
          choices,
          sessionIds,
        );
        episodes.add(resolved);
        for (final id in resolved.memberIds) {
          _episodesBySample[id] = resolved;
        }
        for (final id in {
          ...resolved.candidates.map((s) => s.id),
          ?resolved.sessionId,
        }) {
          claims[id] = (claims[id] ?? 0) + 1;
        }
      }
    }
    orphanLinks.addAll(links.where((link) => !matchedChoices.contains(link)));
    for (final e in episodes.where((e) => e.choices.isEmpty)) {
      if (e.candidates.isEmpty) continue;
      e.status = 'ambiguous';
      if (e.candidates.length != 1 || !e.episode.hasMeasuredSleep) continue;
      final s = e.candidates.single;
      // A split or competing episode cannot claim the same diary automatically.
      if (claims[s.id] != 1) continue;
      final sleepStart = e.episode.sleepStart!;
      final sleepEnd = e.episode.sleepEnd!;
      final endGap = sleepEnd.difference(s.finalWakeAt!).abs();
      final start = sessionStart(s)!;
      final coverageStart = sleepStart.isAfter(start) ? sleepStart : start;
      final coverageEnd = sleepEnd.isBefore(s.finalWakeAt!)
          ? sleepEnd
          : s.finalWakeAt!;
      final overlap = coverageEnd.difference(coverageStart).inMilliseconds;
      final diaryLength = s.finalWakeAt!.difference(start).inMilliseconds;
      final episodeLength = sleepEnd.difference(sleepStart).inMilliseconds;
      // Product rule: overlap at least half of BOTH intervals, end within 60 min.
      if (endGap > const Duration(hours: 1) ||
          overlap * 2 < diaryLength ||
          overlap * 2 < episodeLength) {
        continue;
      }
      e.sessionId = s.id;
      e.status = 'auto';
    }
    for (final c in checkIns) {
      final s = session(c.sleepSessionId);
      if (s == null) continue;
      final metrics = {
        (switch (c.type) {
          SleepCheckInType.daytime => 'sleepiness',
          SleepCheckInType.morning => 'morningSleepiness',
          SleepCheckInType.evening => 'eveningSleepiness',
        }): c.sleepiness,
        (switch (c.type) {
          SleepCheckInType.morning => 'refreshment',
          SleepCheckInType.daytime => 'daytimeRefreshment',
          SleepCheckInType.evening => 'eveningRefreshment',
        }): c.refreshment,
        'fatigue': c.fatigue,
        'mentalClarity': c.mentalClarity,
        'physicalFatigue': c.physicalFatigue,
        'muscleSoreness': c.muscleSoreness,
        'kss': c.kss,
      };
      for (final metric in metrics.entries) {
        if (metric.value == null) continue;
        feelings.add(
          PilotFeeling(
            id: c.id,
            metric: metric.key,
            source: 'journal_checkin',
            value: metric.value!,
            date: s.sleepDate,
            observedAt: c.recordedAt.toUtc(),
            recordedAt: c.createdAt.toUtc(),
            sessionId: s.id,
            wakeAt: s.finalWakeAt?.toUtc(),
            wakeSource: s.finalWakeAt == null ? null : 'manual',
            status: 'confirmed',
          ),
        );
      }
    }
    for (final s in sessions) {
      for (final entry in {
        'refreshment': s.morningRefreshment,
        'morningSleepiness': s.morningSleepiness,
      }.entries) {
        if (entry.value == null) continue;
        // Keep the legacy answer and its lack of observation timestamp visible.
        feelings.add(
          PilotFeeling(
            id: s.id,
            metric: entry.key,
            source: 'legacy_session',
            value: entry.value!,
            date: s.sleepDate,
            sessionId: s.id,
            wakeAt: s.finalWakeAt?.toUtc(),
            wakeSource: s.finalWakeAt == null ? null : 'manual',
            status: 'confirmed',
          ),
        );
      }
    }
    feelings.addAll(observations.map(resolve));
    feelings.sort((a, b) {
      final t = (a.observedAt?.microsecondsSinceEpoch ?? -1).compareTo(
        b.observedAt?.microsecondsSinceEpoch ?? -1,
      );
      return t == 0 ? a.id.compareTo(b.id) : t;
    });
  }

  final List<SleepSession> sessions;
  late final _sessionsById = {for (final s in sessions) s.id: s};
  final _episodesBySample = <String, PilotEpisode>{};
  final episodes = <PilotEpisode>[];
  final feelings = <PilotFeeling>[];
  final orphanLinks = <EpisodeChoice>[];

  static DateTime? sessionStart(SleepSession s) =>
      s.estimatedSleepAt ?? s.attemptSleepAt ?? s.lightsOutAt ?? s.bedEnteredAt;
  static bool overlaps(SleepSession s, WatchSleepEpisode e) {
    final start = sessionStart(s);
    final end = s.finalWakeAt;
    final sleepStart = e.sleepStart;
    final sleepEnd = e.sleepEnd;
    return start != null &&
        end != null &&
        sleepStart != null &&
        sleepEnd != null &&
        start.isBefore(end) &&
        start.isBefore(sleepEnd) &&
        end.isAfter(sleepStart);
  }

  SleepSession? session(String? id) => _sessionsById[id];
  PilotEpisode? episodeForSample(String? id) => _episodesBySample[id];
  late final _wakes = [
    for (final s in sessions)
      if (s.finalWakeAt != null)
        (wake: s.finalWakeAt!, type: 'manual', id: s.id),
    for (final e in episodes)
      if (e.episode.hasMeasuredSleep &&
          session(e.sessionId)?.finalWakeAt == null)
        (wake: e.episode.sleepEnd!, type: 'watch', id: e.anchorId),
  ]..sort((a, b) => a.wake.compareTo(b.wake));

  List<({String type, String id})> contexts(DateTime observed) {
    final earliest = observed.subtract(const Duration(hours: 16));
    int lo = 0, hi = _wakes.length;
    while (lo < hi) {
      final mid = (lo + hi) ~/ 2;
      if (_wakes[mid].wake.isBefore(earliest)) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    return [
      for (
        var i = lo;
        i < _wakes.length && !_wakes[i].wake.isAfter(observed);
        i++
      )
        (type: _wakes[i].type, id: _wakes[i].id),
    ];
  }

  PilotFeeling resolve(PilotObservation o) {
    String? target = o.contextId;
    var type = o.contextType;
    var status = 'confirmed';
    if (type == 'auto') {
      final options = contexts(o.observedAt);
      status = options.isEmpty ? 'unlinked' : 'ambiguous';
      if (options.length == 1) {
        type = options.single.type;
        target = options.single.id;
        final e = episodeForSample(target);
        if (type == 'manual' ||
            (e != null &&
                e.status != 'recheck' &&
                e.status != 'ambiguous' &&
                e.kind != 'nap')) {
          status = 'auto';
        }
      }
    }
    String? sessionId, anchor, wakeSource;
    DateTime? wake;
    if (status == 'confirmed' || status == 'auto') {
      if (type == 'manual') {
        final s = session(target);
        sessionId = target;
        if (s == null) {
          status = 'recheck';
        } else {
          wake = s.finalWakeAt?.toUtc();
          if (wake != null) wakeSource = 'manual';
        }
      } else if (type == 'watch') {
        final e = episodeForSample(target);
        anchor = target;
        if (e == null ||
            !e.episode.hasMeasuredSleep ||
            (o.contextType == 'watch' && !e.matchesMembers(o.contextMembers))) {
          status = 'recheck';
        } else {
          wake = e.episode.sleepEnd!.toUtc();
          wakeSource = 'watch';
        }
      } else {
        status = 'unlinked';
      }
    }
    return PilotFeeling(
      id: o.id,
      metric: o.metric,
      source: 'quick',
      value: o.value,
      date: o.date,
      observedAt: o.observedAt,
      recordedAt: o.recordedAt,
      offsetMinutes: o.offsetMinutes,
      wakeAt: wake,
      wakeSource: wakeSource,
      sessionId: sessionId,
      watchAnchor: anchor,
      status: status,
    );
  }

  List<Map<String, Object?>> exportLinks() => [
    for (final e in episodes)
      {
        'type': 'watch_episode',
        'rule_version': 1,
        'day': pilotDateKey(e.date),
        'date_basis': e.episode.dateBasisLabel,
        'anchor_id': e.anchorId,
        'sample_ids': e.memberIds.toList()..sort(),
        'session_id': e.sessionId,
        'candidate_session_ids': e.candidates.map((s) => s.id).toList()..sort(),
        'status': e.status,
        'kind': e.kind,
      },
    for (final f in feelings)
      {
        'type': 'feeling',
        'rule_version': 1,
        'day': pilotDateKey(f.date),
        'id': f.id,
        'metric': f.metric,
        'source': f.source,
        'status': f.status,
        'session_id': f.sessionId,
        'watch_anchor': f.watchAnchor,
        'wake_source': f.wakeSource,
        'wake_at_utc': f.wakeAt?.toUtc().toIso8601String(),
      },
    for (final l in orphanLinks)
      {
        'type': 'missing_watch_episode',
        'rule_version': 1,
        'day': pilotDateKey(l.date),
        'anchor_id': l.anchorId,
        'session_id': l.sessionId,
        'status': 'recheck',
        'kind': l.kind,
      },
  ];

  /// Navigation only. A related source keeps its original day in all summaries.
  List<({DateTime date, String label, String id})> relatedDates(PilotDay day) {
    final related = <({DateTime date, String label, String id})>{};
    final manuals = day.sessions.map((s) => s.id).toSet();
    final anchors = {for (final e in day.episodes) ...e.memberIds};
    void add(DateTime date, String label, String id) {
      if (pilotDate(date) != day.date) {
        related.add((date: pilotDate(date), label: label, id: id));
      }
    }

    void manualDate(String? id) {
      final s = session(id);
      if (s != null) add(s.sleepDate, '수동 일지 · 저장된 기상일', s.id);
    }

    void watchDate(PilotEpisode? e) {
      if (e != null) {
        add(e.date, '워치 원본 · ${e.episode.dateBasisLabel}', e.anchorId);
      }
    }

    for (final e in episodes) {
      if (manuals.contains(e.sessionId)) watchDate(e);
    }
    for (final e in day.episodes) {
      manualDate(e.sessionId);
    }
    for (final f in feelings) {
      if (manuals.contains(f.sessionId) || anchors.contains(f.watchAnchor)) {
        add(
          f.date,
          f.source == 'quick' ? '체감 · 관찰 당시 날짜' : '체감 · 연결된 일지 날짜',
          f.id,
        );
      }
    }
    for (final f in day.feelings) {
      manualDate(f.sessionId);
      watchDate(episodeForSample(f.watchAnchor));
    }
    return related.toList()..sort((a, b) {
      final date = a.date.compareTo(b.date);
      return date == 0 ? a.label.compareTo(b.label) : date;
    });
  }

  PilotDay day(DateTime input) {
    final date = pilotDate(input);
    bool same(DateTime value) => pilotDate(value) == date;
    return PilotDay(
      date,
      sessions.where((s) => same(s.sleepDate)).toList(),
      episodes.where((e) => same(e.date)).toList(),
      feelings.where((f) => same(f.date)).toList(),
      orphanLinks.where((l) => same(l.date)).toList(),
    );
  }
}
