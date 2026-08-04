import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

import 'core/theme/app_theme.dart';

import 'providers/language_provider.dart';

import 'l10n/app_localizations.dart';

import 'screens/splash_screen.dart';
import 'screens/main_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/tasks_screen.dart';
import 'screens/rewards_screen.dart';
import 'screens/history_screen.dart';
import 'screens/profile_screen.dart';

import 'utils/achievement_listener.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => LanguageProvider(),
      child: const RewardHub(),
    ),
  );
}

class RewardHub extends StatelessWidget {
  const RewardHub({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'RewardHub',

      theme: AppTheme.lightTheme,

      locale: languageProvider.locale,

      supportedLocales: AppLocalizations.supportedLocales,

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      home: const AchievementListener(
        child: SplashScreen(),
      ),

      routes: {
        '/main': (context) => const AchievementListener(
              child: MainScreen(),
            ),
        '/dashboard': (context) => const DashboardScreen(),
        '/tasks': (context) => const TasksScreen(),
        '/rewards': (context) => const RewardsScreen(),
        '/history': (context) => const HistoryScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}