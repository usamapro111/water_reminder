class WaterCalculator {
  /// Calculate recommended daily water intake in ml
  /// Based on weight, activity level, climate, and other factors
  static double calculateDailyGoal({
    required double weightKg,
    required String activityLevel,
    required String climate,
    required String gender,
    required int age,
  }) {
    // Base calculation: 35ml per kg of body weight
    double baseIntake = weightKg * 35;

    // Activity level multiplier
    double activityMultiplier = _getActivityMultiplier(activityLevel);
    baseIntake *= activityMultiplier;

    // Climate adjustment
    double climateAdjustment = _getClimateAdjustment(climate);
    baseIntake += climateAdjustment;

    // Age adjustment
    if (age > 55) {
      baseIntake *= 0.9; // Slightly less for older adults
    } else if (age < 18) {
      baseIntake *= 0.85; // Adjust for younger users
    }

    // Gender adjustment
    if (gender == 'Female') {
      baseIntake *= 0.9;
    }

    // Clamp to reasonable range
    baseIntake = baseIntake.clamp(1500, 5000);

    // Round to nearest 50ml
    return (baseIntake / 50).round() * 50.0;
  }

  static double _getActivityMultiplier(String activityLevel) {
    switch (activityLevel) {
      case 'Sedentary':
        return 1.0;
      case 'Lightly Active':
        return 1.1;
      case 'Moderately Active':
        return 1.2;
      case 'Very Active':
        return 1.35;
      case 'Extremely Active':
        return 1.5;
      default:
        return 1.0;
    }
  }

  static double _getClimateAdjustment(String climate) {
    switch (climate) {
      case 'Hot':
        return 500;
      case 'Moderate':
        return 200;
      case 'Cold':
        return 0;
      default:
        return 200;
    }
  }

  /// Convert ml to oz
  static double mlToOz(double ml) {
    return ml * 0.033814;
  }

  /// Convert oz to ml
  static double ozToMl(double oz) {
    return oz / 0.033814;
  }

  /// Format amount based on unit preference
  static String formatAmount(double ml, {bool useOz = false}) {
    if (useOz) {
      return '${mlToOz(ml).toStringAsFixed(1)} oz';
    }
    return '${ml.toStringAsFixed(0)} ml';
  }

  /// Get hydration percentage
  static double getHydrationPercentage(double currentIntake, double dailyGoal) {
    if (dailyGoal <= 0) return 0;
    return (currentIntake / dailyGoal * 100).clamp(0, 150);
  }

  /// Calculate effective hydration from a drink
  static double getEffectiveHydration(
    double amount,
    double hydrationPercentage,
  ) {
    return amount * hydrationPercentage;
  }
}
