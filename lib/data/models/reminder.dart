import 'package:hive/hive.dart';

part 'reminder.g.dart';

@HiveType(typeId: 2)
class Reminder extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  bool isEnabled;

  @HiveField(2)
  int intervalMinutes; // For interval mode

  @HiveField(3)
  List<String> fixedTimes; // For fixed schedule mode (HH:mm format)

  @HiveField(4)
  bool isIntervalMode; // true = interval, false = fixed schedule

  @HiveField(5)
  bool soundEnabled;

  @HiveField(6)
  bool vibrationEnabled;

  @HiveField(7)
  bool dndEnabled;

  @HiveField(8)
  String dndStartTime; // HH:mm format

  @HiveField(9)
  String dndEndTime; // HH:mm format

  @HiveField(10)
  int snoozeDurationMinutes;

  @HiveField(11)
  bool smartReminder; // AI-based adaptive timing

  Reminder({
    required this.id,
    this.isEnabled = true,
    this.intervalMinutes = 60,
    List<String>? fixedTimes,
    this.isIntervalMode = true,
    this.soundEnabled = true,
    this.vibrationEnabled = true,
    this.dndEnabled = false,
    this.dndStartTime = '22:00',
    this.dndEndTime = '07:00',
    this.snoozeDurationMinutes = 10,
    this.smartReminder = false,
  }) : fixedTimes =
           fixedTimes ??
           ['08:00', '10:00', '12:00', '14:00', '16:00', '18:00', '20:00'];

  Reminder copyWith({
    bool? isEnabled,
    int? intervalMinutes,
    List<String>? fixedTimes,
    bool? isIntervalMode,
    bool? soundEnabled,
    bool? vibrationEnabled,
    bool? dndEnabled,
    String? dndStartTime,
    String? dndEndTime,
    int? snoozeDurationMinutes,
    bool? smartReminder,
  }) {
    return Reminder(
      id: id,
      isEnabled: isEnabled ?? this.isEnabled,
      intervalMinutes: intervalMinutes ?? this.intervalMinutes,
      fixedTimes: fixedTimes ?? this.fixedTimes,
      isIntervalMode: isIntervalMode ?? this.isIntervalMode,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      dndEnabled: dndEnabled ?? this.dndEnabled,
      dndStartTime: dndStartTime ?? this.dndStartTime,
      dndEndTime: dndEndTime ?? this.dndEndTime,
      snoozeDurationMinutes:
          snoozeDurationMinutes ?? this.snoozeDurationMinutes,
      smartReminder: smartReminder ?? this.smartReminder,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'isEnabled': isEnabled,
    'intervalMinutes': intervalMinutes,
    'fixedTimes': fixedTimes,
    'isIntervalMode': isIntervalMode,
    'soundEnabled': soundEnabled,
    'vibrationEnabled': vibrationEnabled,
    'dndEnabled': dndEnabled,
    'dndStartTime': dndStartTime,
    'dndEndTime': dndEndTime,
    'snoozeDurationMinutes': snoozeDurationMinutes,
    'smartReminder': smartReminder,
  };

  factory Reminder.fromJson(Map<String, dynamic> json) => Reminder(
    id: json['id'] as String? ?? 'default',
    isEnabled: json['isEnabled'] as bool? ?? true,
    intervalMinutes: json['intervalMinutes'] as int? ?? 60,
    fixedTimes: (json['fixedTimes'] as List<dynamic>?)?.cast<String>(),
    isIntervalMode: json['isIntervalMode'] as bool? ?? true,
    soundEnabled: json['soundEnabled'] as bool? ?? true,
    vibrationEnabled: json['vibrationEnabled'] as bool? ?? true,
    dndEnabled: json['dndEnabled'] as bool? ?? false,
    dndStartTime: json['dndStartTime'] as String? ?? '22:00',
    dndEndTime: json['dndEndTime'] as String? ?? '07:00',
    snoozeDurationMinutes: json['snoozeDurationMinutes'] as int? ?? 10,
    smartReminder: json['smartReminder'] as bool? ?? false,
  );
}
