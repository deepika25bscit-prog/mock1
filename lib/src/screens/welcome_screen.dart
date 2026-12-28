import 'package:material_ui/material_ui.dart';
import '../components/common_widgets.dart';
import '../components/welcome_illustration.dart';
import '../theme/app_theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              Row(
                children: [
                  const SentoraLogoMark(size: 42),
                  const SizedBox(width: 12),
                  Text(
                    'SENTORA',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          letterSpacing: 1.5,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                ],
              ),
              const Spacer(),
              const WelcomeIllustration(),
              const SizedBox(height: 20),
              Text(
                'Sentora',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 34,
                      color: AppColors.primary,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Build Better Sentences,\nSpeak With Confidence',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Practice grammar, vocabulary, real-life conversations, quizzes, and daily challenges — all in one structured companion.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14.5),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Login',
                icon: Icons.login_rounded,
                onPressed: () => Navigator.of(context).pushNamed('/login'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pushNamed('/register'),
                icon: const Icon(Icons.person_add_alt_1_rounded, size: 19),
                label: const Text('Create an Account'),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
