import 'package:hive/hive.dart';

part 'app_settings.g.dart';

@HiveType(typeId: 4)
class AppSettings extends HiveObject {
  @HiveField(0)
  int themeModeIndex; // 0=system, 1=light, 2=dark

  @HiveField(1)
  int themeColorIndex; // 0=blue, 1=green, 2=purple

  @HiveField(2)
  bool useOz; // false=ml, true=oz

  @HiveField(3)
  String language;

  @HiveField(4)
  bool isPremium;

  @HiveField(5)
  bool onboardingCompleted;

  @HiveField(6)
  bool profileSetupCompleted;

  @HiveField(7)
  int totalXp;

  @HiveField(8)
  int currentStreak;

  @HiveField(9)
  int longestStreak;

  @HiveField(10)
  int totalGoalsCompleted;

  @HiveField(11)
  double totalWaterDrunk; // in ml, all time

  @HiveField(12)
  DateTime? lastIntakeDate;

  AppSettings({
    this.themeModeIndex = 0,
    this.themeColorIndex = 0,
    this.useOz = false,
    this.language = 'en',
    this.isPremium = false,
    this.onboardingCompleted = false,
    this.profileSetupCompleted = false,
    this.totalXp = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.totalGoalsCompleted = 0,
    this.totalWaterDrunk = 0,
    this.lastIntakeDate,
  });

  AppSettings copyWith({
    int? themeModeIndex,
    int? themeColorIndex,
    bool? useOz,
    String? language,
    bool? isPremium,
    bool? onboardingCompleted,
    bool? profileSetupCompleted,
    int? totalXp,
    int? currentStreak,
    int? longestStreak,
    int? totalGoalsCompleted,
    double? totalWaterDrunk,
    DateTime? lastIntakeDate,
  }) {
    return AppSettings(
      themeModeIndex: themeModeIndex ?? this.themeModeIndex,
      themeColorIndex: themeColorIndex ?? this.themeColorIndex,
      useOz: useOz ?? this.useOz,
      language: language ?? this.language,
      isPremium: isPremium ?? this.isPremium,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      profileSetupCompleted:
          profileSetupCompleted ?? this.profileSetupCompleted,
      totalXp: totalXp ?? this.totalXp,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      totalGoalsCompleted: totalGoalsCompleted ?? this.totalGoalsCompleted,
      totalWaterDrunk: totalWaterDrunk ?? this.totalWaterDrunk,
      lastIntakeDate: lastIntakeDate ?? this.lastIntakeDate,
    );
  }

  Map<String, dynamic> toJson() => {
    'themeModeIndex': themeModeIndex,
    'themeColorIndex': themeColorIndex,
    'useOz': useOz,
    'language': language,
    'isPremium': isPremium,
    'onboardingCompleted': onboardingCompleted,
    'profileSetupCompleted': profileSetupCompleted,
    'totalXp': totalXp,
    'currentStreak': currentStreak,
    'longestStreak': longestStreak,
    'totalGoalsCompleted': totalGoalsCompleted,
    'totalWaterDrunk': totalWaterDrunk,
    'lastIntakeDate': lastIntakeDate?.toIso8601String(),
  };

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
    themeModeIndex: json['themeModeIndex'] as int? ?? 0,
    themeColorIndex: json['themeColorIndex'] as int? ?? 0,
    useOz: json['useOz'] as bool? ?? false,
    language: json['language'] as String? ?? 'en',
    isPremium: json['isPremium'] as bool? ?? false,
    onboardingCompleted: json['onboardingCompleted'] as bool? ?? false,
    profileSetupCompleted: json['profileSetupCompleted'] as bool? ?? false,
    totalXp: json['totalXp'] as int? ?? 0,
    currentStreak: json['currentStreak'] as int? ?? 0,
    longestStreak: json['longestStreak'] as int? ?? 0,
    totalGoalsCompleted: json['totalGoalsCompleted'] as int? ?? 0,
    totalWaterDrunk: (json['totalWaterDrunk'] as num?)?.toDouble() ?? 0,
    lastIntakeDate: json['lastIntakeDate'] != null ? DateTime.parse(json['lastIntakeDate'] as String) : null,
  );

  String get currentLevel {
    if (totalXp >= 10000) return 'Water Legend';
    if (totalXp >= 5000) return 'Hydration Master';
    if (totalXp >= 2000) return 'Aqua Champion';
    if (totalXp >= 1000) return 'Hydration Hero';
    if (totalXp >= 500) return 'Water Warrior';
    if (totalXp >= 200) return 'Hydration Rookie';
    return 'Beginner';
  }

  int get nextLevelXp {
    if (totalXp >= 10000) return 10000;
    if (totalXp >= 5000) return 10000;
    if (totalXp >= 2000) return 5000;
    if (totalXp >= 1000) return 2000;
    if (totalXp >= 500) return 1000;
    if (totalXp >= 200) return 500;
    return 200;
  }

  double get levelProgress {
    final prevThreshold = _previousLevelXp;
    final nextThreshold = nextLevelXp;
    if (nextThreshold == prevThreshold) return 1.0;
    return ((totalXp - prevThreshold) / (nextThreshold - prevThreshold)).clamp(
      0.0,
      1.0,
    );
  }

  int get _previousLevelXp {
    if (totalXp >= 10000) return 10000;
    if (totalXp >= 5000) return 5000;
    if (totalXp >= 2000) return 2000;
    if (totalXp >= 1000) return 1000;
    if (totalXp >= 500) return 500;
    if (totalXp >= 200) return 200;
    return 0;
  }
}
