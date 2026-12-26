import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'lato_layout.dart';
import 'lato_symbol.dart';

const _channel = MethodChannel('lato/morning_reminder');

class MorningReminderRow extends StatefulWidget {
  const MorningReminderRow({required this.busy, required this.run, super.key});

  final bool busy;
  final Future<void> Function(Future<String?> Function()) run;

  static bool get supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<void> disable() => _channel.invokeMethod<void>('disable');

  @override
  State<MorningReminderRow> createState() => _MorningReminderRowState();
}

class _MorningReminderRowState extends State<MorningReminderRow> {
  late final AppLifecycleListener _listener;
  late var _settings = _channel.invokeMapMethod<String, Object?>('read');

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(onResume: _reload);
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  void _reload() => setState(() {
    _settings = _channel.invokeMapMethod<String, Object?>('read');
  });

  Future<void> _choose(TimeOfDay? current) async {
    final choice = await showDialog<bool>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('아침 기록 알림'),
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 0, 24, 12),
            child: Text('매일 선택한 시각에 조용히 알려드려요. 절전 상태에서는 알림이 늦어질 수 있어요.'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(current == null ? '알림 시각 선택' : '알림 시각 변경'),
          ),
          if (current != null)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('알림 끄기'),
            ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('취소'),
          ),
        ],
      ),
    );
    if (!mounted || choice == null) return;
    final time = choice
        ? await showTimePicker(
            context: context,
            initialTime: current ?? const TimeOfDay(hour: 8, minute: 0),
            helpText: '아침 기록 알림',
            confirmText: '알림 켜기',
          )
        : null;
    if (!mounted || (choice && time == null)) return;
    await widget.run(() async {
      if (time == null) {
        await MorningReminderRow.disable();
        return '아침 기록 알림을 껐어요.';
      }
      final enabled = await _channel.invokeMethod<bool>(
        'enable',
        time.hour * 60 + time.minute,
      );
      return enabled == true
          ? '아침 기록 알림을 설정했어요.'
          : 'Android 설정에서 LATO의 알림을 허용해 주세요.';
    });
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, Object?>?>(
    future: _settings,
    builder: (context, state) {
      final minute = state.data?['minute'] as int?;
      final time = minute == null
          ? null
          : TimeOfDay(hour: minute ~/ 60, minute: minute % 60);
      final label = switch (time) {
        _ when state.hasError => '다시 불러오기',
        null => '끔',
        _ when state.data?['allowed'] != true => '알림 차단됨',
        TimeOfDay value => value.format(context),
      };
      return LatoListRow(
        title: '아침 기록 알림',
        icon: LatoGlyph.wake,
        value: label,
        onTap: widget.busy || state.connectionState != ConnectionState.done
            ? null
            : state.hasError
            ? _reload
            : () => _choose(time),
      );
    },
  );
}
