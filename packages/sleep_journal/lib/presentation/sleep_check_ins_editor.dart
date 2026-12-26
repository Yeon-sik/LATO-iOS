import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../design/app_spacing.dart';
import '../design/journal_button.dart';
import '../design/journal_disclosure.dart';

import 'package:health_sleep/data/sleep_check_in_json_mapper.dart';
import 'package:health_sleep/domain/sleep_check_in.dart';

import 'sleep_date_time_field.dart';
import 'sleep_presentation_helpers.dart';
import 'sleep_rating_picker.dart';

const sleepCheckInMetricLabels = {
  'sleepiness': '졸림 · 잠이 오는 정도',
  'fatigue': '피로 · 기운이 없는 정도',
  'mental_clarity': '정신 선명도 · 생각이 또렷한 정도',
  'physical_fatigue': '신체 피로 · 몸이 지친 정도',
  'muscle_soreness': '근육통',
};

// App wording based on the nine KSS anchors, doi:10.1007/s41105-016-0048-8.
const sleepKssMeanings = {
  1: '극도로 또렷하게 깨어 있음',
  2: '매우 또렷하게 깨어 있음',
  3: '또렷하게 깨어 있음',
  4: '비교적 또렷하게 깨어 있음',
  5: '또렷하지도 졸리지도 않음',
  6: '졸림의 징후가 조금 있음',
  7: '졸리지만 깨어 있으려 애쓸 필요는 없음',
  8: '졸려서 깨어 있으려 조금 애써야 함',
  9: '매우 졸려서 잠들지 않으려 몹시 애써야 함',
};

String sleepCheckInElapsedLabel(SleepCheckIn checkIn, DateTime? finalWakeAt) {
  final elapsed = checkIn.sinceWake(finalWakeAt);
  if (elapsed == null) return '최종 기상 시각 미입력';
  if (elapsed.isNegative) return '최종 기상 전 기록 · 시각을 확인하세요';
  return '기상 후 ${formatSleepDuration(elapsed)}';
}

class SleepCheckInsEditor extends StatelessWidget {
  const SleepCheckInsEditor({
    required this.sessionId,
    required this.type,
    required this.checkIns,
    required this.onChanged,
    this.finalWakeAt,
    this.legacySleepiness,
    super.key,
  });
  final String sessionId;
  final SleepCheckInType type;
  final List<SleepCheckIn> checkIns;
  final DateTime? finalWakeAt;
  final int? legacySleepiness;
  final ValueChanged<List<SleepCheckIn>> onChanged;

  void _edit(SleepCheckIn value, String key, Object? replacement) {
    const mapper = SleepCheckInJsonMapper();
    final updated = mapper.fromJson({
      ...mapper.toJson(value),
      key: replacement,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });
    onChanged([
      for (final item in checkIns) item.id == value.id ? updated : item,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final entries = sortSleepCheckIns(
      checkIns.where((item) => item.type == type),
    );
    final morning = type == SleepCheckInType.morning;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (entries.isEmpty)
          Text(
            morning
                ? '아침 졸림과 피로를 각각 기록하세요.'
                : '기상 후 몇 시간 뒤의 상태를 이 수면에 연결해 기록하세요.',
          ),
        if (morning && legacySleepiness != null)
          Text('이전 아침 졸림: $legacySleepiness/5 · 관찰 시각 미확인'),
        for (final value in entries)
          JournalDisclosure(
            key: ValueKey(value.id),
            tileKey: ValueKey('check-in-${value.id}'),
            initiallyExpanded: true,
            title: formatSleepTime(value.recordedAt),
            subtitle: sleepCheckInElapsedLabel(value, finalWakeAt),
            children: [
              SleepDateTimeField(
                label: '상태를 기록한 시각',
                value: value.recordedAt,
                defaultDate: value.recordedAt,
                allowClear: false,
                onChanged: (at) {
                  if (at != null) {
                    _edit(value, 'recorded_at', at.toUtc().toIso8601String());
                  }
                },
              ),
              if (type == SleepCheckInType.daytime) ...[
                const SizedBox(height: AppSpacing.sm),
                const Text('최근 5분 동안 느낀 졸림을 선택하세요.'),
                const SizedBox(height: AppSpacing.sm),
                SleepRatingPicker(
                  key: ValueKey('${value.id}-kss'),
                  label: '오후 졸림 (KSS, 1~9)',
                  value: value.kss,
                  maxRating: 9,
                  meanings: sleepKssMeanings,
                  onChanged: (rating) => _edit(value, 'kss', rating),
                ),
                const Text('선택한 점수를 다시 누르면 지워집니다.'),
              ],
              for (final metric in sleepCheckInMetricLabels.entries)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: SleepRatingPicker(
                    key: ValueKey('${value.id}-${metric.key}'),
                    label:
                        '${morning && metric.key == 'sleepiness' ? '아침 ' : ''}${metric.value} (1~5)',
                    value:
                        const SleepCheckInJsonMapper().toJson(value)[metric.key]
                            as int?,
                    onChanged: (rating) => _edit(value, metric.key, rating),
                  ),
                ),
              TextFormField(
                key: ValueKey('${value.id}-note'),
                initialValue: value.note,
                maxLength: 4000,
                minLines: 1,
                maxLines: 3,
                decoration: const InputDecoration(labelText: '상태 메모 (선택)'),
                onChanged: (note) =>
                    _edit(value, 'note', note.isEmpty ? null : note),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: JournalButton(
                  destructive: true,
                  onPressed: () async {
                    final remove = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('상태 기록을 삭제할까요?'),
                        content: Text(formatSleepTime(value.recordedAt)),
                        actions: [
                          JournalButton(
                            onPressed: () => Navigator.pop(context, false),
                            label: '취소',
                          ),
                          JournalButton(
                            destructive: true,
                            onPressed: () => Navigator.pop(context, true),
                            label: '삭제',
                          ),
                        ],
                      ),
                    );
                    if (remove == true && context.mounted) {
                      onChanged(
                        checkIns.where((item) => item.id != value.id).toList(),
                      );
                    }
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: '이 상태 기록 삭제',
                ),
              ),
            ],
          ),
        JournalButton(
          kind: JournalButtonKind.outlined,
          key: ValueKey('add-${type.name}-check-in'),
          icon: const Icon(Icons.add),
          label: morning ? '아침 상태 기록' : '낮 상태 기록',
          onPressed: () => onChanged([
            ...checkIns,
            SleepCheckIn(
              id: const Uuid().v4(),
              sleepSessionId: sessionId,
              type: type,
              recordedAt: DateTime.now(),
            ),
          ]),
        ),
      ],
    );
  }
}
