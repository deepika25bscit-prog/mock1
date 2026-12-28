import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/learning_data.dart';

class GrammarScreen extends StatefulWidget {
  const GrammarScreen({super.key});

  @override
  State<GrammarScreen> createState() => _GrammarScreenState();
}

class _GrammarScreenState extends State<GrammarScreen> {
  GrammarTopic? _selectedTopic;
  final Map<String, int> _answers = {};

  void _selectOption(McqQuestion q, int optionIndex) {
    if (_answers.containsKey(q.id)) return;
    setState(() => _answers[q.id] = optionIndex);
    final isCorrect = optionIndex == q.correctIndex;
    context.read<ProgressProvider>().recordExercise(
          module: 'Grammar',
          title: '${_selectedTopic?.title ?? 'Grammar'} check',
          isCorrect: isCorrect,
          topicKey: 'grammar-${_selectedTopic?.id ?? 'general'}',
        );
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();

    if (_selectedTopic == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Grammar Learning')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Explore all 8 essential grammar pillars with simple explanations, examples, and practice questions.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: LearningData.grammarTopics.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.08,
              ),
              itemBuilder: (context, idx) {
                final topic = LearningData.grammarTopics[idx];
                final done = progress.completedTopics.contains('grammar-${topic.id}');
                return AppCard(
                  onTap: () => setState(() => _selectedTopic = topic),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconBox(icon: topic.icon, color: topic.color, size: 42),
                          if (done)
                            const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 20),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(topic.title, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 2),
                          Text(
                            topic.subtitle,
                            style: TextStyle(fontSize: 12, color: AppTheme.mutedText(context)),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      );
    }

    final topic = _selectedTopic!;
    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => setState(() => _selectedTopic = null),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCard(
              color: AppTheme.subtleBg(context, topic.color),
              border: BorderSide(color: topic.color.withValues(alpha: 0.35)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconBox(icon: topic.icon, color: topic.color, size: 40),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'What are ${topic.title}?',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: topic.color),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(topic.explanation, style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Key Rules to Remember'),
            const SizedBox(height: 8),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: topic.rules
                    .map(
                      (r) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.check_circle_outline_rounded, size: 18, color: topic.color),
                            const SizedBox(width: 8),
                            Expanded(child: Text(r, style: Theme.of(context).textTheme.bodyLarge)),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Examples'),
            const SizedBox(height: 8),
            ...topic.examples.map(
              (ex) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AppCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ex.sentence,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      StatusBadge(label: 'Focus: ${ex.highlight}', color: topic.color),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const SectionHeader(title: 'Quick Practice Exercises'),
            const SizedBox(height: 8),
            ...topic.exercises.map((q) {
              final chosen = _answers[q.id];
              final answered = chosen != null;
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(q.question, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 10),
                      ...List.generate(q.options.length, (i) {
                        final isCorrectOpt = i == q.correctIndex;
                        final isChosen = i == chosen;
                        Color borderCol = AppTheme.borderColor(context);
                        Color? bgCol;
                        if (answered) {
                          if (isCorrectOpt) {
                            borderCol = AppColors.success;
                            bgCol = AppTheme.subtleBg(context, AppColors.success);
                          } else if (isChosen) {
                            borderCol = AppColors.error;
                            bgCol = AppTheme.subtleBg(context, AppColors.error);
                          }
                        }
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            onTap: () => _selectOption(q, i),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                color: bgCol ?? Theme.of(context).cardTheme.color,
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                border: Border.all(color: borderCol, width: 1.2),
                              ),
                              child: Row(
                                children: [
                                  Expanded(child: Text(q.options[i], style: const TextStyle(fontWeight: FontWeight.w600))),
                                  if (answered && isCorrectOpt)
                                    const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 19),
                                  if (answered && isChosen && !isCorrectOpt)
                                    const Icon(Icons.cancel_rounded, color: AppColors.error, size: 19),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      if (answered) ...[
                        const SizedBox(height: 4),
                        Text(
                          q.explanation,
                          style: TextStyle(
                            fontSize: 13,
                            color: chosen == q.correctIndex ? AppColors.success : AppColors.warning,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
