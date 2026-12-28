import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/auth_provider.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';

class _NavTileData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String route;

  const _NavTileData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.route,
  });
}

class HomeScreen extends StatelessWidget {
  final ValueChanged<int>? onSwitchTab;
  const HomeScreen({super.key, this.onSwitchTab});

  static const List<_NavTileData> _mainCards = [
    _NavTileData(
      title: 'Sentence Builder',
      subtitle: 'SVO & structured writing',
      icon: Icons.auto_fix_high_rounded,
      color: AppColors.primary,
      route: '/sentence-builder',
    ),
    _NavTileData(
      title: 'Grammar Learning',
      subtitle: '8 essential topics',
      icon: Icons.menu_book_rounded,
      color: AppColors.purple,
      route: '/grammar',
    ),
    _NavTileData(
      title: 'Vocabulary',
      subtitle: 'Words, synonyms & favorites',
      icon: Icons.auto_stories_rounded,
      color: AppColors.warning,
      route: '/vocabulary',
    ),
    _NavTileData(
      title: 'Topic Practice',
      subtitle: 'Guided paragraphs',
      icon: Icons.edit_note_rounded,
      color: AppColors.pink,
      route: '/topic-practice',
    ),
    _NavTileData(
      title: 'Daily Challenge',
      subtitle: 'Vocab, grammar & build',
      icon: Icons.local_fire_department_rounded,
      color: AppColors.orange,
      route: '/daily-challenge',
    ),
    _NavTileData(
      title: 'My Progress',
      subtitle: 'Stats & history',
      icon: Icons.insights_rounded,
      color: AppColors.cyan,
      route: '/progress',
    ),
  ];

  static const List<_NavTileData> _quickTools = [
    _NavTileData(
      title: 'Rearrange',
      subtitle: 'Jumbled puzzles',
      icon: Icons.shuffle_rounded,
      color: AppColors.sky,
      route: '/rearrangement',
    ),
    _NavTileData(
      title: 'Grammar Check',
      subtitle: 'Spot & fix errors',
      icon: Icons.spellcheck_rounded,
      color: AppColors.error,
      route: '/grammar-correction',
    ),
    _NavTileData(
      title: 'Improve Style',
      subtitle: 'Better vocabulary',
      icon: Icons.trending_up_rounded,
      color: AppColors.success,
      route: '/sentence-improvement',
    ),
    _NavTileData(
      title: 'Quiz Center',
      subtitle: '3 difficulty levels',
      icon: Icons.quiz_rounded,
      color: Color(0xFF9333EA),
      route: '/quiz',
    ),
  ];

  Future<void> _confirmLogout(BuildContext context) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out of Sentora? Your progress stays saved.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
    if (yes == true && context.mounted) {
      final auth = context.read<AuthProvider>();
      final progress = context.read<ProgressProvider>();
      final nav = Navigator.of(context);
      await auth.logout();
      await progress.loadForUser(null);
      nav.pushNamedAndRemoveUntil('/welcome', (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final progress = context.watch<ProgressProvider>();
    final name = auth.user?.name.split(' ').first ?? 'Learner';
    final todayFormatted = DateFormat('EEEE, d MMMM yyyy').format(DateTime.now());

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top bar with Profile icon and Logout option
            Row(
              children: [
                GestureDetector(
                  onTap: () => onSwitchTab != null
                      ? onSwitchTab!(3)
                      : Navigator.of(context).pushNamed('/profile'),
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      (auth.user?.name ?? 'S').substring(0, 1).toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sentora',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                      Text(
                        todayFormatted,
                        style: TextStyle(fontSize: 12, color: AppTheme.mutedText(context)),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Profile',
                  icon: const Icon(Icons.account_circle_outlined),
                  onPressed: () => onSwitchTab != null
                      ? onSwitchTab!(3)
                      : Navigator.of(context).pushNamed('/profile'),
                ),
                IconButton(
                  tooltip: 'Logout',
                  icon: const Icon(Icons.logout_rounded, color: AppColors.error),
                  onPressed: () => _confirmLogout(context),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Hero greeting card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.heroGradient,
                borderRadius: BorderRadius.circular(AppRadius.xl),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.28),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Welcome back, $name!',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.local_fire_department_rounded, color: Color(0xFFFDE047), size: 16),
                            const SizedBox(width: 4),
                            Text(
                              '${progress.currentStreak}d',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Build Better Sentences, Speak With Confidence',
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 13.5),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Overall Progress',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontWeight: FontWeight.w600,
                          fontSize: 12.5,
                        ),
                      ),
                      Text(
                        '${progress.overallProgressPercent}%',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress.overallProgressPercent / 100,
                      minHeight: 8,
                      backgroundColor: Colors.white.withValues(alpha: 0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            const SectionHeader(
              title: 'Learning Modules',
              subtitle: 'Choose where to practice today',
            ),
            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _mainCards.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.15,
              ),
              itemBuilder: (context, idx) {
                final item = _mainCards[idx];
                return AppCard(
                  padding: const EdgeInsets.all(14),
                  onTap: () {
                    if (item.route == '/progress' && onSwitchTab != null) {
                      onSwitchTab!(2);
                    } else {
                      Navigator.of(context).pushNamed(item.route);
                    }
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconBox(icon: item.icon, color: item.color, size: 42),
                          Icon(Icons.arrow_forward_ios_rounded, size: 13, color: AppTheme.mutedText(context)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14.5),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.subtitle,
                            style: TextStyle(fontSize: 12, color: AppTheme.mutedText(context)),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 22),

            const SectionHeader(
              title: 'Interactive Practice Tools',
              subtitle: 'Hands-on exercises for accuracy & fluency',
            ),
            const SizedBox(height: 12),

            ..._quickTools.map(
              (tool) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AppCard(
                  padding: const EdgeInsets.all(14),
                  onTap: () => Navigator.of(context).pushNamed(tool.route),
                  child: Row(
                    children: [
                      IconBox(icon: tool.icon, color: tool.color, size: 44),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(tool.title, style: Theme.of(context).textTheme.titleMedium),
                            Text(tool.subtitle, style: Theme.of(context).textTheme.bodyMedium),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right_rounded, color: AppTheme.mutedText(context)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
