import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/language_engine.dart';
import '../utils/learning_data.dart';

class BasicFormationScreen extends StatefulWidget {
  const BasicFormationScreen({super.key});

  @override
  State<BasicFormationScreen> createState() => _BasicFormationScreenState();
}

class _BasicFormationScreenState extends State<BasicFormationScreen> {
  int _index = 0;
  final _inputCtrl = TextEditingController();
  SvoFeedback? _feedback;
  bool _showSuggested = false;

  @override
  void dispose() {
    _inputCtrl.dispose();
    super.dispose();
  }

  SvoExercise get _current => LearningData.svoExercises[_index];

  void _checkAnswer() {
    FocusScope.of(context).unfocus();
    final res = LanguageEngine.evaluateSVO(
      input: _inputCtrl.text,
      subjectKeywords: _current.subjectKeywords,
      verbKeywords: _current.verbKeywords,
      objectKeywords: _current.objectKeywords,
      suggestedAnswer: _current.suggestedAnswer,
    );
    setState(() {
      _feedback = res;
      _showSuggested = true;
    });
    if (_inputCtrl.text.trim().isNotEmpty) {
      context.read<ProgressProvider>().recordExercise(
            module: 'Basic Formation',
            title: _current.title,
            isCorrect: res.ok,
            score: res.score,
            topicKey: 'svo-${_current.id}',
          );
    }
  }

  void _selectExercise(int next) {
    setState(() {
      _index = next;
      _inputCtrl.clear();
      _feedback = null;
      _showSuggested = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ex = _current;
    return Scaffold(
      appBar: AppBar(title: const Text('Basic Sentence Formation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SVO Concept Card
            AppCard(
              color: AppTheme.subtleBg(context, AppColors.blue),
              border: BorderSide(color: AppColors.blue.withValues(alpha: 0.35)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'The SVO Golden Formula',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.blue),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Most clear English sentences follow the order Subject (who) + Verb (action) + Object (receiver).',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _SvoBlock(label: 'SUBJECT', value: ex.subject, color: AppColors.blue),
                      const SizedBox(width: 6),
                      const Text('+', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                      const SizedBox(width: 6),
                      _SvoBlock(label: 'VERB', value: ex.verb, color: AppColors.secondary),
                      const SizedBox(width: 6),
                      const Text('+', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                      const SizedBox(width: 6),
                      _SvoBlock(label: 'OBJECT', value: ex.object, color: AppColors.purple),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Exercise selector chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(LearningData.svoExercises.length, (i) {
                  final active = i == _index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('Ex ${i + 1}'),
                      selected: active,
                      showCheckmark: false,
                      selectedColor: AppColors.blue,
                      labelStyle: TextStyle(
                        color: active ? Colors.white : Theme.of(context).textTheme.bodyLarge?.color,
                        fontWeight: FontWeight.w700,
                      ),
                      onSelected: (_) => _selectExercise(i),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 14),

            // Active Exercise Card
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(ex.title, style: Theme.of(context).textTheme.titleLarge),
                      ),
                      StatusBadge(
                        label: '${_index + 1} / ${LearningData.svoExercises.length}',
                        color: AppColors.blue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(ex.prompt, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceAlt(context),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.lightbulb_outline_rounded, size: 17, color: AppColors.accent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(ex.hint, style: Theme.of(context).textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _inputCtrl,
                    minLines: 2,
                    maxLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      hintText: 'Type your Subject + Verb + Object sentence here...',
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          label: 'Check Answer',
                          icon: Icons.check_circle_outline_rounded,
                          color: AppColors.blue,
                          onPressed: _checkAnswer,
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton.outlined(
                        tooltip: 'Show suggestion',
                        icon: const Icon(Icons.visibility_outlined),
                        onPressed: () => setState(() => _showSuggested = !_showSuggested),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            if (_feedback != null) ...[
              const SizedBox(height: 14),
              AppCard(
                color: AppTheme.subtleBg(
                  context,
                  _feedback!.ok ? AppColors.success : AppColors.warning,
                ),
                border: BorderSide(color: _feedback!.ok ? AppColors.success : AppColors.warning),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _feedback!.ok ? Icons.verified_rounded : Icons.info_outline_rounded,
                          color: _feedback!.ok ? AppColors.success : AppColors.warning,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _feedback!.ok ? 'Great Sentence!' : 'Keep Practicing',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: _feedback!.ok ? AppColors.success : AppColors.warning,
                            ),
                          ),
                        ),
                        StatusBadge(
                          label: '${_feedback!.score}%',
                          color: _feedback!.ok ? AppColors.success : AppColors.warning,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(_feedback!.feedback, style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
            ],

            if (_showSuggested) ...[
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const StatusBadge(label: 'Suggested Correct Sentence', color: AppColors.secondary),
                    const SizedBox(height: 8),
                    Text(
                      ex.suggestedAnswer,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _index > 0 ? () => _selectExercise(_index - 1) : null,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _index < LearningData.svoExercises.length - 1
                        ? () => _selectExercise(_index + 1)
                        : () => _selectExercise(0),
                    child: Text(_index < LearningData.svoExercises.length - 1 ? 'Next Exercise' : 'Start Over'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SvoBlock extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SvoBlock({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: color.withValues(alpha: 0.45)),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: color, letterSpacing: 0.5),
            ),
            const SizedBox(height: 3),
            Text(
              value,
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
