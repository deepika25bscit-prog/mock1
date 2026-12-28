import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/language_engine.dart';
import '../utils/learning_data.dart';

class TopicPracticeScreen extends StatefulWidget {
  const TopicPracticeScreen({super.key});

  @override
  State<TopicPracticeScreen> createState() => _TopicPracticeScreenState();
}

class _TopicPracticeScreenState extends State<TopicPracticeScreen> {
  PracticeTopic? _selected;
  final _draftCtrl = TextEditingController();
  WritingFeedback? _feedback;
  bool _showSample = false;

  @override
  void dispose() {
    _draftCtrl.dispose();
    super.dispose();
  }

  void _openTopic(PracticeTopic topic) {
    final existing = context.read<ProgressProvider>().topicDrafts[topic.id] ?? '';
    setState(() {
      _selected = topic;
      _draftCtrl.text = existing;
      _feedback = null;
      _showSample = false;
    });
  }

  Future<void> _saveAndEvaluate() async {
    if (_selected == null) return;
    FocusScope.of(context).unfocus();
    final text = _draftCtrl.text.trim();
    if (text.isEmpty) {
      showAppSnack(context, 'Write a few sentences first before saving.', isError: true);
      return;
    }

    final res = LanguageEngine.evaluateWriting(
      text: text,
      minWords: 12,
      keywords: _selected!.keywords,
    );
    setState(() => _feedback = res);

    await context.read<ProgressProvider>().saveTopicDraft(
          _selected!.id,
          text,
          _selected!.title,
        );
    if (mounted) {
      showAppSnack(context, 'Draft saved for "${_selected!.title}"!');
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();

    if (_selected == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Topic-Based Practice')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Select a topic to write sentences and short paragraphs. Your drafts are saved automatically.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: LearningData.practiceTopics.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.08,
              ),
              itemBuilder: (context, idx) {
                final topic = LearningData.practiceTopics[idx];
                final hasDraft = (progress.topicDrafts[topic.id] ?? '').isNotEmpty;
                return AppCard(
                  onTap: () => _openTopic(topic),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconBox(icon: topic.icon, color: topic.color, size: 42),
                          if (hasDraft)
                            const StatusBadge(label: 'Saved', color: AppColors.success),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(topic.title, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 2),
                          Text(
                            hasDraft ? 'Tap to edit draft' : 'Tap to start writing',
                            style: TextStyle(fontSize: 12, color: AppTheme.mutedText(context)),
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

    final topic = _selected!;
    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title),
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
              color: AppTheme.subtleBg(context, topic.color),
              border: BorderSide(color: topic.color.withValues(alpha: 0.35)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Writing Guide', style: TextStyle(fontWeight: FontWeight.w800, color: topic.color)),
                  const SizedBox(height: 6),
                  Text(topic.guidance, style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const SectionHeader(title: 'Sentence Starters'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: topic.starters
                  .map(
                    (s) => ActionChip(
                      label: Text(s, style: const TextStyle(fontSize: 12.5)),
                      onPressed: () {
                        final clean = s.replaceAll('...', ' ');
                        final prefix = _draftCtrl.text.isEmpty || _draftCtrl.text.endsWith(' ') ? '' : ' ';
                        _draftCtrl.text = '${_draftCtrl.text}$prefix$clean';
                        _draftCtrl.selection = TextSelection.fromPosition(
                          TextPosition(offset: _draftCtrl.text.length),
                        );
                      },
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 14),
            const SectionHeader(title: 'Helpful Keywords'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: topic.keywords.map((k) => StatusBadge(label: k, color: topic.color)).toList(),
            ),
            const SizedBox(height: 16),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your Paragraph', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _draftCtrl,
                    minLines: 5,
                    maxLines: 9,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      hintText: 'Write 3–5 sentences about this topic...',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Words: ${_draftCtrl.text.trim().isEmpty ? 0 : _draftCtrl.text.trim().split(RegExp(r'\s+')).length}',
                    style: TextStyle(fontSize: 12, color: AppTheme.mutedText(context), fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          label: 'Save & Review',
                          icon: Icons.save_rounded,
                          color: topic.color,
                          onPressed: _saveAndEvaluate,
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.outlined(
                        tooltip: 'Sample Paragraph',
                        icon: const Icon(Icons.auto_stories_outlined),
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
                      _feedback!.message,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: _feedback!.ok ? AppColors.success : AppColors.warning,
                      ),
                    ),
                    ..._feedback!.tips.map(
                      (t) => Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text('• $t', style: Theme.of(context).textTheme.bodyMedium),
                      ),
                    ),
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
                    StatusBadge(label: 'Sample Paragraph', color: topic.color),
                    const SizedBox(height: 8),
                    Text(topic.sample, style: Theme.of(context).textTheme.bodyLarge),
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
