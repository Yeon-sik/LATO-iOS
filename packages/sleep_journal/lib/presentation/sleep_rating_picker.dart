import 'package:flutter/material.dart';

import '../design/app_components.dart';
import '../design/app_spacing.dart';
import '../design/journal_button.dart';

class SleepRatingPicker extends StatelessWidget {
  const SleepRatingPicker({
    required this.label,
    required this.value,
    required this.onChanged,
    this.meanings,
    this.maxRating = 5,
    super.key,
  }) : assert(maxRating > 0);

  final String label;
  final int? value;
  final ValueChanged<int?> onChanged;
  final Map<int, String>? meanings;
  final int maxRating;

  Widget _choice(BuildContext context, int rating, {required bool expanded}) {
    final meaning = meanings?[rating];
    final text = expanded && meaning != null ? '$rating · $meaning' : '$rating';
    final accessibilityLabel = meaning == null
        ? '$label, $rating'
        : '$label, $rating: $meaning';
    final selected = value == rating;
    if (JournalButtonTheme.maybeOf(context) != null) {
      return JournalButton(
        label: text,
        accessibilityLabel: accessibilityLabel,
        selected: selected,
        onPressed: () => onChanged(selected ? null : rating),
      );
    }
    return Semantics(
      label: accessibilityLabel,
      selected: selected,
      button: true,
      onTap: () => onChanged(value == rating ? null : rating),
      child: ExcludeSemantics(
        child: expanded
            ? ChoiceChip(
                label: Row(
                  children: [
                    Expanded(
                      child: Builder(
                        // ChoiceChip supplies maxLines: 1. Reset that limit
                        // while retaining its resolved selected label style.
                        builder: (context) => DefaultTextStyle(
                          style: DefaultTextStyle.of(context).style,
                          child: Text(text),
                        ),
                      ),
                    ),
                  ],
                ),
                selected: value == rating,
                showCheckmark: false,
                onSelected: (selected) => onChanged(selected ? rating : null),
              )
            : AppChoiceChip(
                label: text,
                selected: value == rating,
                onSelected: (selected) => onChanged(selected ? rating : null),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final expanded =
          meanings != null &&
          (constraints.maxWidth / maxRating < 52 ||
              MediaQuery.textScalerOf(context).scale(12) > 18);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(label, style: Theme.of(context).textTheme.titleSmall),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (expanded)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var rating = 1; rating <= maxRating; rating++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: _choice(context, rating, expanded: true),
                  ),
              ],
            )
          else if (meanings != null)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var rating = 1; rating <= maxRating; rating++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _choice(context, rating, expanded: false),
                          ExcludeSemantics(
                            child: Text(
                              meanings![rating]!,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            )
          else
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (var rating = 1; rating <= maxRating; rating++)
                  _choice(context, rating, expanded: false),
              ],
            ),
          Text(
            value == null
                ? '선택하지 않음'
                : meanings?[value] ?? '1 낮음 · $maxRating 높음',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      );
    },
  );
}
