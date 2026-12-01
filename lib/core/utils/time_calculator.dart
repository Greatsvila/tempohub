import 'package:tempohub/features/sessions/models/session_model.dart';

class TimeSummary {
  final Duration totalTime;
  final Duration totalPauseTime;
  final Duration productiveTime;

  const TimeSummary({
    required this.totalTime,
    required this.totalPauseTime,
    required this.productiveTime,
  });
}

class TimeCalculator {
  static TimeSummary calculate(SessionModel session, {DateTime? now}) {
    final referenceTime = now ?? DateTime.now();

    final endTime = session.endTime ?? referenceTime;

    final total = endTime.difference(session.startTime);

    Duration totalPause = Duration.zero;
    Duration nonWorkPause = Duration.zero;

    for (final currentPause in session.pauses) {
      final pauseEnd = currentPause.endTime ?? referenceTime;

      final duration = pauseEnd.difference(currentPause.startTime);

      totalPause += duration;

      if (!currentPause.countAsWorkTime) {
        nonWorkPause += duration;
      }
    }

    final totalSeconds = total.inSeconds;
    final pauseSeconds = totalPause.inSeconds;
    final nonWorkPauseSeconds = nonWorkPause.inSeconds;

    final productiveSeconds = totalSeconds - nonWorkPauseSeconds;

    return TimeSummary(
      totalTime: Duration(seconds: totalSeconds),
      totalPauseTime: Duration(seconds: pauseSeconds),
      productiveTime: Duration(
        seconds: productiveSeconds < 0 ? 0 : productiveSeconds,
      ),
    );
  }

  static Duration totalTime(SessionModel session, {DateTime? now}) {
    return calculate(session, now: now).totalTime;
  }

  static Duration totalPauseTime(SessionModel session, {DateTime? now}) {
    return calculate(session, now: now).totalPauseTime;
  }

  static Duration productiveTime(SessionModel session, {DateTime? now}) {
    return calculate(session, now: now).productiveTime;
  }
}
