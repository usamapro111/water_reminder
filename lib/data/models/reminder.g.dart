// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder.dart';

class ReminderAdapter extends TypeAdapter<Reminder> {
  @override
  final int typeId = 2;

  @override
  Reminder read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Reminder(
      id: fields[0] as String? ?? '',
      isEnabled: fields[1] as bool? ?? true,
      intervalMinutes: fields[2] as int? ?? 60,
      fixedTimes: (fields[3] as List?)?.cast<String>(),
      isIntervalMode: fields[4] as bool? ?? true,
      soundEnabled: fields[5] as bool? ?? true,
      vibrationEnabled: fields[6] as bool? ?? true,
      dndEnabled: fields[7] as bool? ?? false,
      dndStartTime: fields[8] as String? ?? '22:00',
      dndEndTime: fields[9] as String? ?? '07:00',
      snoozeDurationMinutes: fields[10] as int? ?? 10,
      smartReminder: fields[11] as bool? ?? false,
    );
  }

  @override
  void write(BinaryWriter writer, Reminder obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.isEnabled)
      ..writeByte(2)
      ..write(obj.intervalMinutes)
      ..writeByte(3)
      ..write(obj.fixedTimes)
      ..writeByte(4)
      ..write(obj.isIntervalMode)
      ..writeByte(5)
      ..write(obj.soundEnabled)
      ..writeByte(6)
      ..write(obj.vibrationEnabled)
      ..writeByte(7)
      ..write(obj.dndEnabled)
      ..writeByte(8)
      ..write(obj.dndStartTime)
      ..writeByte(9)
      ..write(obj.dndEndTime)
      ..writeByte(10)
      ..write(obj.snoozeDurationMinutes)
      ..writeByte(11)
      ..write(obj.smartReminder);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReminderAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
