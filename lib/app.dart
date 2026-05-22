import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'presentation/providers/providers.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/screens/onboarding/onboarding_screen.dart';
import 'presentation/screens/profile_setup/profile_setup_screen.dart';
import 'presentation/screens/home/home_screen.dart';

class WaterReminderApp extends ConsumerWidget {
  const WaterReminderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final themeColor = ref.watch(themeColorProvider);
    final settings = ref.watch(settingsProvider);

    // Determine initial route
    String initialRoute = '/splash';
    if (settings.onboardingCompleted) {
      if (settings.profileSetupCompleted) {
        initialRoute = '/home';
      } else {
        initialRoute = '/profile-setup';
      }
    }

    return MaterialApp(
      title: 'Water Reminder',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: AppTheme.lightTheme(primaryColor: themeColor),
      darkTheme: AppTheme.darkTheme(primaryColor: themeColor),
      initialRoute: initialRoute,
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/profile-setup': (context) => const ProfileSetupScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
