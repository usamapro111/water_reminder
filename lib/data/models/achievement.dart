import 'package:hive/hive.dart';

part 'achievement.g.dart';

@HiveType(typeId: 3)
class Achievement extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  String iconName;

  @HiveField(4)
  bool isUnlocked;

  @HiveField(5)
  DateTime? unlockedAt;

  @HiveField(6)
  int xpReward;

  @HiveField(7)
  String category; // streak, volume, consistency, special

  @HiveField(8)
  int targetValue;

  @HiveField(9)
  int currentProgress;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    this.iconName = 'emoji_events',
    this.isUnlocked = false,
    this.unlockedAt,
    this.xpReward = 50,
    this.category = 'general',
    this.targetValue = 1,
    this.currentProgress = 0,
  });

  double get progressPercentage {
    if (targetValue <= 0) return 0;
    return (currentProgress / targetValue).clamp(0.0, 1.0);
  }

  Achievement copyWith({
    bool? isUnlocked,
    DateTime? unlockedAt,
    int? currentProgress,
  }) {
    return Achievement(
      id: id,
      title: title,
      description: description,
      iconName: iconName,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      xpReward: xpReward,
      category: category,
      targetValue: targetValue,
      currentProgress: currentProgress ?? this.currentProgress,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'iconName': iconName,
    'isUnlocked': isUnlocked,
    'unlockedAt': unlockedAt?.toIso8601String(),
    'xpReward': xpReward,
    'category': category,
    'targetValue': targetValue,
    'currentProgress': currentProgress,
  };

  factory Achievement.fromJson(Map<String, dynamic> json) => Achievement(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String,
    iconName: json['iconName'] as String? ?? 'emoji_events',
    isUnlocked: json['isUnlocked'] as bool? ?? false,
    unlockedAt: json['unlockedAt'] != null ? DateTime.parse(json['unlockedAt'] as String) : null,
    xpReward: json['xpReward'] as int? ?? 50,
    category: json['category'] as String? ?? 'general',
    targetValue: json['targetValue'] as int? ?? 1,
    currentProgress: json['currentProgress'] as int? ?? 0,
  );
}

class AchievementDefinitions {
  static List<Achievement> getDefaultAchievements() {
    return [
      // Streak Achievements
      Achievement(
        id: 'streak_3',
        title: 'Getting Started',
        description: 'Complete 3-day streak',
        iconName: 'local_fire_department',
        xpReward: 50,
        category: 'streak',
        targetValue: 3,
      ),
      Achievement(
        id: 'streak_7',
        title: 'Week Warrior',
        description: 'Complete 7-day streak',
        iconName: 'whatshot',
        xpReward: 100,
        category: 'streak',
        targetValue: 7,
      ),
      Achievement(
        id: 'streak_14',
        title: 'Fortnight Fighter',
        description: 'Complete 14-day streak',
        iconName: 'military_tech',
        xpReward: 200,
        category: 'streak',
        targetValue: 14,
      ),
      Achievement(
        id: 'streak_30',
        title: 'Monthly Master',
        description: 'Complete 30-day streak',
        iconName: 'stars',
        xpReward: 500,
        category: 'streak',
        targetValue: 30,
      ),
      Achievement(
        id: 'streak_100',
        title: 'Century Champion',
        description: 'Complete 100-day streak',
        iconName: 'emoji_events',
        xpReward: 1000,
        category: 'streak',
        targetValue: 100,
      ),
      Achievement(
        id: 'streak_365',
        title: 'Year Legend',
        description: 'Complete 365-day streak',
        iconName: 'workspace_premium',
        xpReward: 5000,
        category: 'streak',
        targetValue: 365,
      ),

      // Volume Achievements
      Achievement(
        id: 'vol_10l',
        title: 'First Steps',
        description: 'Drink 10 liters total',
        iconName: 'water_drop',
        xpReward: 50,
        category: 'volume',
        targetValue: 10000,
      ),
      Achievement(
        id: 'vol_50l',
        title: 'Hydration Enthusiast',
        description: 'Drink 50 liters total',
        iconName: 'water',
        xpReward: 150,
        category: 'volume',
        targetValue: 50000,
      ),
      Achievement(
        id: 'vol_100l',
        title: 'Water Champion',
        description: 'Drink 100 liters total',
        iconName: 'pool',
        xpReward: 300,
        category: 'volume',
        targetValue: 100000,
      ),
      Achievement(
        id: 'vol_500l',
        title: 'Ocean Drinker',
        description: 'Drink 500 liters total',
        iconName: 'sailing',
        xpReward: 1000,
        category: 'volume',
        targetValue: 500000,
      ),

      // Consistency Achievements
      Achievement(
        id: 'goal_5',
        title: 'Goal Getter',
        description: 'Complete daily goal 5 times',
        iconName: 'flag',
        xpReward: 75,
        category: 'consistency',
        targetValue: 5,
      ),
      Achievement(
        id: 'goal_25',
        title: 'Determined',
        description: 'Complete daily goal 25 times',
        iconName: 'verified',
        xpReward: 200,
        category: 'consistency',
        targetValue: 25,
      ),
      Achievement(
        id: 'goal_50',
        title: 'Dedicated',
        description: 'Complete daily goal 50 times',
        iconName: 'shield',
        xpReward: 400,
        category: 'consistency',
        targetValue: 50,
      ),
      Achievement(
        id: 'goal_100',
        title: 'Unstoppable',
        description: 'Complete daily goal 100 times',
        iconName: 'diamond',
        xpReward: 1000,
        category: 'consistency',
        targetValue: 100,
      ),

      // Special Achievements
      Achievement(
        id: 'first_drink',
        title: 'First Sip',
        description: 'Log your first drink',
        iconName: 'celebration',
        xpReward: 10,
        category: 'special',
        targetValue: 1,
      ),
      Achievement(
        id: 'early_bird',
        title: 'Early Bird',
        description: 'Log water before 7 AM',
        iconName: 'wb_sunny',
        xpReward: 30,
        category: 'special',
        targetValue: 1,
      ),
      Achievement(
        id: 'night_owl',
        title: 'Night Owl',
        description: 'Log water after 10 PM',
        iconName: 'nightlight',
        xpReward: 30,
        category: 'special',
        targetValue: 1,
      ),
      Achievement(
        id: 'variety',
        title: 'Variety Lover',
        description: 'Try all drink types',
        iconName: 'local_bar',
        xpReward: 100,
        category: 'special',
        targetValue: 6,
      ),
    ];
  }
}
