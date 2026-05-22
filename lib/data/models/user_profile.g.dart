// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

class UserProfileAdapter extends TypeAdapter<UserProfile> {
  @override
  final int typeId = 0;

  @override
  UserProfile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfile(
      name: fields[0] as String? ?? 'Guest',
      age: fields[1] as int? ?? 25,
      gender: fields[2] as String? ?? 'Male',
      weightKg: fields[3] as double? ?? 70,
      heightCm: fields[4] as double? ?? 170,
      activityLevel: fields[5] as String? ?? 'Moderately Active',
      climate: fields[6] as String? ?? 'Moderate',
      wakeUpTime: fields[7] as String? ?? '07:00',
      sleepTime: fields[8] as String? ?? '23:00',
      dailyGoalMl: fields[9] as double? ?? 2500,
      isCustomGoal: fields[10] as bool? ?? false,
      isGuest: fields[11] as bool? ?? false,
      createdAt: fields[12] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, UserProfile obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.age)
      ..writeByte(2)
      ..write(obj.gender)
      ..writeByte(3)
      ..write(obj.weightKg)
      ..writeByte(4)
      ..write(obj.heightCm)
      ..writeByte(5)
      ..write(obj.activityLevel)
      ..writeByte(6)
      ..write(obj.climate)
      ..writeByte(7)
      ..write(obj.wakeUpTime)
      ..writeByte(8)
      ..write(obj.sleepTime)
      ..writeByte(9)
      ..write(obj.dailyGoalMl)
      ..writeByte(10)
      ..write(obj.isCustomGoal)
      ..writeByte(11)
      ..write(obj.isGuest)
      ..writeByte(12)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
