import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:tempohub/core/database/app_database.dart';
import 'package:tempohub/core/database/repositories/drift_pause_repository.dart';

@pragma('vm:entry-point')
class PauseAutoCloseService {
  static const int alarmIdBase = 30000;

  static int alarmId(String pauseId) {
    return pauseId.hashCode.abs() + alarmIdBase;
  }

  static Future<void> schedule({
    required String pauseId,
    required DateTime closeAt,
  }) async {
    await AndroidAlarmManager.oneShotAt(
      closeAt,
      alarmId(pauseId),
      _autoClosePause,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
      params: <String, dynamic>{
        'pauseId': pauseId,
        'closeAt': closeAt.millisecondsSinceEpoch,
      },
    );
  }

  static Future<void> cancel(String pauseId) async {
    await AndroidAlarmManager.cancel(alarmId(pauseId));
  }

  @pragma('vm:entry-point')
  static Future<void> _autoClosePause(
    int id,
    Map<String, dynamic> params,
  ) async {
    final pauseId = params['pauseId'] as String?;
    final closeAtMillis = params['closeAt'] as int?;

    if (pauseId == null || closeAtMillis == null) {
      return;
    }

    // Horário oficial em que a pausa deveria terminar.
    final closeAt = DateTime.fromMillisecondsSinceEpoch(closeAtMillis);

    final database = AppDatabase();
    final pauseRepository = DriftPauseRepository(database);

    try {
      final pause = await pauseRepository.findById(pauseId);

      if (pause == null) {
        return;
      }

      // Se o usuário já encerrou manualmente, não fazemos nada.
      if (pause.endTime != null) {
        return;
      }

      // Usa o horário programado, e não DateTime.now().
      final updatedPause = pause.copyWith(endTime: closeAt);

      await pauseRepository.update(updatedPause);
    } catch (e) {
      //erro no fechamento automatico da pausa
    } finally {
      await database.close();
    }
  }
}
