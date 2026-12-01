import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static const String channelId = 'tempohub_pause';
  static const String channelName = 'Pausas';
  static const String channelDescription =
      'Notificações relacionadas às pausas do TempoHub';
  static const String _permissionsRequestedKey =
      'notification_permissions_requested';

  static Future<void> initialize() async {
    // Inicializa a base de fusos horários.
    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const initializationSettings = InitializationSettings(
      android: androidSettings,
    );

    await _notifications.initialize(settings: initializationSettings);

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        channelId,
        channelName,
        description: channelDescription,
        importance: Importance.high,
        playSound: true,
      ),
    );
  }

  static Future<void> requestPermissions() async {
    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidPlugin?.requestNotificationsPermission();
  }

  static Future<void> showTestNotification() async {
    const androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
    );

    const details = NotificationDetails(android: androidDetails);

    await _notifications.show(
      id: 1000,
      title: 'TempoHub',
      body: 'Notificações funcionando corretamente!',
      notificationDetails: details,
    );
  }

  static Future<void> schedulePauseWarning({
    required int notificationId,
    required String pauseName,
    required Duration delay,
  }) async {
    final scheduledDate = tz.TZDateTime.now(tz.local).add(delay);

    const androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
    );

    const details = NotificationDetails(android: androidDetails);

    await _notifications.zonedSchedule(
      id: notificationId,
      title: 'Pausa próxima do fim',
      body: 'A pausa "$pauseName" está próxima do limite.',
      scheduledDate: scheduledDate,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> schedulePauseLimitWarning({
    required int notificationId,
    required String pauseName,
    required Duration delay,
  }) async {
    final scheduledDate = tz.TZDateTime.now(tz.local).add(delay);

    const androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
    );

    const details = NotificationDetails(android: androidDetails);

    await _notifications.zonedSchedule(
      id: notificationId,
      title: 'Limite da pausa atingido',
      body: 'A pausa "$pauseName" atingiu o limite definido.',
      scheduledDate: scheduledDate,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> schedulePauseExceededWarning({
    required int notificationId,
    required String pauseName,
    required Duration delay,
  }) async {
    final scheduledDate = tz.TZDateTime.now(tz.local).add(delay);

    const androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
    );

    const details = NotificationDetails(android: androidDetails);

    await _notifications.zonedSchedule(
      id: notificationId,
      title: 'Pausa excedida',
      body: 'A pausa "$pauseName" ultrapassou o limite definido.',
      scheduledDate: scheduledDate,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> cancelNotification(int notificationId) async {
    await _notifications.cancel(id: notificationId);
  }

  static Future<bool> requestExactAlarmsPermission() async {
    final androidImplementation = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    if (androidImplementation == null) {
      return false;
    }

    final result = await androidImplementation.requestExactAlarmsPermission();

    return result ?? false;
  }

  static Future<void> requestAllPermissions() async {
    // Permissão para exibir notificações
    await requestPermissions();

    // Permissão para agendar alarmes exatos
    final canSchedule = await canScheduleExactAlarms();

    if (!canSchedule) {
      await requestExactAlarmsPermission();
    }
  }

  static Future<void> requestAllPermissionsOnce() async {
    final prefs = await SharedPreferences.getInstance();

    final alreadyRequested = prefs.getBool(_permissionsRequestedKey) ?? false;

    if (alreadyRequested) {
      return;
    }

    await requestPermissions();

    final canSchedule = await canScheduleExactAlarms();

    if (!canSchedule) {
      await requestExactAlarmsPermission();
    }

    await prefs.setBool(_permissionsRequestedKey, true);
  }

  static Future<bool> canScheduleExactAlarms() async {
    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    if (androidPlugin == null) {
      return false;
    }

    return await androidPlugin.canScheduleExactNotifications() ?? false;
  }
}
