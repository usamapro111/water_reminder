import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_card.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About & Support')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            // App icon
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryBlue.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Icon(
                Icons.water_drop,
                size: 50,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              AppConstants.appName,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              AppConstants.appTagline,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(
                  context,
                ).textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Version ${AppConstants.appVersion}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(
                  context,
                ).textTheme.bodySmall?.color?.withValues(alpha: 0.4),
              ),
            ),

            const SizedBox(height: 32),

            // Support options
            GlassCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(4),
              child: Column(
                children: [
                  _AboutTile(
                    icon: Icons.star,
                    title: 'Rate App',
                    subtitle: 'Love the app? Give us 5 stars!',
                    iconColor: Colors.amber,
                    onTap: () {},
                  ),
                  const Divider(height: 1, indent: 56),
                  _AboutTile(
                    icon: Icons.feedback,
                    title: 'Send Feedback',
                    subtitle: 'Help us improve the app',
                    iconColor: AppColors.primaryBlue,
                    onTap: () {},
                  ),
                  const Divider(height: 1, indent: 56),
                  _AboutTile(
                    icon: Icons.share,
                    title: 'Share App',
                    subtitle: 'Share with friends and family',
                    iconColor: AppColors.success,
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Legal
            GlassCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(4),
              child: Column(
                children: [
                  _AboutTile(
                    icon: Icons.privacy_tip,
                    title: 'Privacy Policy',
                    subtitle: 'How we handle your data',
                    iconColor: Colors.teal,
                    onTap: () => _showLegalDialog(
                      context,
                      'Privacy Policy',
                      'Your privacy is important to us. All data is stored locally on your device. We do not collect, store, or share any personal information. Your hydration data never leaves your device unless you explicitly create a backup.',
                    ),
                  ),
                  const Divider(height: 1, indent: 56),
                  _AboutTile(
                    icon: Icons.description,
                    title: 'Terms & Conditions',
                    subtitle: 'Usage terms and conditions',
                    iconColor: Colors.blueGrey,
                    onTap: () => _showLegalDialog(
                      context,
                      'Terms & Conditions',
                      'By using Water Reminder, you agree to use it as a hydration tracking tool. This app is not a medical device and should not be used as a substitute for professional medical advice. Always consult your healthcare provider for personalized hydration recommendations.',
                    ),
                  ),
                  const Divider(height: 1, indent: 56),
                  _AboutTile(
                    icon: Icons.gavel,
                    title: 'Licenses',
                    subtitle: 'Open source licenses',
                    iconColor: Colors.deepPurple,
                    onTap: () => showLicensePage(
                      context: context,
                      applicationName: AppConstants.appName,
                      applicationVersion: AppConstants.appVersion,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Footer
            Text(
              'Made with 💙 for your health',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(
                  context,
                ).textTheme.bodySmall?.color?.withValues(alpha: 0.4),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _showLegalDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: Text(content, style: const TextStyle(height: 1.6)),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _AboutTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final VoidCallback onTap;

  const _AboutTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.onTap,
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
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
