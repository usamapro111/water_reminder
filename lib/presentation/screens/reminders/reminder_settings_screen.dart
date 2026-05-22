import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_card.dart';

class ReminderSettingsScreen extends ConsumerStatefulWidget {
  const ReminderSettingsScreen({super.key});

  @override
  ConsumerState<ReminderSettingsScreen> createState() =>
      _ReminderSettingsScreenState();
}

class _ReminderSettingsScreenState
    extends ConsumerState<ReminderSettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final reminder = ref.watch(reminderProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Reminder Settings')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Enable reminders toggle
            GlassCard(
              margin: EdgeInsets.zero,
              child: SwitchListTile(
                title: const Text(
                  'Enable Reminders',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Get notified to drink water'),
                value: reminder.isEnabled,
                onChanged: (val) {
                  ref
                      .read(reminderProvider.notifier)
                      .updateReminder(reminder.copyWith(isEnabled: val));
                },
                secondary: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.notifications,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
            ),

            if (reminder.isEnabled) ...[
              const SizedBox(height: 24),

              // Reminder Mode
              Text(
                'Reminder Mode',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        ref
                            .read(reminderProvider.notifier)
                            .updateReminder(
                              reminder.copyWith(isIntervalMode: true),
                            );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: reminder.isIntervalMode
                              ? Theme.of(
                                  context,
                                ).colorScheme.primary.withValues(alpha: 0.1)
                              : Theme.of(context).cardTheme.color,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: reminder.isIntervalMode
                                ? Theme.of(context).colorScheme.primary
                                : Colors.grey.withValues(alpha: 0.2),
                            width: reminder.isIntervalMode ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.timer,
                              color: reminder.isIntervalMode
                                  ? Theme.of(context).colorScheme.primary
                                  : Colors.grey,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Interval',
                              style: TextStyle(
                                fontWeight: reminder.isIntervalMode
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: reminder.isIntervalMode
                                    ? Theme.of(context).colorScheme.primary
                                    : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        ref
                            .read(reminderProvider.notifier)
                            .updateReminder(
                              reminder.copyWith(isIntervalMode: false),
                            );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: !reminder.isIntervalMode
                              ? Theme.of(
                                  context,
                                ).colorScheme.primary.withValues(alpha: 0.1)
                              : Theme.of(context).cardTheme.color,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: !reminder.isIntervalMode
                                ? Theme.of(context).colorScheme.primary
                                : Colors.grey.withValues(alpha: 0.2),
                            width: !reminder.isIntervalMode ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.schedule,
                              color: !reminder.isIntervalMode
                                  ? Theme.of(context).colorScheme.primary
                                  : Colors.grey,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Fixed Time',
                              style: TextStyle(
                                fontWeight: !reminder.isIntervalMode
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: !reminder.isIntervalMode
                                    ? Theme.of(context).colorScheme.primary
                                    : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Interval settings
              if (reminder.isIntervalMode) ...[
                Text(
                  'Reminder every',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                GlassCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      Slider(
                        value: reminder.intervalMinutes.toDouble(),
                        min: 15,
                        max: 180,
                        divisions: 11,
                        label: '${reminder.intervalMinutes} min',
                        onChanged: (val) {
                          ref
                              .read(reminderProvider.notifier)
                              .updateReminder(
                                reminder.copyWith(intervalMinutes: val.toInt()),
                              );
                        },
                      ),
                      Text(
                        '${reminder.intervalMinutes} minutes',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reminder.intervalMinutes >= 60
                            ? '${(reminder.intervalMinutes / 60).toStringAsFixed(1)} hours'
                            : '${reminder.intervalMinutes} minutes',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(
                            context,
                          ).textTheme.bodySmall?.color?.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                Text(
                  'Fixed Times',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                ...reminder.fixedTimes.asMap().entries.map((entry) {
                  return GlassCard(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time, size: 20),
                        const SizedBox(width: 12),
                        Text(
                          entry.value,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.edit, size: 20),
                          onPressed: () async {
                            final parts = entry.value.split(':');
                            final time = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay(
                                hour: int.parse(parts[0]),
                                minute: int.parse(parts[1]),
                              ),
                            );
                            if (time != null) {
                              final newTimes = List<String>.from(
                                reminder.fixedTimes,
                              );
                              newTimes[entry.key] =
                                  '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
                              ref
                                  .read(reminderProvider.notifier)
                                  .updateReminder(
                                    reminder.copyWith(fixedTimes: newTimes),
                                  );
                            }
                          },
                        ),
                      ],
                    ),
                  );
                }),
              ],

              const SizedBox(height: 24),

              // Additional settings
              Text(
                'Options',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              GlassCard(
                margin: EdgeInsets.zero,
                padding: const EdgeInsets.all(4),
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Sound'),
                      secondary: const Icon(Icons.volume_up),
                      value: reminder.soundEnabled,
                      onChanged: (val) {
                        ref
                            .read(reminderProvider.notifier)
                            .updateReminder(
                              reminder.copyWith(soundEnabled: val),
                            );
                      },
                    ),
                    const Divider(height: 1, indent: 56),
                    SwitchListTile(
                      title: const Text('Vibration'),
                      secondary: const Icon(Icons.vibration),
                      value: reminder.vibrationEnabled,
                      onChanged: (val) {
                        ref
                            .read(reminderProvider.notifier)
                            .updateReminder(
                              reminder.copyWith(vibrationEnabled: val),
                            );
                      },
                    ),
                    const Divider(height: 1, indent: 56),
                    SwitchListTile(
                      title: const Text('Do Not Disturb'),
                      subtitle: Text(
                        '${reminder.dndStartTime} – ${reminder.dndEndTime}',
                      ),
                      secondary: const Icon(Icons.do_not_disturb),
                      value: reminder.dndEnabled,
                      onChanged: (val) {
                        ref
                            .read(reminderProvider.notifier)
                            .updateReminder(reminder.copyWith(dndEnabled: val));
                      },
                    ),
                    if (reminder.dndEnabled) ...[
                      const Divider(height: 1, indent: 56),
                      ListTile(
                        leading: const SizedBox(width: 24),
                        title: const Text('Start Time'),
                        subtitle: const Text('Silence notifications from'),
                        trailing: TextButton(
                          onPressed: () async {
                            final parts = reminder.dndStartTime.split(':');
                            final time = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay(
                                hour: int.parse(parts[0]),
                                minute: int.parse(parts[1]),
                              ),
                              helpText: 'DND START TIME',
                            );
                            if (time != null) {
                              final timeStr =
                                  '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
                              ref
                                  .read(reminderProvider.notifier)
                                  .updateReminder(
                                    reminder.copyWith(dndStartTime: timeStr),
                                  );
                            }
                          },
                          child: Text(
                            reminder.dndStartTime,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                      const Divider(height: 1, indent: 56),
                      ListTile(
                        leading: const SizedBox(width: 24),
                        title: const Text('End Time'),
                        subtitle: const Text('Resume notifications at'),
                        trailing: TextButton(
                          onPressed: () async {
                            final parts = reminder.dndEndTime.split(':');
                            final time = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay(
                                hour: int.parse(parts[0]),
                                minute: int.parse(parts[1]),
                              ),
                              helpText: 'DND END TIME',
                            );
                            if (time != null) {
                              final timeStr =
                                  '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
                              ref
                                  .read(reminderProvider.notifier)
                                  .updateReminder(
                                    reminder.copyWith(dndEndTime: timeStr),
                                  );
                            }
                          },
                          child: Text(
                            reminder.dndEndTime,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                    const Divider(height: 1, indent: 56),
                    ListTile(
                      leading: const Icon(Icons.snooze),
                      title: const Text('Snooze Duration'),
                      subtitle: Text(
                        '${reminder.snoozeDurationMinutes} minutes',
                      ),
                      trailing: DropdownButton<int>(
                        value: reminder.snoozeDurationMinutes,
                        underline: const SizedBox.shrink(),
                        items: [5, 10, 15, 20, 30].map((val) {
                          return DropdownMenuItem(
                            value: val,
                            child: Text('$val min'),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            ref
                                .read(reminderProvider.notifier)
                                .updateReminder(
                                  reminder.copyWith(snoozeDurationMinutes: val),
                                );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
