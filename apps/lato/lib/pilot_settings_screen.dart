import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sleep_journal/design/app_spacing.dart';
import 'package:sleep_journal/design/journal_button.dart';

import 'apple_watch_screen.dart';
import 'journal.dart';
import 'journal_backup.dart';
import 'lato_layout.dart';
import 'lato_symbol.dart';
import 'morning_reminder.dart';
import 'pilot_controls.dart';
import 'privacy_dialog.dart';
import 'store_config.dart';

class PilotSettingsScreen extends StatefulWidget {
  const PilotSettingsScreen({
    required this.journal,
    this.appearance = LatoAppearance.system,
    this.onAppearanceChanged,
    this.embedded = false,
    this.personalSettings,
    this.accountSettings,
    this.onBusyChanged,
    this.onRecordsErased,
    this.onRecordsRestored,
    super.key,
  });
  final LatoJournal journal;
  final LatoAppearance appearance;
  final Future<void> Function(LatoAppearance)? onAppearanceChanged;
  final bool embedded;
  final WidgetBuilder? personalSettings;
  final WidgetBuilder? accountSettings;
  final ValueChanged<bool>? onBusyChanged;
  final VoidCallback? onRecordsErased;
  final VoidCallback? onRecordsRestored;

  @override
  State<PilotSettingsScreen> createState() => _PilotSettingsScreenState();
}

class _PilotSettingsScreenState extends State<PilotSettingsScreen> {
  late final controls = PilotControls(widget.journal);
  late Future<bool> consent = controls.usageEnabled;
  int _reminderRevision = 0;
  bool busy = false;

