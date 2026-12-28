import 'package:material_ui/material_ui.dart';
import '../screens/basic_formation_screen.dart';
import '../screens/daily_challenge_screen.dart';
import '../screens/everyday_comm_screen.dart';
import '../screens/grammar_correction_screen.dart';
import '../screens/grammar_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/progress_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/rearrangement_screen.dart';
import '../screens/register_screen.dart';
import '../screens/sentence_builder_screen.dart';
import '../screens/sentence_improvement_screen.dart';
import '../screens/topic_practice_screen.dart';
import '../screens/vocabulary_screen.dart';
import '../screens/welcome_screen.dart';
import '../theme/app_theme.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;

  void _switchTab(int index) => setState(() => _tab = index);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onSwitchTab: _switchTab),
      const SentenceBuilderScreen(embedded: true),
      const ProgressScreen(embedded: true),
      const ProfileScreen(embedded: true),
    ];

    return Scaffold(
      body: IndexedStack(index: _tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: _switchTab,
        backgroundColor: Theme.of(context).cardTheme.color,
        indicatorColor: AppTheme.subtleBg(context, AppColors.primary),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: AppColors.primary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_fix_high_outlined),
            selectedIcon: Icon(Icons.auto_fix_high_rounded, color: AppColors.primary),
            label: 'Builder',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded, color: AppColors.primary),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded, color: AppColors.primary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class AppNavigator {
  static Map<String, WidgetBuilder> routes() => {
        '/welcome': (_) => const WelcomeScreen(),
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/home': (_) => const MainShell(),
        '/sentence-builder': (_) => const SentenceBuilderScreen(),
        '/basic-formation': (_) => const BasicFormationScreen(),
        '/everyday-comm': (_) => const EverydayCommScreen(),
        '/grammar': (_) => const GrammarScreen(),
        '/vocabulary': (_) => const VocabularyScreen(),
        '/topic-practice': (_) => const TopicPracticeScreen(),
        '/rearrangement': (_) => const RearrangementScreen(),
        '/grammar-correction': (_) => const GrammarCorrectionScreen(),
        '/sentence-improvement': (_) => const SentenceImprovementScreen(),
        '/quiz': (_) => const QuizScreen(),
        '/daily-challenge': (_) => const DailyChallengeScreen(),
        '/progress': (_) => const ProgressScreen(),
        '/profile': (_) => const ProfileScreen(),
      };
}
