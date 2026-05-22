import 'dart:math';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz_data;
import '../models/reminder.dart';
import '../../core/constants/app_constants.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  static const List<String> _reminderMessages = [
    'Time to drink water! 💧',
    'Stay hydrated! Your body needs water 🌊',
    'Water break! Take a sip 🥤',
    'Don\'t forget to drink water! 💪',
    'Hydration reminder — grab a glass! 🏃',
    'Your body is thirsty! Drink up 🌿',
    'A glass of water keeps you going! ✨',
    'Sip some water now! 😊',
    'Water time! Stay healthy 🌟',
    'Keep up with your hydration goal! 🎯',
  ];

  Future<void> init() async {
    if (_initialized) return;

    // Initialize timezone
    tz_data.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation(_getLocalTimezone()));

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    // Request permissions on Android 13+
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      await androidPlugin.requestNotificationsPermission();
      await androidPlugin.requestExactAlarmsPermission();
    }

    _initialized = true;
  }

  void _onNotificationTap(NotificationResponse response) {
    // Can handle navigation on tap if needed in future
  }

  String _getLocalTimezone() {
    try {
      final now = DateTime.now();
      final offset = now.timeZoneOffset;
      // Try to find a matching timezone
      for (final location in tz.timeZoneDatabase.locations.values) {
        final tzNow = tz.TZDateTime.now(location);
        if (tzNow.timeZoneOffset == offset) {
          return location.name;
        }
      }
    } catch (_) {}
    return 'UTC';
  }

  /// Schedules reminders based on the Reminder settings.
  /// Cancels all existing notifications first, then reschedules.
  Future<void> scheduleReminders(Reminder reminder) async {
    if (!_initialized) await init();

    // Cancel all existing
    await _plugin.cancelAll();

    if (!reminder.isEnabled) return;

    if (reminder.isIntervalMode) {
      await _scheduleIntervalReminders(reminder);
    } else {
      await _scheduleFixedTimeReminders(reminder);
    }
  }

  Future<void> _scheduleIntervalReminders(Reminder reminder) async {
    final now = tz.TZDateTime.now(tz.local);
    final intervalMinutes = reminder.intervalMinutes;

    // Schedule notifications for the next 24 hours
    // (we'll reschedule daily or on settings change)
    int notifId = 100;
    var nextTime = now.add(Duration(minutes: intervalMinutes));

    // Schedule up to 50 notifications ahead (covers ~24h for most intervals)
    for (int i = 0; i < 50; i++) {
      if (nextTime.difference(now).inHours > 24) break;

      if (!_isDuringDnd(nextTime, reminder)) {
        await _scheduleNotification(
          id: notifId++,
          scheduledTime: nextTime,
          title: 'Water Reminder 💧',
          body: _getRandomMessage(),
        );
      }

      nextTime = nextTime.add(Duration(minutes: intervalMinutes));
    }
  }

  Future<void> _scheduleFixedTimeReminders(Reminder reminder) async {
    final now = tz.TZDateTime.now(tz.local);
    int notifId = 200;

    for (final timeStr in reminder.fixedTimes) {
      final parts = timeStr.split(':');
      if (parts.length != 2) continue;

      final hour = int.tryParse(parts[0]) ?? 0;
      final minute = int.tryParse(parts[1]) ?? 0;

      var scheduledDate = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );

      // If time has already passed today, schedule for tomorrow
      if (scheduledDate.isBefore(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      if (!_isDuringDnd(scheduledDate, reminder)) {
        await _scheduleNotification(
          id: notifId++,
          scheduledTime: scheduledDate,
          title: 'Water Reminder 💧',
          body: _getRandomMessage(),
          matchDateTimeComponents: DateTimeComponents.time, // Daily repeat
        );
      }
    }
  }

  bool _isDuringDnd(tz.TZDateTime time, Reminder reminder) {
    if (!reminder.dndEnabled) return false;

    final dndStartParts = reminder.dndStartTime.split(':');
    final dndEndParts = reminder.dndEndTime.split(':');
    if (dndStartParts.length != 2 || dndEndParts.length != 2) return false;

    final startHour = int.tryParse(dndStartParts[0]) ?? 22;
    final startMinute = int.tryParse(dndStartParts[1]) ?? 0;
    final endHour = int.tryParse(dndEndParts[0]) ?? 7;
    final endMinute = int.tryParse(dndEndParts[1]) ?? 0;

    final timeMinutes = time.hour * 60 + time.minute;
    final startMinutes = startHour * 60 + startMinute;
    final endMinutes = endHour * 60 + endMinute;

    if (startMinutes <= endMinutes) {
      // Same day range (e.g. 09:00 - 17:00)
      return timeMinutes >= startMinutes && timeMinutes < endMinutes;
    } else {
      // Overnight range (e.g. 22:00 - 07:00)
      return timeMinutes >= startMinutes || timeMinutes < endMinutes;
    }
  }

  Future<void> _scheduleNotification({
    required int id,
    required tz.TZDateTime scheduledTime,
    required String title,
    required String body,
    DateTimeComponents? matchDateTimeComponents,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      channelDescription: AppConstants.notificationChannelDesc,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      enableVibration: true,
      playSound: true,
      styleInformation: BigTextStyleInformation(''),
    );

    const details = NotificationDetails(android: androidDetails);

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      scheduledTime,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: matchDateTimeComponents,
    );
  }

  /// Cancel all pending notifications.
  Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  /// Show an immediate test notification.
  Future<void> showTestNotification() async {
    if (!_initialized) await init();

    const androidDetails = AndroidNotificationDetails(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      channelDescription: AppConstants.notificationChannelDesc,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const details = NotificationDetails(android: androidDetails);

    await _plugin.show(
      0,
      'Water Reminder 💧',
      'Notifications are working! Stay hydrated! 🎉',
      details,
    );
  }

  String _getRandomMessage() {
    return _reminderMessages[Random().nextInt(_reminderMessages.length)];
  }
}
