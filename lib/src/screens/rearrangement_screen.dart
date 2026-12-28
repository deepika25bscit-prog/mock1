import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/learning_data.dart';

class RearrangementScreen extends StatefulWidget {
  const RearrangementScreen({super.key});

  @override
  State<RearrangementScreen> createState() => _RearrangementScreenState();
}

class _RearrangementScreenState extends State<RearrangementScreen> {
  String _level = 'Easy';
  int _puzzleIndex = 0;
  List<int> _selectedIndices = [];
  bool? _isCorrect;
  bool _showHint = false;

  List<RearrangementPuzzle> get _puzzles =>
      LearningData.rearrangementPuzzles.where((p) => p.level == _level).toList();

  RearrangementPuzzle get _current => _puzzles[_puzzleIndex.clamp(0, _puzzles.length - 1)];

  void _changeLevel(String level) {
    setState(() {
      _level = level;
      _puzzleIndex = 0;
      _selectedIndices = [];
      _isCorrect = null;
      _showHint = false;
    });
  }

  void _checkAnswer() {
    if (_selectedIndices.isEmpty) return;
    final built = _selectedIndices.map((i) => _current.words[i]).join(' ').trim();
    final ok = built.toLowerCase() == _current.answer.toLowerCase();
    setState(() => _isCorrect = ok);
    context.read<ProgressProvider>().recordExercise(
          module: 'Rearrangement',
          title: '$_level puzzle #${_puzzleIndex + 1}',
          isCorrect: ok,
          topicKey: 'rearrange-${_current.id}',
        );
  }

  void _nextPuzzle() {
    setState(() {
      _puzzleIndex = (_puzzleIndex + 1) % _puzzles.length;
      _selectedIndices = [];
      _isCorrect = null;
      _showHint = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = _current;
    final assembledText = _selectedIndices.map((i) => p.words[i]).join(' ');

    return Scaffold(
      appBar: AppBar(title: const Text('Sentence Rearrangement')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FilterChipRow(
              items: const ['Easy', 'Medium', 'Hard'],
              selected: _level,
              activeColor: AppColors.sky,
              onSelected: _changeLevel,
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Puzzle ${_puzzleIndex + 1} of ${_puzzles.length}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                StatusBadge(label: _level, color: AppColors.sky),
              ],
            ),
            const SizedBox(height: 10),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tap the words in order to form a meaningful sentence:',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  // Assembled sentence box
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(minHeight: 82),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceAlt(context),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(
                        color: _isCorrect == null
                            ? AppTheme.borderColor(context)
                            : _isCorrect!
                                ? AppColors.success
                                : AppColors.error,
                        width: 1.5,
                      ),
                    ),
                    child: _selectedIndices.isEmpty
                        ? Center(
                            child: Text(
                              'Your sentence will appear here...',
                              style: TextStyle(color: AppTheme.mutedText(context)),
                            ),
                          )
                        : Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: List.generate(_selectedIndices.length, (pos) {
                              final wordIdx = _selectedIndices[pos];
                              return ActionChip(
                                label: Text(
                                  p.words[wordIdx],
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                                ),
                                backgroundColor: AppColors.sky,
                                onPressed: () => setState(() {
                                  _selectedIndices.removeAt(pos);
                                  _isCorrect = null;
                                }),
                              );
                            }),
                          ),
                  ),
                  const SizedBox(height: 16),
                  Text('Available Words', style: Theme.of(context).textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(p.words.length, (idx) {
                      final used = _selectedIndices.contains(idx);
                      return ActionChip(
                        label: Text(
                          p.words[idx],
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: used ? AppTheme.mutedText(context) : null,
                          ),
                        ),
                        backgroundColor: used ? AppTheme.surfaceAlt(context) : null,
                        onPressed: used
                            ? null
                            : () => setState(() {
                                  _selectedIndices.add(idx);
                                  _isCorrect = null;
                                }),
                      );
                    }),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          label: 'Check Sentence',
                          icon: Icons.check_rounded,
                          color: AppColors.sky,
                          onPressed: _selectedIndices.length == p.words.length ? _checkAnswer : null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.outlined(
                        tooltip: 'Reset',
                        icon: const Icon(Icons.refresh_rounded),
                        onPressed: () => setState(() {
                          _selectedIndices = [];
                          _isCorrect = null;
                        }),
                      ),
                      const SizedBox(width: 4),
                      IconButton.outlined(
                        tooltip: 'Hint',
                        icon: const Icon(Icons.lightbulb_outline_rounded),
                        onPressed: () => setState(() => _showHint = !_showHint),
                      ),
                    ],
                  ),
                  if (_showHint) ...[
                    const SizedBox(height: 10),
                    Text(
                      'Hint: ${p.hint}',
                      style: const TextStyle(color: AppColors.warning, fontWeight: FontWeight.w600),
                    ),
                  ],
                ],
              ),
            ),
            if (_isCorrect != null) ...[
              const SizedBox(height: 14),
              AppCard(
                color: AppTheme.subtleBg(context, _isCorrect! ? AppColors.success : AppColors.error),
                border: BorderSide(color: _isCorrect! ? AppColors.success : AppColors.error),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _isCorrect! ? Icons.celebration_rounded : Icons.error_outline_rounded,
                          color: _isCorrect! ? AppColors.success : AppColors.error,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _isCorrect! ? 'Perfect Order!' : 'Not quite right',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: _isCorrect! ? AppColors.success : AppColors.error,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (!_isCorrect!) ...[
                      Text('Your answer: $assembledText', style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 6),
                    ],
                    Text(
                      'Correct: ${p.answer}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    Text(p.explanation, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              PrimaryButton(
                label: 'Next Puzzle',
                icon: Icons.arrow_forward_rounded,
                onPressed: _nextPuzzle,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
