import 'package:hive/hive.dart';

part 'water_intake.g.dart';

@HiveType(typeId: 1)
class WaterIntake extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  double amountMl;

  @HiveField(2)
  int drinkTypeIndex; // DrinkType enum index

  @HiveField(3)
  double hydrationPercentage;

  @HiveField(4)
  DateTime timestamp;

  @HiveField(5)
  String? note;

  @HiveField(6)
  double effectiveAmount; // amountMl * hydrationPercentage

  WaterIntake({
    required this.id,
    required this.amountMl,
    this.drinkTypeIndex = 0,
    this.hydrationPercentage = 1.0,
    DateTime? timestamp,
    this.note,
    double? effectiveAmount,
  }) : timestamp = timestamp ?? DateTime.now(),
       effectiveAmount = effectiveAmount ?? (amountMl * 1.0);

  WaterIntake copyWith({
    String? id,
    double? amountMl,
    int? drinkTypeIndex,
    double? hydrationPercentage,
    DateTime? timestamp,
    String? note,
  }) {
    final newAmount = amountMl ?? this.amountMl;
    final newHydration = hydrationPercentage ?? this.hydrationPercentage;
    return WaterIntake(
      id: id ?? this.id,
      amountMl: newAmount,
      drinkTypeIndex: drinkTypeIndex ?? this.drinkTypeIndex,
      hydrationPercentage: newHydration,
      timestamp: timestamp ?? this.timestamp,
      note: note ?? this.note,
      effectiveAmount: newAmount * newHydration,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'amountMl': amountMl,
    'drinkTypeIndex': drinkTypeIndex,
    'hydrationPercentage': hydrationPercentage,
    'timestamp': timestamp.toIso8601String(),
    'note': note,
    'effectiveAmount': effectiveAmount,
  };

  factory WaterIntake.fromJson(Map<String, dynamic> json) => WaterIntake(
    id: json['id'] as String,
    amountMl: (json['amountMl'] as num).toDouble(),
    drinkTypeIndex: json['drinkTypeIndex'] as int? ?? 0,
    hydrationPercentage: (json['hydrationPercentage'] as num?)?.toDouble() ?? 1.0,
    timestamp: DateTime.parse(json['timestamp'] as String),
    note: json['note'] as String?,
    effectiveAmount: (json['effectiveAmount'] as num?)?.toDouble(),
  );
}
