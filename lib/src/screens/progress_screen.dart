import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends StatelessWidget {
  final bool embedded;
  const ProgressScreen({super.key, this.embedded = false});

  String _formatDate(String iso) {
    try {
      return DateFormat('d MMM, h:mm a').format(DateTime.parse(iso));
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ProgressProvider>();

    final body = SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (embedded) ...[
            Text('My Progress', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text('Track your completed exercises, quiz scores, and history.',
                style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 14),
          ],

          // Progress banner
          AppCard(
            color: AppTheme.subtleBg(context, AppColors.primary),
            border: BorderSide(color: AppColors.primary.withValues(alpha: 0.35)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Learning Completion',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primary)),
                    Text('${p.overallProgressPercent}%',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.primary)),
                  ],
                ),
                const SizedBox(height: 8),
                RoundedProgressBar(value: p.overallProgressPercent / 100, height: 12),
                const SizedBox(height: 8),
                Text(
                  '${p.completedTopics.length} topics explored · ${p.currentStreak} day streak · ${p.favoriteWords.length} saved words',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.35,
            children: [
              StatTile(
                label: 'Exercises Done',
                value: '${p.completedExercises}',
                icon: Icons.task_alt_rounded,
                color: AppColors.primary,
              ),
              StatTile(
                label: 'Accuracy Rate',
                value: '${p.accuracyPercent}%',
                icon: Icons.percent_rounded,
                color: AppColors.cyan,
              ),
              StatTile(
                label: 'Correct Answers',
                value: '${p.correctAnswers}',
                icon: Icons.check_circle_rounded,
                color: AppColors.success,
              ),
              StatTile(
                label: 'Incorrect Answers',
                value: '${p.incorrectAnswers}',
                icon: Icons.cancel_rounded,
                color: AppColors.error,
              ),
            ],
          ),
          const SizedBox(height: 20),

          const SectionHeader(title: 'Quiz Scores'),
          const SizedBox(height: 10),
          if (p.quizHistory.isEmpty)
            const EmptyStateCard(
              icon: Icons.quiz_outlined,
              title: 'No Quizzes Completed Yet',
              subtitle: 'Visit the Quiz Center to test your skills and track scores here.',
            )
          else
            ...p.quizHistory.take(5).map(
                  (q) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AppCard(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          IconBox(icon: Icons.emoji_events_rounded, color: AppColors.purple, size: 42),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${q.level} Quiz', style: Theme.of(context).textTheme.titleMedium),
                                Text(_formatDate(q.timestamp),
                                    style: TextStyle(fontSize: 12, color: AppTheme.mutedText(context))),
                              ],
                            ),
                          ),
                          StatusBadge(
                            label: '${q.score}/${q.total} (${q.percentage}%)',
                            color: q.percentage >= 70 ? AppColors.success : AppColors.warning,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

          const SizedBox(height: 20),
          SectionHeader(
            title: 'Recent Activity',
            trailing: p.history.isNotEmpty
                ? TextButton(
                    onPressed: () async {
                      final yes = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Clear History?'),
                          content: const Text('This resets your activity log, quiz scores, and counters.'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                            FilledButton(
                              style: FilledButton.styleFrom(backgroundColor: AppColors.error),
                              onPressed: () => Navigator.pop(ctx, true),
                              child: const Text('Clear'),
                            ),
                          ],
                        ),
                      );
                      if (yes == true) await p.clearHistory();
                    },
                    child: const Text('Clear', style: TextStyle(color: AppColors.error)),
                  )
                : null,
          ),
          const SizedBox(height: 10),
          if (p.history.isEmpty)
            const EmptyStateCard(
              icon: Icons.history_rounded,
              title: 'Your Learning Log Is Ready',
              subtitle: 'Complete any exercise, correction, or daily challenge to record it here.',
            )
          else
            ...p.history.take(20).map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: AppCard(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Icon(
                            item.isCorrect == false
                                ? Icons.error_outline_rounded
                                : Icons.check_circle_outline_rounded,
                            color: item.isCorrect == false ? AppColors.warning : AppColors.success,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14)),
                                Text(
                                  '${item.module} · ${_formatDate(item.timestamp)}',
                                  style: TextStyle(fontSize: 12, color: AppTheme.mutedText(context)),
                                ),
                              ],
                            ),
                          ),
                          if (item.score != null)
                            StatusBadge(label: '${item.score}%', color: AppColors.primary),
                        ],
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );

    if (embedded) return SafeArea(child: body);
    return Scaffold(
      appBar: AppBar(title: const Text('My Progress')),
      body: body,
    );
  }
}
