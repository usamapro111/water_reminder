import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/user_profile.dart';
import '../../data/models/water_intake.dart';
import '../../data/models/reminder.dart';
import '../../data/models/achievement.dart';
import '../../data/models/app_settings.dart';
import '../../data/services/database_service.dart';
import '../../data/services/backup_service.dart';
import '../../data/services/notification_service.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/drink_types.dart';
import '../../core/theme/app_colors.dart';
import 'package:uuid/uuid.dart';

final databaseServiceProvider = Provider<DatabaseService>((ref) {
  return DatabaseService();
});

final backupServiceProvider = Provider<BackupService>((ref) {
  final db = ref.watch(databaseServiceProvider);
  return BackupService(db);
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

// === User Profile Provider ===
final userProfileProvider =
    StateNotifierProvider<UserProfileNotifier, UserProfile?>((ref) {
      final db = ref.watch(databaseServiceProvider);
      return UserProfileNotifier(db);
    });

class UserProfileNotifier extends StateNotifier<UserProfile?> {
  final DatabaseService _db;

  UserProfileNotifier(this._db) : super(null) {
    _loadProfile();
  }

  void _loadProfile() {
    state = _db.getUserProfile();
  }

  Future<void> saveProfile(UserProfile profile) async {
    await _db.saveUserProfile(profile);
    state = profile;
  }

  Future<void> updateGoal(double goalMl) async {
    if (state != null) {
      final updated = state!.copyWith(dailyGoalMl: goalMl, isCustomGoal: true);
      await _db.saveUserProfile(updated);
      state = updated;
    }
  }
}

// === Water Intake Provider ===
final todayIntakesProvider =
    StateNotifierProvider<IntakeNotifier, List<WaterIntake>>((ref) {
      final db = ref.watch(databaseServiceProvider);
      return IntakeNotifier(db, ref);
    });

class IntakeNotifier extends StateNotifier<List<WaterIntake>> {
  final DatabaseService _db;
  final Ref _ref;
  static const _uuid = Uuid();

  IntakeNotifier(this._db, this._ref) : super([]) {
    _loadToday();
  }

  void _loadToday() {
    state = _db.getIntakesForDate(DateTime.now());
  }

  double get todayTotal {
    return state.fold(0.0, (sum, intake) => sum + intake.effectiveAmount);
  }

  Future<void> addWater({
    required double amountMl,
    DrinkType drinkType = DrinkType.water,
    String? note,
    DateTime? timestamp,
  }) async {
    final drinkInfo = DrinkTypes.getInfo(drinkType);
    final intake = WaterIntake(
      id: _uuid.v4(),
      amountMl: amountMl,
      drinkTypeIndex: drinkType.index,
      hydrationPercentage: drinkInfo.hydrationPercentage,
      timestamp: timestamp ?? DateTime.now(),
      note: note,
      effectiveAmount: amountMl * drinkInfo.hydrationPercentage,
    );

    await _db.addIntake(intake);
    _loadToday();

    // Update settings for stats tracking
    final settings = _db.getSettings();
    settings.totalWaterDrunk += intake.effectiveAmount;
    settings.lastIntakeDate = DateTime.now();
    settings.totalXp += AppConstants.xpPerGlassOfWater;
    await _db.saveSettings(settings);

    // Check achievements
    _ref.read(achievementProvider.notifier).checkAchievements();
    _ref.read(settingsProvider.notifier).reload();
  }

  Future<void> updateIntake(WaterIntake intake) async {
    await _db.updateIntake(intake);
    _loadToday();
  }

  Future<void> deleteIntake(String id) async {
    await _db.deleteIntake(id);
    _loadToday();
  }

  void refresh() {
    _loadToday();
  }
}

// === Today's Total Provider ===
final todayTotalProvider = Provider<double>((ref) {
  final intakes = ref.watch(todayIntakesProvider);
  return intakes.fold(0.0, (sum, intake) => sum + intake.effectiveAmount);
});

// === Progress Percentage Provider ===
final progressPercentageProvider = Provider<double>((ref) {
  final total = ref.watch(todayTotalProvider);
  final profile = ref.watch(userProfileProvider);
  final goal = profile?.dailyGoalMl ?? AppConstants.defaultDailyGoalMl;
  if (goal <= 0) return 0;
  return (total / goal).clamp(0.0, 1.5);
});

// === Reminder Provider ===
final reminderProvider = StateNotifierProvider<ReminderNotifier, Reminder>((
  ref,
) {
  final db = ref.watch(databaseServiceProvider);
  final notifService = ref.watch(notificationServiceProvider);
  return ReminderNotifier(db, notifService);
});

class ReminderNotifier extends StateNotifier<Reminder> {
  final DatabaseService _db;
  final NotificationService _notifService;

  ReminderNotifier(this._db, this._notifService) : super(Reminder(id: 'default')) {
    _load();
  }

  void _load() {
    state = _db.getReminder();
  }

  Future<void> updateReminder(Reminder reminder) async {
    await _db.saveReminder(reminder);
    state = reminder;
    // Reschedule notifications whenever reminder settings change
    await _notifService.scheduleReminders(reminder);
  }
}

// === Achievement Provider ===
final achievementProvider =
    StateNotifierProvider<AchievementNotifier, List<Achievement>>((ref) {
      final db = ref.watch(databaseServiceProvider);
      return AchievementNotifier(db);
    });

class AchievementNotifier extends StateNotifier<List<Achievement>> {
  final DatabaseService _db;

  AchievementNotifier(this._db) : super([]) {
    _load();
  }

  void _load() {
    state = _db.getAllAchievements();
  }

  Future<void> checkAchievements() async {
    final settings = _db.getSettings();
    final achievements = _db.getAllAchievements();

    for (final achievement in achievements) {
      if (achievement.isUnlocked) continue;

      int currentProgress = 0;

      switch (achievement.category) {
        case 'streak':
          currentProgress = settings.currentStreak;
          break;
        case 'volume':
          currentProgress = settings.totalWaterDrunk.toInt();
          break;
        case 'consistency':
          currentProgress = settings.totalGoalsCompleted;
          break;
        case 'special':
          currentProgress = _checkSpecialAchievement(achievement, settings);
          break;
      }

      if (currentProgress != achievement.currentProgress) {
        final updated = achievement.copyWith(currentProgress: currentProgress);
        if (currentProgress >= achievement.targetValue &&
            !achievement.isUnlocked) {
          final unlocked = updated.copyWith(
            isUnlocked: true,
            unlockedAt: DateTime.now(),
          );
          settings.totalXp += achievement.xpReward;
          await _db.saveSettings(settings);
          await _db.updateAchievement(unlocked);
        } else {
          await _db.updateAchievement(updated);
        }
      }
    }

    _load();
  }

  int _checkSpecialAchievement(Achievement achievement, AppSettings settings) {
    switch (achievement.id) {
      case 'first_drink':
        return settings.totalWaterDrunk > 0 ? 1 : 0;
      case 'early_bird':
        final now = DateTime.now();
        if (now.hour < 7 && settings.lastIntakeDate != null) {
          final last = settings.lastIntakeDate!;
          if (last.year == now.year &&
              last.month == now.month &&
              last.day == now.day &&
              last.hour < 7) {
            return 1;
          }
        }
        return achievement.currentProgress;
      case 'night_owl':
        final now = DateTime.now();
        if (now.hour >= 22 && settings.lastIntakeDate != null) {
          final last = settings.lastIntakeDate!;
          if (last.year == now.year &&
              last.month == now.month &&
              last.day == now.day &&
              last.hour >= 22) {
            return 1;
          }
        }
        return achievement.currentProgress;
      default:
        return achievement.currentProgress;
    }
  }
}

// === Settings Provider ===
final settingsProvider = StateNotifierProvider<SettingsNotifier, AppSettings>((
  ref,
) {
  final db = ref.watch(databaseServiceProvider);
  return SettingsNotifier(db);
});

class SettingsNotifier extends StateNotifier<AppSettings> {
  final DatabaseService _db;

  SettingsNotifier(this._db) : super(AppSettings()) {
    _load();
  }

  void _load() {
    state = _db.getSettings();
  }

  void reload() {
    _load();
  }

  Future<void> updateSettings(AppSettings settings) async {
    await _db.saveSettings(settings);
    state = settings;
  }

  Future<void> setThemeMode(int index) async {
    final updated = state.copyWith(themeModeIndex: index);
    await _db.saveSettings(updated);
    state = updated;
  }

  Future<void> setThemeColor(int index) async {
    final updated = state.copyWith(themeColorIndex: index);
    await _db.saveSettings(updated);
    state = updated;
  }

  Future<void> setUseOz(bool useOz) async {
    final updated = state.copyWith(useOz: useOz);
    await _db.saveSettings(updated);
    state = updated;
  }

  Future<void> completeOnboarding() async {
    final updated = state.copyWith(onboardingCompleted: true);
    await _db.saveSettings(updated);
    state = updated;
  }

  Future<void> completeProfileSetup() async {
    final updated = state.copyWith(profileSetupCompleted: true);
    await _db.saveSettings(updated);
    state = updated;
  }

  Future<void> updateStreak() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (state.lastIntakeDate != null) {
      final lastDate = DateTime(
        state.lastIntakeDate!.year,
        state.lastIntakeDate!.month,
        state.lastIntakeDate!.day,
      );
      final diff = today.difference(lastDate).inDays;

      if (diff == 1) {
        // Consecutive day
        final newStreak = state.currentStreak + 1;
        final longest = newStreak > state.longestStreak
            ? newStreak
            : state.longestStreak;
        final updated = state.copyWith(
          currentStreak: newStreak,
          longestStreak: longest,
          totalXp: state.totalXp + AppConstants.xpPerStreakDay,
        );
        await _db.saveSettings(updated);
        state = updated;
      } else if (diff > 1) {
        // Streak broken
        final updated = state.copyWith(currentStreak: 1);
        await _db.saveSettings(updated);
        state = updated;
      }
    } else {
      final updated = state.copyWith(currentStreak: 1);
      await _db.saveSettings(updated);
      state = updated;
    }
  }

  Future<void> incrementGoalsCompleted() async {
    final updated = state.copyWith(
      totalGoalsCompleted: state.totalGoalsCompleted + 1,
      totalXp: state.totalXp + AppConstants.xpPerGoalCompleted,
    );
    await _db.saveSettings(updated);
    state = updated;
  }
}

// === Theme Mode Provider ===
final themeModeProvider = Provider<ThemeMode>((ref) {
  final settings = ref.watch(settingsProvider);
  switch (settings.themeModeIndex) {
    case 1:
      return ThemeMode.light;
    case 2:
      return ThemeMode.dark;
    default:
      return ThemeMode.system;
  }
});

// === Theme Color Provider ===
final themeColorProvider = Provider<Color>((ref) {
  final settings = ref.watch(settingsProvider);
  switch (settings.themeColorIndex) {
    case 1:
      return AppColors.themeGreen;
    case 2:
      return AppColors.themePurple;
    default:
      return AppColors.themeBlue;
  }
});

// === Statistics Providers ===
final weeklyStatsProvider = Provider<Map<String, double>>((ref) {
  final db = ref.watch(databaseServiceProvider);
  ref.watch(todayIntakesProvider); // Re-trigger on intake changes
  return db.getDailyTotals(7);
});

final monthlyStatsProvider = Provider<Map<String, double>>((ref) {
  final db = ref.watch(databaseServiceProvider);
  ref.watch(todayIntakesProvider);
  return db.getDailyTotals(30);
});

final hourlyStatsProvider = Provider<Map<int, double>>((ref) {
  final db = ref.watch(databaseServiceProvider);
  ref.watch(todayIntakesProvider);
  return db.getHourlyTotalsForDate(DateTime.now());
});
