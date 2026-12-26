import 'package:flutter/material.dart';

import '../design/app_glass.dart';
import '../design/app_spacing.dart';
import '../design/app_radii.dart';
import '../design/journal_button.dart';

/// Keeps forms and actions at the same readable measure on wide windows.
class SleepEntryWidth extends StatelessWidget {
  const SleepEntryWidth({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    heightFactor: 1,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 680),
      child: child,
    ),
  );
}

class SleepEntryNotice extends StatelessWidget {
  const SleepEntryNotice({required this.message, this.onRetry, super.key});
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.errorContainer,
            border: Border.all(color: scheme.error),
            borderRadius: BorderRadius.circular(AppRadii.control),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ExcludeSemantics(
                      child: Icon(Icons.error_outline, color: scheme.error),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        message,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: scheme.onErrorContainer),
                      ),
                    ),
                  ],
                ),
                if (onRetry != null)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: JournalButton(
                      onPressed: onRetry,
                      icon: const Icon(Icons.refresh),
                      label: '다시 시도',
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SleepEntryFooter extends StatelessWidget {
  const SleepEntryFooter({
    required this.saveButton,
    this.nextAction,
    this.status,
    this.onReset,
    this.onReviewError,
    this.floating = false,
    super.key,
  });
  final Widget saveButton;
  final Widget? nextAction;
  final String? status;
  final VoidCallback? onReset;
  final VoidCallback? onReviewError;
  final bool floating;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final compact = MediaQuery.sizeOf(context).height - keyboard < 520;
    final next = compact || onReviewError != null ? null : nextAction;
    final stack =
        MediaQuery.sizeOf(context).width < 380 ||
        MediaQuery.textScalerOf(context).scale(16) > 19;
    final actions = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!compact && status != null)
          Semantics(
            liveRegion: true,
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Text(
                status!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: status == '임시저장 실패'
                      ? scheme.error
                      : scheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        if (next != null && stack) ...[
          next,
          const SizedBox(height: AppSpacing.xs),
        ],
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (next != null && !stack) ...[
              Expanded(child: next),
              const SizedBox(width: AppSpacing.sm),
              saveButton,
            ] else
              Expanded(child: saveButton),
            if (!compact && onReset != null) ...[
              const SizedBox(width: AppSpacing.sm),
              JournalButton.icon(
                label: '입력 내용 초기화',
                onPressed: onReset,
                icon: const Icon(Icons.restart_alt),
              ),
            ],
            if (onReviewError != null) ...[
              const SizedBox(width: AppSpacing.sm),
              JournalButton.icon(
                label: '저장 오류와 입력 위치 확인',
                onPressed: onReviewError,
                destructive: true,
                style: IconButton.styleFrom(foregroundColor: scheme.error),
                icon: const Icon(Icons.error_outline),
              ),
            ],
          ],
        ),
      ],
    );
    final base = Theme.of(context).scaffoldBackgroundColor;
    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: !floating
              ? null
              : LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    base.withValues(alpha: 0),
                    base,
                    base.withValues(alpha: .95),
                  ],
                  stops: const [0, .22, 1],
                ),
        ),
        child: SafeArea(
          top: false,
          child: SleepEntryWidth(
            child: Padding(
              padding: floating
                  ? const EdgeInsets.fromLTRB(
                      AppSpacing.page,
                      AppSpacing.xl,
                      AppSpacing.page,
                      AppSpacing.md,
                    )
                  : const EdgeInsets.fromLTRB(12, 4, 12, 8),
              child: floating
                  ? actions
                  : AppGlassSurface(
                      radius: 24,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.sm,
                        ),
                        child: actions,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class SleepEntryTimeRow extends StatelessWidget {
  const SleepEntryTimeRow({
    required this.label,
    required this.value,
    required this.onEdit,
    required this.editKey,
    required this.hasValue,
    super.key,
  });
  final String label;
  final String value;
  final VoidCallback onEdit;
  final Key editKey;
  final bool hasValue;

  @override
  Widget build(BuildContext context) {
    final edit = JournalButton.icon(
      key: editKey,
      label: label + (hasValue ? ' 수정' : ' 선택'),
      onPressed: onEdit,
      icon: const Icon(Icons.edit_outlined, size: 20),
    );
    final labelText = Text(
      label,
      style: Theme.of(context).textTheme.bodyMedium,
    );
    final valueText = Text(value, style: Theme.of(context).textTheme.bodyLarge);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stacked =
              constraints.maxWidth < 360 ||
              MediaQuery.textScalerOf(context).scale(14) > 20;
          if (stacked) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                labelText,
                Row(
                  children: [
                    Expanded(child: valueText),
                    edit,
                  ],
                ),
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: labelText),
              const SizedBox(width: AppSpacing.sm),
              Flexible(child: valueText),
              edit,
            ],
          );
        },
      ),
    );
  }
}
