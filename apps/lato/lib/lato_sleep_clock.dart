import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sleep_journal/design/app_radii.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/presentation/sleep_presentation_helpers.dart';

import 'lato_clock_face.dart';
import 'lato_night_sky.dart';
import 'sleep_evidence.dart';

/// Keep watch timestamps on the same clock. A partial timezone would mix
/// UTC with local wall time, so use UTC for both ends in that case.
class SleepClockTimes {
  const SleepClockTimes(
    this.start,
    this.end, {
    this.utc = false,
    this.offsetChanged = false,
  });

  factory SleepClockTimes.from(
    SleepMeasurement value, {
    bool useAttempt = false,
  }) {
    final watch = value.episode?.episode;
    if (watch == null) {
      final bed =
          (useAttempt ? value.diary?.attemptSleepAt : value.diary?.bedEnteredAt)
              ?.toLocal();
      final wake = value.diary?.finalWakeAt?.toLocal();
      return SleepClockTimes(
        bed,
        wake,
        offsetChanged: bed?.timeZoneOffset != wake?.timeZoneOffset,
      );
    }
    final first = watch.sleepStartSample;
    final last = watch.sleepEndSample;
    if (first == null || last == null) return const SleepClockTimes(null, null);
    if (first.startOffsetMinutes == null || last.endOffsetMinutes == null) {
      return SleepClockTimes(first.start.toUtc(), last.end.toUtc(), utc: true);
    }
    return SleepClockTimes(
      first.displayStart,
      last.displayEnd,
      offsetChanged: first.startOffsetMinutes != last.endOffsetMinutes,
    );
  }

  final DateTime? start;
  final DateTime? end;
  final bool utc;
  final bool offsetChanged;

  bool get fitsDial {
    final from = start;
    final to = end;
    if (from == null || to == null || offsetChanged) return false;
    final span = to.difference(from);
    return span > Duration.zero && span < const Duration(hours: 12);
  }

  String get startLabel => _format(start);
  String get endLabel => _format(end);
  static String _format(DateTime? t) =>
      t == null ? '—' : DateFormat('HH:mm').format(t);
}

class LatoSleepClock extends StatelessWidget {
  const LatoSleepClock({
    required this.day,
    required this.duration,
    required this.onOpen,
    super.key,
  });

  final DaySleepEvidence day;
  final String? duration;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final value = day.representative;
    final partial = day.partialDiary;
    final interval = partial?.recordedInterval;
    final times = partial != null
        ? SleepClockTimes.from(partial, useAttempt: true)
        : value == null
        ? null
        : SleepClockTimes.from(value);
    final watch = value?.source == SleepEvidenceSource.watch;
    final empty = day.measurements.isEmpty && !day.choiceUnavailable;
    final compare = day.needsComparison && day.choice == null;
    final unclassified =
        value?.episode?.kind == 'unclassified' &&
        day.measurements.length == 1 &&
        day.otherMeasurements.isEmpty;
    final source = switch (value) {
      final item? =>
        item.source == SleepEvidenceSource.watch ? '워치 추정' : '일지 기준',
      null when day.choiceUnavailable => '출처 다시 선택',
      null when partial != null => '기록 보완하기',
      null when empty => '수면 기록 보기',
      null => '기록 확인하기',
    };
    final status = day.choiceUnavailable
        ? '선택한 출처를 사용할 수 없어요'
        : empty
        ? '지난밤은 어땠나요?'
        : '수면 시간 미확인';
    final large = MediaQuery.textScalerOf(context).scale(16) > 20;
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (duration != null || interval != null) ...[
          Text(
            interval == null ? '본수면' : '취침 시도 ~ 기상',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          _DurationText(duration ?? formatSleepDuration(interval)),
        ] else ...[
          if (empty) const LatoNightSky(size: 68) else const LatoMoon(),
          const SizedBox(height: AppSpacing.sm),
          Text(
            status,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
        ],
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                source,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: colors.primary),
          ],
        ),
      ],
    );
    return MergeSemantics(
      child: Semantics(
        button: true,
        onTapHint: '하루 수면 상세 보기',
        child: InkWell(
          onTap: onOpen,
          borderRadius: BorderRadius.circular(AppRadii.group),
          child: Column(
            children: [
              if (large || (times != null && !times.fitsDial))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: content,
                )
              else
                LatoClockFace(
                  center: content,
                  diameter: (MediaQuery.sizeOf(context).height * .355).clamp(
                    235,
                    342,
                  ),
                  start: times?.fitsDial == true ? times?.start : null,
                  end: times?.fitsDial == true ? times?.end : null,
                ),
              if (times != null) ...[
                const SizedBox(height: AppSpacing.md),
                _TimePair(times: times, watch: watch, attempt: partial != null),
              ],
              if (partial != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  partial.upperBound != null
                      ? '중간에 깬 시간을 입력하면 수면량을 볼 수 있어요.'
                      : '잠들기까지 걸린 시간과 중간 각성을 확인해 주세요.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
              if (times?.utc == true || compare || unclassified) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  [
                    if (times?.utc == true) 'UTC 기준',
                    if (unclassified) '수면 종류 미확인',
                    if (compare) '출처 비교 필요',
                  ].join(' · '),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.primary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _DurationText extends StatelessWidget {
  const _DurationText(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Text.rich(
      TextSpan(
        children: [
          for (final part in RegExp(r'\d+|\D+').allMatches(text))
            TextSpan(
              text: part[0],
              style: TextStyle(
                fontSize: int.tryParse(part[0]!) == null ? 16 : 46,
                letterSpacing: int.tryParse(part[0]!) == null ? -.2 : -1.5,
              ),
            ),
        ],
      ),
      textAlign: TextAlign.center,
      style: TextStyle(
        height: 1.1,
        color: colors.onSurface,
        fontWeight: FontWeight.w700,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}

class _TimePair extends StatelessWidget {
  const _TimePair({
    required this.times,
    required this.watch,
    required this.attempt,
  });
  final SleepClockTimes times;
  final bool watch;
  final bool attempt;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dated =
        !times.fitsDial && !DateUtils.isSameDay(times.start, times.end);
    final stacked = dated || MediaQuery.textScalerOf(context).scale(16) > 20;
    Widget time(String label, String clock, DateTime? date) => Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.sm,
      children: [
        SizedBox(
          width: stacked ? double.infinity : null,
          child: Text(
            dated && date != null
                ? '$label · ${DateFormat('M/d').format(date)}'
                : label,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        Text(
          clock,
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 21,
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 380),
      child: Row(
        children: [
          Expanded(
            child: time(
              watch
                  ? '추정 입면'
                  : attempt
                  ? '취침 시도'
                  : '누운 시각',
              times.startLabel,
              times.start,
            ),
          ),
          SizedBox(
            height: stacked ? 40 : 18,
            child: VerticalDivider(width: 1, color: colors.outlineVariant),
          ),
          Expanded(
            child: time(watch ? '추정 기상' : '기상 시각', times.endLabel, times.end),
          ),
        ],
      ),
    );
  }
}
