import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'src/context/auth_provider.dart';
import 'src/context/progress_provider.dart';
import 'src/context/theme_provider.dart';
import 'src/navigation/app_navigator.dart';
import 'src/screens/welcome_screen.dart';
import 'src/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()..loadPreferences()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
      ],
      child: const SentoraApp(),
    ),
  );
}

class SentoraApp extends StatefulWidget {
  const SentoraApp({super.key});

  @override
  State<SentoraApp> createState() => _SentoraAppState();
}

class _SentoraAppState extends State<SentoraApp> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      if (!mounted) return;
      final auth = context.read<AuthProvider>();
      final progress = context.read<ProgressProvider>();
      await auth.initialize();
      if (auth.isAuthenticated) {
        await progress.loadForUser(auth.user?.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProv = context.watch<ThemeProvider>();
    final auth = context.watch<AuthProvider>();

    return MaterialApp(
      title: 'Sentora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: themeProv.themeMode,
      routes: AppNavigator.routes(),
      home: !auth.isInitialized
          ? const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            )
          : auth.isAuthenticated
              ? const MainShell()
              : const WelcomeScreen(),
    );
  }
}
