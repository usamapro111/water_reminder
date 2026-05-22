import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum DrinkType { water, coffee, tea, juice, soda, milk }

class DrinkInfo {
  final DrinkType type;
  final String name;
  final IconData icon;
  final Color color;
  final double
  hydrationPercentage; // How much counts toward hydration (0.0 - 1.0)

  const DrinkInfo({
    required this.type,
    required this.name,
    required this.icon,
    required this.color,
    required this.hydrationPercentage,
  });
}

class DrinkTypes {
  static const Map<DrinkType, DrinkInfo> drinks = {
    DrinkType.water: DrinkInfo(
      type: DrinkType.water,
      name: 'Water',
      icon: Icons.water_drop,
      color: AppColors.waterColor,
      hydrationPercentage: 1.0,
    ),
    DrinkType.coffee: DrinkInfo(
      type: DrinkType.coffee,
      name: 'Coffee',
      icon: Icons.coffee,
      color: AppColors.coffeeColor,
      hydrationPercentage: 0.8,
    ),
    DrinkType.tea: DrinkInfo(
      type: DrinkType.tea,
      name: 'Tea',
      icon: Icons.emoji_food_beverage,
      color: AppColors.teaColor,
      hydrationPercentage: 0.9,
    ),
    DrinkType.juice: DrinkInfo(
      type: DrinkType.juice,
      name: 'Juice',
      icon: Icons.local_drink,
      color: AppColors.juiceColor,
      hydrationPercentage: 0.7,
    ),
    DrinkType.soda: DrinkInfo(
      type: DrinkType.soda,
      name: 'Soda',
      icon: Icons.local_cafe,
      color: AppColors.sodaColor,
      hydrationPercentage: 0.5,
    ),
    DrinkType.milk: DrinkInfo(
      type: DrinkType.milk,
      name: 'Milk',
      icon: Icons.breakfast_dining,
      color: AppColors.milkColor,
      hydrationPercentage: 0.85,
    ),
  };

  static DrinkInfo getInfo(DrinkType type) {
    return drinks[type] ?? drinks[DrinkType.water]!;
  }

  static List<DrinkInfo> get all => drinks.values.toList();
}
