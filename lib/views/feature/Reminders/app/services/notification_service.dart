import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();
  static const _prefsKey = 'scheduled_notifications';

  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initializationSettings = InitializationSettings(android: androidSettings);
    await _notifications.initialize(initializationSettings);
  }

  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    final tzDateTime = tz.TZDateTime.from(scheduledDate, tz.local);

    print("✅ Notification Scheduled for: $scheduledDate");

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      tzDateTime,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'alarm_channel',
          'Alarms',
          channelDescription: 'Channel for Alarm reminders',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );

    await _saveNotification(id, title, body, scheduledDate);
  }

  static Future<void> _saveNotification(int id, String title, String body, DateTime dateTime) async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_prefsKey) ?? [];

    data.add(jsonEncode({
      'id': id,
      'title': title,
      'body': body,
      'timestamp': dateTime.millisecondsSinceEpoch,
    }));

    await prefs.setStringList(_prefsKey, data);
  }

  static Future<void> rescheduleSavedNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_prefsKey) ?? [];

    for (var item in data) {
      final json = jsonDecode(item);
      final id = json['id'];
      final title = json['title'];
      final body = json['body'];
      final timestamp = json['timestamp'];

      final dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp);

      if (dateTime.isAfter(DateTime.now())) {
        await scheduleNotification(
          id: id,
          title: title,
          body: body,
          scheduledDate: dateTime,
        );
      }
    }
  }
}
