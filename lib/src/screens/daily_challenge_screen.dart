import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/language_engine.dart';
import '../utils/learning_data.dart';

class DailyChallengeScreen extends StatefulWidget {
  const DailyChallengeScreen({super.key});

  @override
  State<DailyChallengeScreen> createState() => _DailyChallengeScreenState();
}

class _DailyChallengeScreenState extends State<DailyChallengeScreen> {
  final _builderCtrl = TextEditingController();
  int? _grammarChoice;
  SvoFeedback? _svoFeedback;

  @override
  void dispose() {
    _builderCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final today = DateTime.now();
    final bundle = LearningData.getDailyChallenge(today);
    final formattedDate = DateFormat('EEEE, d MMMM').format(today);

    final vocabDone = progress.isDailyTaskDone(bundle.dateKey, 'vocab');
    final grammarDone = progress.isDailyTaskDone(bundle.dateKey, 'grammar');
    final buildDone = progress.isDailyTaskDone(bundle.dateKey, 'build');
    final completedCount = [vocabDone, grammarDone, buildDone].where((x) => x).length;
    final allDone = completedCount == 3;

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Learning Challenge')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.warmGradient,
                borderRadius: BorderRadius.circular(AppRadius.xl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formattedDate,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontWeight: FontWeight.w600),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          '${progress.currentStreak} day streak',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    allDone ? 'Challenge Completed!' : '$completedCount of 3 Tasks Done',
                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: completedCount / 3,
                      minHeight: 8,
                      backgroundColor: Colors.white.withValues(alpha: 0.3),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Task 1: Vocabulary
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const StatusBadge(label: '1. Vocabulary Activity', color: AppColors.warning),
                      if (vocabDone)
                        const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 22),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(bundle.vocabWord.word, style: Theme.of(context).textTheme.headlineMedium),
                  Text(
                    '${bundle.vocabWord.pos} · ${bundle.vocabWord.phonetic}',
                    style: TextStyle(fontSize: 12.5, color: AppTheme.mutedText(context)),
                  ),
                  const SizedBox(height: 6),
                  Text(bundle.vocabWord.meaning, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 6),
                  Text(
                    'Example: "${bundle.vocabWord.example}"',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: vocabDone ? 'Completed' : 'Mark Word Learned',
                    icon: vocabDone ? Icons.check_rounded : Icons.bookmark_added_rounded,
                    color: vocabDone ? AppColors.success : AppColors.warning,
                    onPressed: vocabDone
                        ? null
                        : () => progress.completeDailyTask(
                              bundle.dateKey,
                              'vocab',
                              'Learned daily word: ${bundle.vocabWord.word}',
                            ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Task 2: Grammar Question
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const StatusBadge(label: '2. Grammar Question', color: AppColors.purple),
                      if (grammarDone)
                        const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 22),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(bundle.grammarQuestion.question, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  ...List.generate(bundle.grammarQuestion.options.length, (i) {
                    final chosen = _grammarChoice == i;
                    final correct = i == bundle.grammarQuestion.correctIndex;
                    final show = _grammarChoice != null || grammarDone;
                    Color border = AppTheme.borderColor(context);
                    Color? bg;
                    if (show && correct) {
                      border = AppColors.success;
                      bg = AppTheme.subtleBg(context, AppColors.success);
                    } else if (chosen && !correct) {
                      border = AppColors.error;
                      bg = AppTheme.subtleBg(context, AppColors.error);
                    }
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        onTap: () {
                          setState(() => _grammarChoice = i);
                          progress.completeDailyTask(
                            bundle.dateKey,
                            'grammar',
                            'Daily grammar question',
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: bg ?? Theme.of(context).cardTheme.color,
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            border: Border.all(color: border),
                          ),
                          child: Text(bundle.grammarQuestion.options[i],
                              style: const TextStyle(fontWeight: FontWeight.w600)),
                        ),
                      ),
                    );
                  }),
                  if (_grammarChoice != null || grammarDone)
                    Text(
                      bundle.grammarQuestion.explanation,
                      style: const TextStyle(color: AppColors.success, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Task 3: Sentence Building
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const StatusBadge(label: '3. Sentence Builder', color: AppColors.blue),
                      if (buildDone)
                        const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 22),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(bundle.builderExercise.prompt, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 6),
                  Text(bundle.builderExercise.hint, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _builderCtrl,
                    minLines: 2,
                    maxLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(hintText: 'Write your sentence for today...'),
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: buildDone ? 'Completed' : 'Submit Sentence',
                    icon: Icons.send_rounded,
                    color: buildDone ? AppColors.success : AppColors.blue,
                    onPressed: () {
                      final res = LanguageEngine.evaluateSVO(
                        input: _builderCtrl.text,
                        subjectKeywords: bundle.builderExercise.subjectKeywords,
                        verbKeywords: bundle.builderExercise.verbKeywords,
                        objectKeywords: bundle.builderExercise.objectKeywords,
                        suggestedAnswer: bundle.builderExercise.suggestedAnswer,
                      );
                      setState(() => _svoFeedback = res);
                      if (_builderCtrl.text.trim().isNotEmpty) {
                        progress.completeDailyTask(
                          bundle.dateKey,
                          'build',
                          'Daily sentence builder exercise',
                        );
                      }
                    },
                  ),
                  if (_svoFeedback != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _svoFeedback!.feedback,
                      style: TextStyle(
                        color: _svoFeedback!.ok ? AppColors.success : AppColors.warning,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Suggested: ${bundle.builderExercise.suggestedAnswer}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