  Future<bool> _confirm(
    String title,
    String description,
    String action, {
    bool destructive = false,
  }) async =>
      await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(child: Text(description)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('취소'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: destructive
                  ? TextButton.styleFrom(
                      foregroundColor: Theme.of(ctx).colorScheme.error,
                    )
                  : null,
              child: Text(action),
            ),
          ],
        ),
      ) ??
      false;

  Future<void> _run(Future<String?> Function() action) async {
    if (busy) return;
    setState(() => busy = true);
    widget.onBusyChanged?.call(true);
    try {
      final status = await action();
      if (status != null) _showStatus(status);
    } on PlatformException catch (error) {
      _showStatus(switch (error.code) {
        'export_cleanup_after_save' =>
          '외부 파일은 저장됐어요. 임시 사본 정리를 마치려면 LATO를 다시 열어 주세요.',
        'export_cleanup_failed' => '저장은 취소됐어요. 임시 사본 정리를 마치려면 LATO를 다시 열어 주세요.',
        'export_interrupted' => '저장 창이 닫혔어요. 내보내기를 다시 시작해 주세요.',
        'backup_empty' => '아직 백업할 기록이 없어요.',
        'backup_too_large' => '10 MiB 이하의 LATO JSON 파일을 선택해 주세요.',
        'backup_interrupted' => '파일 선택 창이 닫혔어요. 복원을 다시 시작해 주세요.',
        'backup_read_failed' ||
        'backup_unavailable' => '백업 파일을 열지 못했어요. 파일을 기기에 저장한 뒤 다시 시도해 주세요.',
        'reminder_unavailable' => '아침 알림을 변경하지 못했어요. 잠시 후 다시 시도해 주세요.',
        _ => '파일 작업을 마치지 못했어요. 잠금을 해제하고 저장 위치와 여유 공간을 확인해 주세요.',
      });
    } catch (_) {
      _showStatus('작업을 마치지 못했어요. 기기의 잠금과 저장 공간을 확인하고 다시 시도해 주세요.');
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
          consent = controls.usageEnabled;
        });
        widget.onBusyChanged?.call(false);
      }
    }
  }

  void _showStatus(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _export(PilotFile type) async {
    final usage = type == PilotFile.usage;
    final limit = type == PilotFile.json
        ? '\n\n10 MiB가 넘으면 보관용으로만 저장할 수 있어요.'
        : '';
    if (!await _confirm(
          usage ? '파일럿 사용 요약을 저장할까요?' : '전체 기록을 파일로 저장할까요?',
          usage
              ? '참여 후 며칠째인지, 기상 기록의 저장 시도·완료와 소요시간, 체감 입력 시간, 회고 이용 내역이 포함돼요. 선택한 사람에게만 공유해 주세요.'
              : '일지와 초안, 체감, 워치 원본 ID와 시간, 연결, 회고 메모, 계획이 포함돼요. 파일은 암호화되지 않으니 본인만 접근할 수 있는 위치를 고르세요.$limit',
          '저장 위치 선택',
        ) ||
        !mounted) {
      return;
    }
    await _run(() async {
      var archive = false;
      final saved = await controls.saveFile(
        type,
        confirmArchive: () async {
          if (!mounted) return false;
          archive = await _confirm(
            '보관용으로만 저장할까요?',
            '파일이 10 MiB를 넘어 이 앱에서 복원할 수 없어요. 기기를 바꿀 때는 원래 기기의 기록을 지우지 마세요.',
            '보관용으로 저장',
          );
          return mounted && archive;
        },
      );
      if (!saved) return '파일 저장을 취소했어요.';
      return archive ? '보관용 파일을 저장했어요. 앱에서 복원할 수 없어요.' : '선택한 위치에 파일을 저장했어요.';
    });
  }

  Future<void> _restore() async {
    if (!await _confirm(
          '기록을 복원할까요?',
          '기록이 없는 기기에서만 복원할 수 있어요. 직접 내보낸 LATO JSON 파일을 선택하면 이 기기에 기록을 불러와요. 기기 연결과 사용지표 동의는 복원하지 않아요.',
          '파일 선택',
        ) ||
        !mounted) {
      return;
    }
    await _run(() async {
      try {
        final jsonText = await JournalBackup.pick();
        if (jsonText == null || !mounted) return null;
        await controls.restoreRecords(jsonText);
      } on FormatException {
        return '복원할 수 없는 파일이에요. LATO에서 내보낸 기록용 JSON 파일을 확인해 주세요.';
      } on JournalOccupied {
        return '기존 기록을 보호하기 위해 복원을 중단했어요. 기록이 없는 기기에서만 복원할 수 있어요.';
      }
      if (mounted) widget.onRecordsRestored?.call();
      return '이 기기에 기록을 복원했어요.';
    });
  }

  Future<void> _showPrivacy() => showDialog<void>(
    context: context,
    builder: (_) => PrivacyDialog(
      info: storeInfo,
      personal: widget.personalSettings != null,
    ),
  );

  Future<void> _erase() async {
    if (!await _confirm(
          'LATO의 전체 기록을 삭제할까요?',
          '기기에 저장한 일지와 초안, 추가 정보, 체감, 워치 사본, 회고 메모, 수면 목표와 루틴, 출처 선택, 사용지표와 전송 대기 목록을 지워요. 삭제한 기록은 복구할 수 없어요. 건강 앱의 원본과 외부에 저장한 파일은 그대로 남아요.',
          'LATO 기록 영구 삭제',
          destructive: true,
        ) ||
        !mounted) {
      return;
    }
    await _run(() async {
      if (latoIsIOS) {
        await const MethodChannel('lato/local_storage')
            .invokeMethod<void>('clearExportStaging');
      }
      await controls.eraseAll();
      if (mounted) widget.onRecordsErased?.call();
      if (MorningReminderRow.supported) {
        try {
          await MorningReminderRow.disable();
          if (mounted) setState(() => _reminderRevision++);
        } on MissingPluginException {
          // A host without the Android reminder channel has no alarms to cancel.
        } on PlatformException {
          return '기록은 지웠어요. 설정에서 아침 알림 상태를 확인해 주세요.';
        }
        return 'LATO의 기록을 지우고 아침 알림을 껐어요.';
      }
      return 'LATO의 기록을 지웠어요. 워치 연결도 해제했어요.';
    });
  }

  VoidCallback? _whenReady(VoidCallback action) => busy ? null : action;

  String _appearanceLabel(LatoAppearance appearance) => switch (appearance) {
    LatoAppearance.system => '기기 설정 따르기',
    LatoAppearance.light => '라이트 모드',
    LatoAppearance.dark => '다크 모드',
  };

  Future<void> _chooseAppearance(
    Future<void> Function(LatoAppearance) change,
  ) async {
    final theme = Theme.of(context);
    final selected = await showModalBottomSheet<LatoAppearance>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      constraints: const BoxConstraints(maxWidth: 620),
      builder: (sheet) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          key: const ValueKey('lato-appearance-sheet'),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            0,
            AppSpacing.page,
            AppSpacing.xxl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text('화면 모드', style: theme.textTheme.titleLarge),
              ),
              const SizedBox(height: AppSpacing.lg),
              LatoGroup(
                children: [
                  for (final mode in LatoAppearance.values)
                    ListTile(
                      minTileHeight: 60,
                      selected: widget.appearance == mode,
                      leading: LatoSymbol(
                        switch (mode) {
                          LatoAppearance.system => LatoGlyph.appearance,
                          LatoAppearance.light => LatoGlyph.wake,
                          LatoAppearance.dark => LatoGlyph.moon,
                        },
                        selected: widget.appearance == mode,
                        color: theme.colorScheme.primary,
                      ),
                      title: Text(_appearanceLabel(mode)),
                      trailing: widget.appearance == mode
                          ? const Icon(Icons.check_rounded)
                          : null,
                      onTap: () => Navigator.pop(sheet, mode),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted || selected == null || selected == widget.appearance) return;
    await _run(() async {
      await change(selected);
      return null;
    });
  }

  void _openWatch() => Navigator.of(context).push<void>(
    MaterialPageRoute(
      builder: (_) => AppleWatchScreen(store: widget.journal.appleWatch),
    ),
  );

  Widget _footer(String text) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AppSpacing.lg,
        end: AppSpacing.lg,
        top: AppSpacing.sm,
      ),
      child: Text(
        text,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          height: 1.45,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final personalSettings = widget.personalSettings;
    final accountSettings = widget.accountSettings;
    final body = LatoList(
      key: const ValueKey('lato-settings'),
      children: [
        if (busy) const LinearProgressIndicator(semanticsLabel: '처리 중'),
        LatoListSection(
          title: '앱과 기기',
          children: [
            if (widget.onAppearanceChanged case final change?)
              LatoListRow(
                title: '화면 모드',
                value: _appearanceLabel(widget.appearance),
                icon: LatoGlyph.appearance,
                onTap: _whenReady(() => _chooseAppearance(change)),
              ),
            const LatoListRow(title: '이 기기에서 사용 중', icon: LatoGlyph.phone),
            if (MorningReminderRow.supported)
              MorningReminderRow(
                key: ValueKey(_reminderRevision),
                busy: busy,
                run: _run,
              ),
            if (latoSupportsSleepImport)
              LatoListRow(
                title: latoIsIOS ? 'Apple Watch 수면' : 'Health Connect 수면',
                icon: LatoGlyph.watch,
                onTap: _whenReady(_openWatch),
              ),
          ],
        ),
        _footer(
          latoIsIOS
              ? '일지와 체감은 이 기기에 저장해요. Apple Watch를 연결하면 Apple 건강에서 수면 기록을 읽어요.'
              : 'Android 14 이상에서는 Health Connect에서 수면을 가져올 수 있어요. 연결 없이도 직접 기록할 수 있어요.',
        ),
        const SizedBox(height: AppSpacing.xxl),
        LatoListSection(
          title: '기록 관리',
          children: [
            LatoListRow(
              title: 'CSV 내보내기',
              value: '스프레드시트용 표',
              icon: LatoGlyph.download,
              onTap: _whenReady(() => _export(PilotFile.csv)),
            ),
            LatoListRow(
              title: 'JSON 내보내기',
              value: '복원용 백업',
              icon: LatoGlyph.file,
              onTap: _whenReady(() => _export(PilotFile.json)),
            ),
            LatoListRow(
              title: 'JSON 복원',
              value: '기록이 없을 때만',
              icon: LatoGlyph.restore,
              onTap: _whenReady(_restore),
            ),
          ],
        ),
        _footer('기기를 바꾸기 전에 JSON으로 백업하세요. 10 MiB 이하의 파일로 복원할 수 있어요.'),
        const SizedBox(height: AppSpacing.xxl),
        FutureBuilder<bool>(
          future: consent,
          builder: (context, state) {
            final enabled = state.data == true;
            return LatoListSection(
              title: '개인정보',
              children: [
                LatoListRow(
                  title: '개인정보 처리 안내',
                  subtitle: '기록 보관·삭제와 앱 이용 목적',
                  onTap: _whenReady(_showPrivacy),
                ),
                if (state.hasError)
                  LatoListRow(
                    title: '동의 상태 다시 불러오기',
                    onTap: _whenReady(
                      () => setState(() {
                        consent = controls.usageEnabled;
                      }),
                    ),
                  )
                else
                  SwitchListTile.adaptive(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    title: const Text('이 기기에 사용지표 기록'),
                    value: enabled,
                    onChanged: busy || !state.hasData
                        ? null
                        : (value) => _run(() async {
                            await controls.setUsage(value);
                            return value
                                ? '사용지표 기록을 시작했어요.'
                                : '사용지표를 지우고 기록을 중지했어요.';
                          }),
                  ),
                if (enabled)
                  LatoListRow(
                    title: '사용 요약 내보내기',
                    onTap: _whenReady(() => _export(PilotFile.usage)),
                  ),
              ],
            );
          },
        ),
        _footer(
          '선택 사항이에요. 기상 기록의 저장 시도·완료와 소요시간, 체감 입력 시간, 돌아보기와 근거 날짜 열람 횟수, 결정 저장 횟수를 기록해요. 끄면 누적 지표를 지워요.',
        ),
        if (accountSettings != null) ...[
          const SizedBox(height: AppSpacing.xxl),
          LatoListSection(
            title: 'SOMA 계정 (개발 환경)',
            children: [
              LatoListRow(
                key: const ValueKey('settings-soma-account'),
                title: 'SOMA 계정',
                subtitle: '선택 사항 · 로그인 없이도 계속 쓸 수 있어요',
                onTap: _whenReady(
                  () => Navigator.of(context)
                      .push<void>(MaterialPageRoute(builder: accountSettings)),
                ),
              ),
            ],
          ),
        ],
        if (personalSettings != null) ...[
          const SizedBox(height: AppSpacing.xxl),
          LatoListSection(
            title: '개인용 연동',
            children: [
              LatoListRow(
                title: 'GitHub 연결 및 푸시',
                subtitle: '보낼 기록과 전송 상태 확인',
                icon: LatoGlyph.upload,
                onTap: _whenReady(
                  () => Navigator.of(context)
                      .push<void>(MaterialPageRoute(builder: personalSettings)),
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: AppSpacing.xxl),
        JournalButton(
          destructive: true,
          onPressed: _whenReady(_erase),
          label: 'LATO 전체 기록 삭제',
        ),
      ],
    );
    return PopScope(
      canPop: !busy,
      child: widget.embedded ? body : LatoScaffold(title: '설정', body: body),
    );
  }
}
