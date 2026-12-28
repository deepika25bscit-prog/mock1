import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/language_engine.dart';
import '../utils/learning_data.dart';

class GrammarCorrectionScreen extends StatefulWidget {
  const GrammarCorrectionScreen({super.key});

  @override
  State<GrammarCorrectionScreen> createState() => _GrammarCorrectionScreenState();
}

class _GrammarCorrectionScreenState extends State<GrammarCorrectionScreen> {
  final _ctrl = TextEditingController();
  GrammarAnalysis? _result;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _check() {
    FocusScope.of(context).unfocus();
    final text = _ctrl.text.trim();
    if (text.isEmpty) {
      showAppSnack(context, 'Enter a sentence to check grammar.', isError: true);
      return;
    }
    final analysis = LanguageEngine.analyzeGrammar(text);
    setState(() => _result = analysis);
    context.read<ProgressProvider>().recordExercise(
          module: 'Grammar Correction',
          title: analysis.isPerfect ? 'Clean sentence checked' : 'Fixed ${analysis.issues.length} issue(s)',
          isCorrect: analysis.isPerfect,
          topicKey: 'grammar-correction',
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grammar Correction')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Enter a Sentence', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    'We highlight likely errors, show the corrected version, and explain each fix simply.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _ctrl,
                    minLines: 3,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      hintText: 'e.g. she go to college everyday and dont like waking up early',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          label: 'Check Grammar',
                          icon: Icons.spellcheck_rounded,
                          color: AppColors.error,
                          onPressed: _check,
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.outlined(
                        tooltip: 'Clear',
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () => setState(() {
                          _ctrl.clear();
                          _result = null;
                        }),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (_result != null) ...[
              const SizedBox(height: 16),
              AppCard(
                color: AppTheme.subtleBg(
                  context,
                  _result!.isPerfect ? AppColors.success : AppColors.error,
                ),
                border: BorderSide(
                  color: _result!.isPerfect ? AppColors.success : AppColors.error,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _result!.isPerfect ? Icons.verified_rounded : Icons.warning_amber_rounded,
                          color: _result!.isPerfect ? AppColors.success : AppColors.error,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _result!.isPerfect
                              ? 'Looks Great — No Errors Found!'
                              : '${_result!.issues.length} Issue${_result!.issues.length == 1 ? '' : 's'} Found',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            color: _result!.isPerfect ? AppColors.success : AppColors.error,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('Highlighted Original', style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 4,
                      runSpacing: 6,
                      children: _result!.original.split(RegExp(r'\s+')).map((word) {
                        final clean = word.replaceAll(RegExp(r'[^a-zA-Z0-9\x27]'), '').toLowerCase();
                        final flagged = _result!.errorWords.contains(clean);
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(
                            color: flagged
                                ? AppColors.error.withValues(alpha: 0.2)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(6),
                            border: flagged ? Border.all(color: AppColors.error.withValues(alpha: 0.6)) : null,
                          ),
                          child: Text(
                            word,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: flagged ? FontWeight.w800 : FontWeight.w500,
                              color: flagged ? AppColors.error : Theme.of(context).textTheme.bodyLarge?.color,
                              decoration: flagged ? TextDecoration.underline : null,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    Text('Corrected Sentence', style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 6),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardTheme.color,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(color: AppColors.success),
                      ),
                      child: Text(
                        _result!.corrected,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.success,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (_result!.issues.isNotEmpty) ...[
                const SizedBox(height: 16),
                const SectionHeader(title: 'Explanations'),
                const SizedBox(height: 8),
                ..._result!.issues.map(
                  (issue) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AppCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StatusBadge(label: issue.category, color: AppColors.error),
                          const SizedBox(height: 6),
                          Text(issue.explanation, style: Theme.of(context).textTheme.bodyLarge),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
            const SizedBox(height: 18),
            const SectionHeader(
              title: 'Try Sample Sentences',
              subtitle: 'Tap any example to test instant correction',
            ),
            const SizedBox(height: 8),
            ...LearningData.grammarCorrectionSamples.map(
              (s) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  padding: const EdgeInsets.all(12),
                  onTap: () {
                    _ctrl.text = s;
                    _check();
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.play_arrow_rounded, color: AppColors.error, size: 20),
                      const SizedBox(width: 8),
                      Expanded(child: Text(s, style: Theme.of(context).textTheme.bodyMedium)),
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
