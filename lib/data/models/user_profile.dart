import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 0)
class UserProfile extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int age;

  @HiveField(2)
  String gender;

  @HiveField(3)
  double weightKg;

  @HiveField(4)
  double heightCm;

  @HiveField(5)
  String activityLevel;

  @HiveField(6)
  String climate;

  @HiveField(7)
  String wakeUpTime; // HH:mm format

  @HiveField(8)
  String sleepTime; // HH:mm format

  @HiveField(9)
  double dailyGoalMl;

  @HiveField(10)
  bool isCustomGoal;

  @HiveField(11)
  bool isGuest;

  @HiveField(12)
  DateTime createdAt;

  UserProfile({
    this.name = 'Guest',
    this.age = 25,
    this.gender = 'Male',
    this.weightKg = 70,
    this.heightCm = 170,
    this.activityLevel = 'Moderately Active',
    this.climate = 'Moderate',
    this.wakeUpTime = '07:00',
    this.sleepTime = '23:00',
    this.dailyGoalMl = 2500,
    this.isCustomGoal = false,
    this.isGuest = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  UserProfile copyWith({
    String? name,
    int? age,
    String? gender,
    double? weightKg,
    double? heightCm,
    String? activityLevel,
    String? climate,
    String? wakeUpTime,
    String? sleepTime,
    double? dailyGoalMl,
    bool? isCustomGoal,
    bool? isGuest,
  }) {
    return UserProfile(
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      activityLevel: activityLevel ?? this.activityLevel,
      climate: climate ?? this.climate,
      wakeUpTime: wakeUpTime ?? this.wakeUpTime,
      sleepTime: sleepTime ?? this.sleepTime,
      dailyGoalMl: dailyGoalMl ?? this.dailyGoalMl,
      isCustomGoal: isCustomGoal ?? this.isCustomGoal,
      isGuest: isGuest ?? this.isGuest,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'age': age,
    'gender': gender,
    'weightKg': weightKg,
    'heightCm': heightCm,
    'activityLevel': activityLevel,
    'climate': climate,
    'wakeUpTime': wakeUpTime,
    'sleepTime': sleepTime,
    'dailyGoalMl': dailyGoalMl,
    'isCustomGoal': isCustomGoal,
    'isGuest': isGuest,
    'createdAt': createdAt.toIso8601String(),
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    name: json['name'] as String? ?? 'Guest',
    age: json['age'] as int? ?? 25,
    gender: json['gender'] as String? ?? 'Male',
    weightKg: (json['weightKg'] as num?)?.toDouble() ?? 70,
    heightCm: (json['heightCm'] as num?)?.toDouble() ?? 170,
    activityLevel: json['activityLevel'] as String? ?? 'Moderately Active',
    climate: json['climate'] as String? ?? 'Moderate',
    wakeUpTime: json['wakeUpTime'] as String? ?? '07:00',
    sleepTime: json['sleepTime'] as String? ?? '23:00',
    dailyGoalMl: (json['dailyGoalMl'] as num?)?.toDouble() ?? 2500,
    isCustomGoal: json['isCustomGoal'] as bool? ?? false,
    isGuest: json['isGuest'] as bool? ?? false,
    createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt'] as String) : null,
  );
}
