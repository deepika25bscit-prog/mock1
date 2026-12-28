import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/language_engine.dart';
import '../utils/learning_data.dart';

class EverydayCommScreen extends StatefulWidget {
  const EverydayCommScreen({super.key});

  @override
  State<EverydayCommScreen> createState() => _EverydayCommScreenState();
}

class _EverydayCommScreenState extends State<EverydayCommScreen> {
  EverydaySituation? _selected;
  final _responseCtrl = TextEditingController();
  WritingFeedback? _feedback;
  bool _showSample = false;

  @override
  void dispose() {
    _responseCtrl.dispose();
    super.dispose();
  }

  void _openSituation(EverydaySituation sit) {
    setState(() {
      _selected = sit;
      _responseCtrl.clear();
      _feedback = null;
      _showSample = false;
    });
  }

  void _checkResponse() {
    if (_selected == null) return;
    FocusScope.of(context).unfocus();
    final res = LanguageEngine.evaluateWriting(
      text: _responseCtrl.text,
      minWords: 7,
      keywords: _selected!.keywords,
    );
    setState(() => _feedback = res);
    if (_responseCtrl.text.trim().isNotEmpty) {
      context.read<ProgressProvider>().recordExercise(
            module: 'Everyday Comm',
            title: _selected!.title,
            isCorrect: res.ok,
            topicKey: 'everyday-${_selected!.id}',
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_selected == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Everyday Communication')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Practice real-life English conversations with sample sentences, useful phrases, and writing prompts.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ...LearningData.everydaySituations.map(
              (sit) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AppCard(
                  onTap: () => _openSituation(sit),
                  child: Row(
                    children: [
                      IconBox(icon: sit.icon, color: sit.color, size: 48),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(sit.title, style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 3),
                            Text(sit.description, style: Theme.of(context).textTheme.bodyMedium),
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
      );
    }

    final sit = _selected!;
    return Scaffold(
      appBar: AppBar(
        title: Text(sit.title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => setState(() => _selected = null),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCard(
              color: AppTheme.subtleBg(context, sit.color),
              border: BorderSide(color: sit.color.withValues(alpha: 0.35)),
              child: Row(
                children: [
                  IconBox(icon: sit.icon, color: sit.color, size: 44),
                  const SizedBox(width: 12),
                  Expanded(child: Text(sit.description, style: Theme.of(context).textTheme.bodyLarge)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Sample Sentences'),
            const SizedBox(height: 8),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: sit.samples
                    .map(
                      (s) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.format_quote_rounded, size: 18, color: sit.color),
                            const SizedBox(width: 8),
                            Expanded(child: Text(s, style: Theme.of(context).textTheme.bodyLarge)),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Useful Phrases'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: sit.usefulPhrases
                  .map(
                    (p) => ActionChip(
                      label: Text(p),
                      onPressed: () {
                        final clean = p.replaceAll('...', ' ');
                        _responseCtrl.text = '${_responseCtrl.text}$clean';
                        _responseCtrl.selection = TextSelection.fromPosition(
                          TextPosition(offset: _responseCtrl.text.length),
                        );
                      },
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Your Turn to Write'),
            const SizedBox(height: 8),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(sit.practicePrompt, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _responseCtrl,
                    minLines: 3,
                    maxLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(hintText: 'Write your polite response here...'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          label: 'Check Response',
                          icon: Icons.send_rounded,
                          color: sit.color,
                          onPressed: _checkResponse,
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.outlined(
                        tooltip: 'Sample Answer',
                        icon: const Icon(Icons.lightbulb_outline_rounded),
                        onPressed: () => setState(() => _showSample = !_showSample),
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
                    Text(
                      '${_feedback!.message} (${_feedback!.wordCount} words)',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: _feedback!.ok ? AppColors.success : AppColors.warning,
                      ),
                    ),
                    if (_feedback!.tips.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      ..._feedback!.tips.map(
                        (t) => Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Text('• $t', style: Theme.of(context).textTheme.bodyMedium),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
            if (_showSample) ...[
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StatusBadge(label: 'Suggested Sample Response', color: sit.color),
                    const SizedBox(height: 8),
                    Text(sit.suggestedResponse, style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
