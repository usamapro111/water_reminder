import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_card.dart';
import '../reminders/reminder_settings_screen.dart';
import '../backup/backup_screen.dart';
import '../about/about_screen.dart';

import '../profile_setup/profile_setup_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Text(
                'Settings',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Appearance Section
            _SectionHeader(title: 'Appearance'),
            GlassCard(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              padding: const EdgeInsets.all(4),
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.dark_mode,
                    title: 'Theme Mode',
                    subtitle: [
                      'System',
                      'Light',
                      'Dark',
                    ][settings.themeModeIndex],
                    iconColor: Colors.indigo,
                    onTap: () => _showThemeModeDialog(
                      context,
                      ref,
                      settings.themeModeIndex,
                    ),
                  ),
                  const Divider(height: 1, indent: 56),
                  _SettingsTile(
                    icon: Icons.palette,
                    title: 'Color Theme',
                    subtitle: [
                      'Blue',
                      'Green',
                      'Purple',
                    ][settings.themeColorIndex],
                    iconColor: [
                      AppColors.themeBlue,
                      AppColors.themeGreen,
                      AppColors.themePurple,
                    ][settings.themeColorIndex],
                    onTap: () => _showThemeColorDialog(
                      context,
                      ref,
                      settings.themeColorIndex,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Units Section
            _SectionHeader(title: 'Preferences'),
            GlassCard(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              padding: const EdgeInsets.all(4),
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.straighten,
                    title: 'Units',
                    subtitle: settings.useOz
                        ? 'oz (Ounces)'
                        : 'ml (Milliliters)',
                    iconColor: AppColors.primaryBlue,
                    trailing: Switch(
                      value: settings.useOz,
                      onChanged: (val) =>
                          ref.read(settingsProvider.notifier).setUseOz(val),
                    ),
                  ),
                  const Divider(height: 1, indent: 56),
                  _SettingsTile(
                    icon: Icons.person,
                    title: 'Edit Profile',
                    subtitle: 'Update your details and daily goal',
                    iconColor: AppColors.accentTeal,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ProfileSetupScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Notifications Section
            _SectionHeader(title: 'Notifications'),
            GlassCard(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              padding: const EdgeInsets.all(4),
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.notifications,
                    title: 'Reminder Settings',
                    subtitle: 'Customize your reminders',
                    iconColor: Colors.orange,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ReminderSettingsScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Data Section
            _SectionHeader(title: 'Data'),
            GlassCard(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              padding: const EdgeInsets.all(4),
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.backup,
                    title: 'Backup & Restore',
                    subtitle: 'Manage your data backups',
                    iconColor: AppColors.success,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const BackupScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),


            const SizedBox(height: 16),

            // About Section
            _SectionHeader(title: 'About'),
            GlassCard(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              padding: const EdgeInsets.all(4),
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.info,
                    title: 'About & Support',
                    subtitle: 'App info, privacy & terms',
                    iconColor: Colors.blueGrey,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const AboutScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  void _showThemeModeDialog(BuildContext context, WidgetRef ref, int current) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Theme Mode'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ThemeOption(
              title: 'System',
              index: 0,
              current: current,
              icon: Icons.settings_suggest,
              onTap: () {
                ref.read(settingsProvider.notifier).setThemeMode(0);
                Navigator.pop(context);
              },
            ),
            _ThemeOption(
              title: 'Light',
              index: 1,
              current: current,
              icon: Icons.light_mode,
              onTap: () {
                ref.read(settingsProvider.notifier).setThemeMode(1);
                Navigator.pop(context);
              },
            ),
            _ThemeOption(
              title: 'Dark',
              index: 2,
              current: current,
              icon: Icons.dark_mode,
              onTap: () {
                ref.read(settingsProvider.notifier).setThemeMode(2);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showThemeColorDialog(BuildContext context, WidgetRef ref, int current) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Color Theme'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _ColorOption(
              color: AppColors.themeBlue,
              index: 0,
              current: current,
              label: 'Blue',
              onTap: () {
                ref.read(settingsProvider.notifier).setThemeColor(0);
                Navigator.pop(context);
              },
            ),
            _ColorOption(
              color: AppColors.themeGreen,
              index: 1,
              current: current,
              label: 'Green',
              onTap: () {
                ref.read(settingsProvider.notifier).setThemeColor(1);
                Navigator.pop(context);
              },
            ),
            _ColorOption(
              color: AppColors.themePurple,
              index: 2,
              current: current,
              label: 'Purple',
              onTap: () {
                ref.read(settingsProvider.notifier).setThemeColor(2);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(
            context,
          ).textTheme.labelLarge?.color?.withValues(alpha: 0.5),
          letterSpacing: 1,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final VoidCallback? onTap;
  final Widget? trailing;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Theme.of(
            context,
          ).textTheme.bodySmall?.color?.withValues(alpha: 0.6),
        ),
      ),
      trailing:
          trailing ??
          (onTap != null
              ? const Icon(Icons.arrow_forward_ios, size: 16)
              : null),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final String title;
  final int index;
  final int current;
  final IconData icon;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.title,
    required this.index,
    required this.current,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: index == current
          ? const Icon(Icons.check, color: AppColors.success)
          : null,
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

class _ColorOption extends StatelessWidget {
  final Color color;
  final int index;
  final int current;
  final String label;
  final VoidCallback onTap;

  const _ColorOption({
    required this.color,
    required this.index,
    required this.current,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = index == current;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 3,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.4),
                        blurRadius: 12,
                      ),
                    ]
                  : null,
            ),
            child: isSelected
                ? const Icon(Icons.check, color: Colors.white)
                : null,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
