import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'home_screen.dart';
import 'practice_engine.dart';
import 'onboarding_flow.dart';
import 'words_list_screen.dart';
import 'profile_screen.dart';
import 'review_screen.dart';
import 'scenarios_catalog.dart';

// Providers
final selectedLangProvider = StateProvider<String>((ref) => "en");
final activeScenarioProvider = StateProvider<String>((ref) => "market");
final xpProvider = StateProvider<int>((ref) => 520);
final streakProvider = StateProvider<int>((ref) => 14);
final uiLangProvider = StateProvider<String>((ref) => "tr");

void main() {
  runApp(const ProviderScope(child: VoloApp()));
}

class VoloApp extends StatelessWidget {
  const VoloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VOLO',
      theme: ThemeData(
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      initialRoute: '/onboarding',
      routes: {
        '/onboarding': (context) => const WelcomeScreen(),
        '/home': (context) => const HomeScreen(),
        '/practice_intro': (context) => const PracticeIntroScreen(),
        '/practice_session': (context) => const PracticeSessionEngine(),
        '/practice_result': (context) => const PracticeResultScreen(),
        '/words': (context) => const WordsListScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/review': (context) => const ReviewScreen(),
        '/catalog': (context) => const ScenariosCatalogScreen(),
      },
    );
  }
}
