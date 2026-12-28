import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/language_engine.dart';
import '../utils/learning_data.dart';

class SentenceImprovementScreen extends StatefulWidget {
  const SentenceImprovementScreen({super.key});

  @override
  State<SentenceImprovementScreen> createState() => _SentenceImprovementScreenState();
}

class _SentenceImprovementScreenState extends State<SentenceImprovementScreen> {
  final _ctrl = TextEditingController();
  ImprovementResult? _result;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _improve() {
    FocusScope.of(context).unfocus();
    final text = _ctrl.text.trim();
    if (text.isEmpty) {
      showAppSnack(context, 'Enter a basic sentence to improve.', isError: true);
      return;
    }
    final res = LanguageEngine.improveSentence(text);
    setState(() => _result = res);
    context.read<ProgressProvider>().recordExercise(
          module: 'Sentence Improvement',
          title: 'Elevated sentence vocabulary',
          isCorrect: true,
          topicKey: 'sentence-improvement',
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sentence Improvement')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Upgrade Your Sentence', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    'Turn basic sentences into expressive, polished English with stronger vocabulary and structure.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _ctrl,
                    minLines: 2,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText: 'e.g. This book is very good and taught me a lot of things.',
                    ),
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: 'Improve Sentence',
                    icon: Icons.auto_awesome_rounded,
                    color: AppColors.success,
                    onPressed: _improve,
                  ),
                ],
              ),
            ),
            if (_result != null) ...[
              const SizedBox(height: 16),
              AppCard(
                color: AppTheme.subtleBg(context, AppColors.success),
                border: const BorderSide(color: AppColors.success),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const StatusBadge(label: 'Original', color: AppColors.warning),
                    const SizedBox(height: 6),
                    Text(_result!.original, style: Theme.of(context).textTheme.bodyLarge),
                    const Divider(height: 24),
                    const StatusBadge(label: 'Improved Version', color: AppColors.success),
                    const SizedBox(height: 6),
                    Text(
                      _result!.improved,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.success,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const SectionHeader(title: 'Why It Improved'),
              const SizedBox(height: 8),
              ..._result!.suggestions.map(
                (s) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AppCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StatusBadge(label: s.type, color: AppColors.primary),
                        const SizedBox(height: 6),
                        Text(s.tip, style: Theme.of(context).textTheme.bodyLarge),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const SectionHeader(title: 'Alternative Expressions'),
              const SizedBox(height: 8),
              ..._result!.alternatives.map(
                (alt) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AppCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.tips_and_updates_rounded, size: 18, color: AppColors.secondary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(alt, style: Theme.of(context).textTheme.bodyLarge)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            const SectionHeader(
              title: 'Before & After Library',
              subtitle: 'Tap an example to analyze it above',
            ),
            const SizedBox(height: 10),
            ...LearningData.improvementExamples.map(
              (ex) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AppCard(
                  onTap: () {
                    _ctrl.text = ex.basic;
                    _improve();
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Basic: ${ex.basic}', style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 6),
                      Text(
                        'Improved: ${ex.improved}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.success,
                          fontSize: 14.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(ex.explanation, style: TextStyle(fontSize: 12.5, color: AppTheme.mutedText(context))),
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
