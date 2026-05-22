// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'water_intake.dart';

class WaterIntakeAdapter extends TypeAdapter<WaterIntake> {
  @override
  final int typeId = 1;

  @override
  WaterIntake read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WaterIntake(
      id: fields[0] as String? ?? '',
      amountMl: fields[1] as double? ?? 0,
      drinkTypeIndex: fields[2] as int? ?? 0,
      hydrationPercentage: fields[3] as double? ?? 1.0,
      timestamp: fields[4] as DateTime?,
      note: fields[5] as String?,
      effectiveAmount: fields[6] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, WaterIntake obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.amountMl)
      ..writeByte(2)
      ..write(obj.drinkTypeIndex)
      ..writeByte(3)
      ..write(obj.hydrationPercentage)
      ..writeByte(4)
      ..write(obj.timestamp)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.effectiveAmount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WaterIntakeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
