/// The caller supplies the usual bedtime-to-morning order. Keep unanswered
/// slots in place, and order recorded observations by instant, not clock text.
/// Equal instants retain the caller's order, including across a DST change.
List<T> sleepTimelineOrder<T>(List<T> steps, DateTime? Function(T) timeOf) {
  final recorded =
      [
        for (final (index, step) in steps.indexed)
          if (timeOf(step) case final time?)
            (index: index, step: step, time: time),
      ]..sort((a, b) {
        final order = a.time.compareTo(b.time);
        return order != 0 ? order : a.index.compareTo(b.index);
      });
  var next = 0;
  return [
    for (final step in steps)
      if (timeOf(step) == null) step else recorded[next++].step,
  ];
}
