// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

class AppSettingsAdapter extends TypeAdapter<AppSettings> {
  @override
  final int typeId = 4;

  @override
  AppSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AppSettings(
      themeModeIndex: fields[0] as int? ?? 0,
      themeColorIndex: fields[1] as int? ?? 0,
      useOz: fields[2] as bool? ?? false,
      language: fields[3] as String? ?? 'en',
      isPremium: fields[4] as bool? ?? false,
      onboardingCompleted: fields[5] as bool? ?? false,
      profileSetupCompleted: fields[6] as bool? ?? false,
      totalXp: fields[7] as int? ?? 0,
      currentStreak: fields[8] as int? ?? 0,
      longestStreak: fields[9] as int? ?? 0,
      totalGoalsCompleted: fields[10] as int? ?? 0,
      totalWaterDrunk: fields[11] as double? ?? 0,
      lastIntakeDate: fields[12] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, AppSettings obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.themeModeIndex)
      ..writeByte(1)
      ..write(obj.themeColorIndex)
      ..writeByte(2)
      ..write(obj.useOz)
      ..writeByte(3)
      ..write(obj.language)
      ..writeByte(4)
      ..write(obj.isPremium)
      ..writeByte(5)
      ..write(obj.onboardingCompleted)
      ..writeByte(6)
      ..write(obj.profileSetupCompleted)
      ..writeByte(7)
      ..write(obj.totalXp)
      ..writeByte(8)
      ..write(obj.currentStreak)
      ..writeByte(9)
      ..write(obj.longestStreak)
      ..writeByte(10)
      ..write(obj.totalGoalsCompleted)
      ..writeByte(11)
      ..write(obj.totalWaterDrunk)
      ..writeByte(12)
      ..write(obj.lastIntakeDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
