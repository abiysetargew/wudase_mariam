import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:wudase_mariam/data/prayer_data.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tzdata.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(settings);
  }

  static Future<void> requestPermissions() async {
    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestExactAlarmsPermission();

    await _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  static Future<String> _getPrayerTitleForDay(int weekday) async {
    final prefs = await SharedPreferences.getInstance();
    final langIndex = prefs.getInt('prayer_language') ?? 1; // 1 = amharic
    final langCode = switch (langIndex) {
      0 => 'en',
      2 => 'gez',
      _ => 'am',
    };

    // wudaseMariamPrayers: index 0 = Monday (weekday 1), index 1 = Tuesday, etc.
    final index = (weekday - 1).clamp(0, wudaseMariamPrayers.length - 1);
    if (index < wudaseMariamPrayers.length) {
      final prayer = wudaseMariamPrayers[index];
      return prayer.getContent(langCode)?.title ?? prayer.defaultTitle;
    }
    return 'Daily Prayer';
  }

  static const _notificationDetails = NotificationDetails(
    android: AndroidNotificationDetails(
      'daily_prayer_channel',
      'Daily Prayer Reminder',
      channelDescription: 'Daily reminder at 6 AM for Wudase Mariam prayer',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    ),
    iOS: DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );

  static Future<void> scheduleDailyReminder() async {
    await cancelReminder();

    final now = DateTime.now();

    for (int i = 1; i <= 7; i++) {
      var scheduledDate = DateTime(now.year, now.month, now.day, 6, 0);
      while (scheduledDate.weekday != i || scheduledDate.isBefore(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      final tzTime = tz.TZDateTime.from(scheduledDate, tz.local);
      final body = await _getPrayerTitleForDay(i);
      final prayerId = i <= wudaseMariamPrayers.length
          ? wudaseMariamPrayers[i - 1].id
          : 'daily';

      await _notifications.zonedSchedule(
        i,
        'ውዳሴ ማርያም — የማርያም ምስጋና',
        body,
        tzTime,
        _notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        payload: prayerId,
      );
    }
  }

  static Future<void> cancelReminder() async {
    for (int i = 1; i <= 7; i++) {
      await _notifications.cancel(i);
    }
  }

  static Future<void> toggleReminder(bool enable) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('daily_reminder', enable);

    if (enable) {
      await scheduleDailyReminder();
    } else {
      await cancelReminder();
    }
  }

  static Future<bool> isReminderEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('daily_reminder') ?? false;
  }

  static Future<void> showTestNotification() async {
    await requestPermissions();

    final weekday = DateTime.now().weekday;
    final body = await _getPrayerTitleForDay(weekday);
    final prayerId = weekday <= wudaseMariamPrayers.length
        ? wudaseMariamPrayers[weekday - 1].id
        : 'daily';

    await _notifications.show(
      99,
      'ውዳሴ ማርያም — የማርያም ምስጋና',
      body,
      _notificationDetails,
      payload: prayerId,
    );
  }
}
