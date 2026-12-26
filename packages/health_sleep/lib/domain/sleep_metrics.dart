import 'sleep_session.dart';
import 'sleep_awakening.dart';

DateTime? calculateEstimatedSleepAt(SleepSession session) {
  final attempt = session.attemptSleepAt;
  final minutes = session.sleepLatencyMinutes;
  if (attempt == null || minutes == null || minutes < 0) return null;
  return attempt.add(Duration(minutes: minutes));
}

Duration? calculateSleepLatency(SleepSession session) {
  final minutes = session.sleepLatencyMinutes;
  return minutes == null || minutes < 0 ? null : Duration(minutes: minutes);
}

Duration? calculateTimeInBed(SleepSession session) =>
    _nonNegativeDifference(session.outOfBedAt, session.bedEnteredAt);

Duration? calculateEstimatedSleepWindow(SleepSession session) =>
    _nonNegativeDifference(
      session.finalWakeAt,
      calculateEstimatedSleepAt(session),
    );

/// Rows supply the total. Aggregate-only legacy records retain their value.
Duration? calculateAwakeTime(SleepSession session) {
  if (session.awakenings.isEmpty) {
    final minutes = session.awakeMinutesTotal;
    return minutes == null || minutes < 0 ? null : Duration(minutes: minutes);
  }
  if (validateSleepAwakenings(
        session.awakenings,
        estimatedSleepAt: calculateEstimatedSleepAt(session),
        finalWakeAt: session.finalWakeAt,
      ) !=
      null) {
    return null;
  }
  return calculateRecordedAwakeTime(session.awakenings);
}

Duration? calculateEstimatedTotalSleepTime(SleepSession session) {
  final sleepWindow = calculateEstimatedSleepWindow(session);
  if (sleepWindow == null) return null;
  if (validateSleepAwakenings(
        session.awakenings,
        estimatedSleepAt: calculateEstimatedSleepAt(session),
        finalWakeAt: session.finalWakeAt,
      ) !=
      null) {
    return null;
  }

  if (session.awakenings.isEmpty &&
      session.awakeMinutesTotal != null &&
      session.awakeMinutesTotal! < 0) {
    return null;
  }
  final awakeTime = calculateAwakeTime(session);
  if (awakeTime == null) return sleepWindow;
  if (awakeTime > sleepWindow) return null;
  return sleepWindow - awakeTime;
}

double? calculateSleepEfficiency(SleepSession session) {
  final timeInBed = calculateTimeInBed(session);
  final totalSleep = calculateEstimatedTotalSleepTime(session);
  if (timeInBed == null ||
      totalSleep == null ||
      timeInBed.inMicroseconds <= 0) {
    return null;
  }
  if (totalSleep > timeInBed) return null;

  return totalSleep.inMicroseconds / timeInBed.inMicroseconds * 100;
}

Duration? calculateTerminalWakefulness(SleepSession session) =>
    _nonNegativeDifference(session.outOfBedAt, session.finalWakeAt);

Duration? calculatePostFirstWakeWindow(SleepSession session) {
  final first = session.firstMorningWakeAt;
  final finalWake = session.finalWakeAt;
  if (first == null || finalWake == null || !first.isBefore(finalWake)) {
    return null;
  }
  return finalWake.difference(first);
}

Duration? calculateWakeDeviation(SleepSession session) {
  final planned = session.plannedWakeAt;
  final actual = session.finalWakeAt;
  if (planned == null || actual == null) return null;
  return actual.difference(planned);
}

DateTime? calculateSleepMidpoint(SleepSession session) {
  final start = calculateEstimatedSleepAt(session);
  final sleep = calculateEstimatedTotalSleepTime(session);
  if (start == null || sleep == null) return null;
  return start.add(Duration(microseconds: sleep.inMicroseconds ~/ 2));
}

Duration? _nonNegativeDifference(DateTime? end, DateTime? start) {
  if (end == null || start == null || end.isBefore(start)) return null;
  return end.difference(start);
}
