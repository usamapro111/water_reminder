class AppConstants {
  // App Info
  static const String appName = 'Water Reminder';
  static const String appTagline = 'Daily Hydration Tracker';
  static const String appVersion = '1.0.0';

  // Default Values
  static const double defaultDailyGoalMl = 2500;
  static const double minDailyGoalMl = 500;
  static const double maxDailyGoalMl = 6000;
  static const int defaultReminderIntervalMinutes = 60;

  // Quick Add Amounts (ml)
  static const List<int> quickAddAmounts = [100, 200, 250, 500];

  // Hive Box Names
  static const String userProfileBox = 'user_profile';
  static const String waterIntakeBox = 'water_intake';
  static const String reminderBox = 'reminders';
  static const String achievementBox = 'achievements';
  static const String settingsBox = 'app_settings';
  static const String dailySummaryBox = 'daily_summary';

  // Notification Channel
  static const String notificationChannelId = 'water_reminder_channel';
  static const String notificationChannelName = 'Water Reminder';
  static const String notificationChannelDesc =
      'Hydration reminder notifications';

  // Motivational Quotes
  static const List<String> motivationalQuotes = [
    'Stay hydrated, stay healthy! 💧',
    'Water is the driving force of all nature. 🌊',
    'Your body is 60% water. Keep it topped up! 💪',
    'Drink water like your health depends on it — because it does! 🏃',
    'A glass of water a day keeps dehydration away! 🥤',
    'Hydration is the foundation of wellness. 🌿',
    'Every sip counts towards a healthier you! ✨',
    'Water: the most essential nutrient. 💎',
    'Your future self will thank you for staying hydrated! 🙌',
    'Clear water, clear mind. 🧠',
    'Fuel your body with nature\'s best drink! 🌍',
    'Sip, smile, repeat! 😊',
    'Great things happen when you stay hydrated! 🌟',
    'Water is life. Drink up! 🌊',
    'One more glass closer to your goal! 🎯',
  ];

  // Activity Levels
  static const List<String> activityLevels = [
    'Sedentary',
    'Lightly Active',
    'Moderately Active',
    'Very Active',
    'Extremely Active',
  ];

  // Climate Types
  static const List<String> climateTypes = ['Cold', 'Moderate', 'Hot'];

  // Gender Options
  static const List<String> genderOptions = ['Male', 'Female', 'Other'];

  // XP Points
  static const int xpPerGlassOfWater = 5;
  static const int xpPerGoalCompleted = 50;
  static const int xpPerStreakDay = 20;
  static const int xpPerChallenge = 100;

  // Level Thresholds
  static const Map<String, int> levelThresholds = {
    'Beginner': 0,
    'Hydration Rookie': 200,
    'Water Warrior': 500,
    'Hydration Hero': 1000,
    'Aqua Champion': 2000,
    'Hydration Master': 5000,
    'Water Legend': 10000,
  };
}
