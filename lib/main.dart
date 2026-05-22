import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/services/database_service.dart';
import 'data/services/notification_service.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
    ),
  );

  // Initialize database
  final db = DatabaseService();
  await db.init();

  // Initialize notifications
  final notificationService = NotificationService();
  await notificationService.init();

  // Schedule reminders based on saved settings
  final reminder = db.getReminder();
  await notificationService.scheduleReminders(reminder);

  runApp(const ProviderScope(child: WaterReminderApp()));
}
