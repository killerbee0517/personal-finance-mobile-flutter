import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../db/app_database.dart';

class NotificationService {
  NotificationService(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;
  var _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;
    tz.initializeTimeZones();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidInit);
    await _plugin.initialize(settings);

    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await android?.requestNotificationsPermission();
    _isInitialized = true;
  }

  Future<void> scheduleFromAlerts(List<AppAlert> alerts) async {
    await init();
    await _plugin.cancelAll();

    final now = DateTime.now();
    for (final alert in alerts) {
      final due = DateTime.tryParse(alert.dueDate);
      if (due == null) continue;
      final scheduledAt = DateTime(due.year, due.month, due.day, 9);
      if (scheduledAt.isBefore(now)) continue;

      await _plugin.zonedSchedule(
        alert.id,
        alert.title,
        alert.message,
        tz.TZDateTime.from(scheduledAt, tz.local),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'pfm_alerts',
            'PFM Alerts',
            channelDescription: 'Due reminders for finance events',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }
}
