import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_profile.dart';
import '../models/water_intake.dart';
import '../models/reminder.dart';
import '../models/achievement.dart';
import '../models/app_settings.dart';
import '../../core/constants/app_constants.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  late Box<UserProfile> _userProfileBox;
  late Box<WaterIntake> _waterIntakeBox;
  late Box<Reminder> _reminderBox;
  late Box<Achievement> _achievementBox;
  late Box<AppSettings> _settingsBox;

  Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(UserProfileAdapter());
    Hive.registerAdapter(WaterIntakeAdapter());
    Hive.registerAdapter(ReminderAdapter());
    Hive.registerAdapter(AchievementAdapter());
    Hive.registerAdapter(AppSettingsAdapter());

    // Open boxes
    _userProfileBox = await Hive.openBox<UserProfile>(
      AppConstants.userProfileBox,
    );
    _waterIntakeBox = await Hive.openBox<WaterIntake>(
      AppConstants.waterIntakeBox,
    );
    _reminderBox = await Hive.openBox<Reminder>(AppConstants.reminderBox);
    _achievementBox = await Hive.openBox<Achievement>(
      AppConstants.achievementBox,
    );
    _settingsBox = await Hive.openBox<AppSettings>(AppConstants.settingsBox);

    // Initialize default settings if needed
    if (_settingsBox.isEmpty) {
      await _settingsBox.put('settings', AppSettings());
    }

    // Initialize default achievements if needed
    if (_achievementBox.isEmpty) {
      final defaults = AchievementDefinitions.getDefaultAchievements();
      for (final achievement in defaults) {
        await _achievementBox.put(achievement.id, achievement);
      }
    }

    // Initialize default reminder
    if (_reminderBox.isEmpty) {
      await _reminderBox.put('default', Reminder(id: 'default'));
    }
  }

  // === User Profile ===
  UserProfile? getUserProfile() {
    return _userProfileBox.get('profile');
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    await _userProfileBox.put('profile', profile);
  }

  // === Water Intake ===
  List<WaterIntake> getAllIntakes() {
    return _waterIntakeBox.values.toList();
  }

  List<WaterIntake> getIntakesForDate(DateTime date) {
    return _waterIntakeBox.values.where((intake) {
      return intake.timestamp.year == date.year &&
          intake.timestamp.month == date.month &&
          intake.timestamp.day == date.day;
    }).toList()..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  List<WaterIntake> getIntakesForDateRange(DateTime start, DateTime end) {
    return _waterIntakeBox.values.where((intake) {
      return intake.timestamp.isAfter(
            start.subtract(const Duration(seconds: 1)),
          ) &&
          intake.timestamp.isBefore(end.add(const Duration(days: 1)));
    }).toList()..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  }

  double getTotalIntakeForDate(DateTime date) {
    final intakes = getIntakesForDate(date);
    return intakes.fold(0.0, (sum, intake) => sum + intake.effectiveAmount);
  }

  Future<void> addIntake(WaterIntake intake) async {
    await _waterIntakeBox.put(intake.id, intake);
  }

  Future<void> updateIntake(WaterIntake intake) async {
    await _waterIntakeBox.put(intake.id, intake);
  }

  Future<void> deleteIntake(String id) async {
    await _waterIntakeBox.delete(id);
  }

  // === Reminders ===
  Reminder getReminder() {
    return _reminderBox.get('default') ?? Reminder(id: 'default');
  }

  Future<void> saveReminder(Reminder reminder) async {
    await _reminderBox.put('default', reminder);
  }

  // === Achievements ===
  List<Achievement> getAllAchievements() {
    return _achievementBox.values.toList();
  }

  Achievement? getAchievement(String id) {
    return _achievementBox.get(id);
  }

  Future<void> updateAchievement(Achievement achievement) async {
    await _achievementBox.put(achievement.id, achievement);
  }

  // === Settings ===
  AppSettings getSettings() {
    return _settingsBox.get('settings') ?? AppSettings();
  }

  Future<void> saveSettings(AppSettings settings) async {
    await _settingsBox.put('settings', settings);
  }

  // === Statistics helpers ===
  Map<String, double> getDailyTotals(int days) {
    final Map<String, double> totals = {};
    final now = DateTime.now();
    for (int i = 0; i < days; i++) {
      final date = now.subtract(Duration(days: i));
      final key =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      totals[key] = getTotalIntakeForDate(date);
    }
    return totals;
  }

  Map<int, double> getHourlyTotalsForDate(DateTime date) {
    final intakes = getIntakesForDate(date);
    final Map<int, double> hourlyTotals = {};
    for (int i = 0; i < 24; i++) {
      hourlyTotals[i] = 0;
    }
    for (final intake in intakes) {
      final hour = intake.timestamp.hour;
      hourlyTotals[hour] = (hourlyTotals[hour] ?? 0) + intake.effectiveAmount;
    }
    return hourlyTotals;
  }

  // === Backup ===
  Map<String, dynamic> exportToJson() {
    return {
      'version': 1,
      'exportDate': DateTime.now().toIso8601String(),
      'profile': _userProfileBox.values.map((p) => p.toJson()).toList(),
      'intakes': _waterIntakeBox.values.map((i) => i.toJson()).toList(),
      'settings': _settingsBox.values.map((s) => s.toJson()).toList(),
      'achievements': _achievementBox.values.map((a) => a.toJson()).toList(),
      'reminder': _reminderBox.values.map((r) => r.toJson()).toList(),
    };
  }

  Future<void> importFromJson(Map<String, dynamic> data) async {
    // Clear all existing data
    await _userProfileBox.clear();
    await _waterIntakeBox.clear();
    await _reminderBox.clear();
    await _achievementBox.clear();
    await _settingsBox.clear();

    // Restore profile
    if (data['profile'] != null) {
      for (final item in (data['profile'] as List)) {
        final profile = UserProfile.fromJson(Map<String, dynamic>.from(item));
        await _userProfileBox.put('profile', profile);
      }
    }

    // Restore intakes
    if (data['intakes'] != null) {
      for (final item in (data['intakes'] as List)) {
        final intake = WaterIntake.fromJson(Map<String, dynamic>.from(item));
        await _waterIntakeBox.put(intake.id, intake);
      }
    }

    // Restore settings
    if (data['settings'] != null && (data['settings'] as List).isNotEmpty) {
      final settingsJson = Map<String, dynamic>.from((data['settings'] as List).first);
      final settings = AppSettings.fromJson(settingsJson);
      await _settingsBox.put('settings', settings);
    } else {
      await _settingsBox.put('settings', AppSettings());
    }

    // Restore achievements
    if (data['achievements'] != null) {
      for (final item in (data['achievements'] as List)) {
        final achievement = Achievement.fromJson(Map<String, dynamic>.from(item));
        await _achievementBox.put(achievement.id, achievement);
      }
    }

    // Restore reminder
    if (data['reminder'] != null && (data['reminder'] as List).isNotEmpty) {
      final reminderJson = Map<String, dynamic>.from((data['reminder'] as List).first);
      final reminder = Reminder.fromJson(reminderJson);
      await _reminderBox.put('default', reminder);
    } else {
      await _reminderBox.put('default', Reminder(id: 'default'));
    }
  }

  Future<void> clearAllData() async {
    await _userProfileBox.clear();
    await _waterIntakeBox.clear();
    await _reminderBox.clear();
    await _achievementBox.clear();
    await _settingsBox.clear();
    await _settingsBox.put('settings', AppSettings());
  }
}
