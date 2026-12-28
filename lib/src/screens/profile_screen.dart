import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/auth_provider.dart';
import '../context/progress_provider.dart';
import '../context/theme_provider.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  final bool embedded;
  const ProfileScreen({super.key, this.embedded = false});

  Future<void> _showEditDialog(BuildContext context, AppUser user) async {
    final nameCtrl = TextEditingController(text: user.name);
    final bioCtrl = TextEditingController(text: user.bio);

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: bioCtrl,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Learning Goal'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true && context.mounted) {
      await context.read<AuthProvider>().updateProfile(
            name: nameCtrl.text,
            bio: bioCtrl.text,
          );
      if (context.mounted) showAppSnack(context, 'Profile updated successfully!');
    }
    nameCtrl.dispose();
    bioCtrl.dispose();
  }

  Future<void> _logout(BuildContext context) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Log out from this device? Your saved profile and learning history stay safe.'),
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
    final themeProv = context.watch<ThemeProvider>();
    final user = auth.user;

    final body = SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (embedded) ...[
            Text('Profile & Settings', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 14),
          ],

          // User info card
          AppCard(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 38,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    (user?.name ?? 'S').substring(0, 1).toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800),
                  ),
                ),
                const SizedBox(height: 12),
                Text(user?.name ?? 'Sentora Learner', style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 2),
                Text(user?.email ?? '', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 8),
                Text(
                  user?.bio ?? 'Building stronger English sentences every day.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  onPressed: user == null ? null : () => _showEditDialog(context, user),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('Edit Profile'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Mini learning stats
          Row(
            children: [
              Expanded(
                child: _MiniStat(label: 'Exercises', value: '${progress.completedExercises}', color: AppColors.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MiniStat(label: 'Accuracy', value: '${progress.accuracyPercent}%', color: AppColors.success),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MiniStat(label: 'Streak', value: '${progress.currentStreak}d', color: AppColors.orange),
              ),
            ],
          ),
          const SizedBox(height: 20),

          const SectionHeader(title: 'Appearance'),
          const SizedBox(height: 8),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              secondary: IconBox(
                icon: themeProv.isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                color: AppColors.primary,
                size: 40,
              ),
              title: const Text('Dark Theme', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Switch between light and dark mode'),
              value: themeProv.isDarkMode,
              onChanged: (v) => themeProv.toggleDarkMode(v),
            ),
          ),
          const SizedBox(height: 20),

          const SectionHeader(title: 'Notification Preferences'),
          const SizedBox(height: 8),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Daily Practice Reminder', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('Scheduled at ${themeProv.reminderTime}'),
                  value: themeProv.dailyReminders,
                  onChanged: (v) => themeProv.updateNotifications(dailyReminders: v),
                ),
                const Divider(height: 1),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Reminder Time', style: TextStyle(fontWeight: FontWeight.w700)),
                  trailing: DropdownButton<String>(
                    value: themeProv.reminderTime,
                    underline: const SizedBox.shrink(),
                    items: const ['07:00 AM', '08:00 AM', '06:00 PM', '08:30 PM']
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        themeProv.updateNotifications(reminderTime: val);
                        showAppSnack(context, 'Reminder time saved: $val');
                      }
                    },
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Streak Alerts', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: const Text('Encourage daily consistency'),
                  value: themeProv.streakAlerts,
                  onChanged: (v) => themeProv.updateNotifications(streakAlerts: v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Quiz & Grammar Tips', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: const Text('Helpful bite-sized learning prompts'),
                  value: themeProv.quizTips,
                  onChanged: (v) => themeProv.updateNotifications(quizTips: v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          PrimaryButton(
            label: 'Log Out',
            icon: Icons.logout_rounded,
            color: AppColors.error,
            onPressed: () => _logout(context),
          ),
          const SizedBox(height: 14),
          Center(
            child: Text(
              'Sentora v1.0.0 · Build Better Sentences, Speak With Confidence',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: AppTheme.mutedText(context)),
            ),
          ),
        ],
      ),
    );

    if (embedded) return SafeArea(child: body);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: body,
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MiniStat({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Column(
        children: [
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: color)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.mutedText(context))),
        ],
      ),
    );
  }
}
