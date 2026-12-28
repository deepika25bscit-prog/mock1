import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/learning_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  String _level = 'Beginner';
  bool _started = false;
  bool _finished = false;
  int _qIndex = 0;
  int? _selectedOption;
  int _score = 0;
  final Map<String, int> _reviewAnswers = {};

  List<McqQuestion> get _questions =>
      LearningData.quizQuestions.where((q) => q.level == _level).toList();

  void _startQuiz() {
    setState(() {
      _started = true;
      _finished = false;
      _qIndex = 0;
      _selectedOption = null;
      _score = 0;
      _reviewAnswers.clear();
    });
  }

  void _answer(int optIndex) {
    if (_selectedOption != null) return;
    final q = _questions[_qIndex];
    setState(() {
      _selectedOption = optIndex;
      _reviewAnswers[q.id] = optIndex;
      if (optIndex == q.correctIndex) _score++;
    });
  }

  Future<void> _next() async {
    if (_qIndex + 1 < _questions.length) {
      setState(() {
        _qIndex++;
        _selectedOption = null;
      });
    } else {
      setState(() => _finished = true);
      await context.read<ProgressProvider>().recordQuizResult(
            level: _level,
            score: _score,
            total: _questions.length,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_started) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz & Assessment')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppCard(
                color: AppTheme.subtleBg(context, AppColors.purple),
                border: BorderSide(color: AppColors.purple.withValues(alpha: 0.35)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const IconBox(icon: Icons.quiz_rounded, color: AppColors.purple, size: 50),
                    const SizedBox(height: 12),
                    Text('Test Your English Skills', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 6),
                    Text(
                      'Multiple-choice quizzes covering grammar, vocabulary, sentence formation, articles, and tenses with instant explanations.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text('Select Difficulty Level', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              ...['Beginner', 'Intermediate', 'Advanced'].map((lvl) {
                final active = lvl == _level;
                final count = LearningData.quizQuestions.where((q) => q.level == lvl).length;
                final col = lvl == 'Beginner'
                    ? AppColors.success
                    : lvl == 'Intermediate'
                        ? AppColors.blue
                        : AppColors.purple;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    onTap: () => setState(() => _level = lvl),
                    border: BorderSide(color: active ? col : AppTheme.borderColor(context), width: active ? 2 : 1),
                    child: Row(
                      children: [
                        IconBox(
                          icon: lvl == 'Beginner'
                              ? Icons.looks_one_rounded
                              : lvl == 'Intermediate'
                                  ? Icons.looks_two_rounded
                                  : Icons.looks_3_rounded,
                          color: col,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(lvl, style: Theme.of(context).textTheme.titleMedium),
                              Text('$count questions with explanations', style: Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        Icon(
                          active ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                          color: active ? col : AppTheme.mutedText(context),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const Spacer(),
              PrimaryButton(
                label: 'Start $_level Quiz',
                icon: Icons.play_arrow_rounded,
                color: AppColors.purple,
                onPressed: _startQuiz,
              ),
            ],
          ),
        ),
      );
    }

    if (_finished) {
      final total = _questions.length;
      final percent = ((_score / total) * 100).round();
      final color = percent >= 80
          ? AppColors.success
          : percent >= 50
              ? AppColors.warning
              : AppColors.error;

      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Summary')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppCard(
                color: AppTheme.subtleBg(context, color),
                border: BorderSide(color: color),
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      percent >= 80 ? Icons.emoji_events_rounded : Icons.thumb_up_alt_rounded,
                      size: 56,
                      color: color,
                    ),
                    const SizedBox(height: 10),
                    Text('$_score / $total Correct ($percent%)',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: color)),
                    const SizedBox(height: 6),
                    Text(
                      percent >= 80
                          ? 'Outstanding mastery of $_level English!'
                          : percent >= 50
                              ? 'Solid effort! Review the explanations below to boost your score.'
                              : 'Keep practicing — every mistake teaches something new.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const SectionHeader(title: 'Answer Review'),
              const SizedBox(height: 10),
              ..._questions.map((q) {
                final chosen = _reviewAnswers[q.id];
                final right = chosen == q.correctIndex;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AppCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              right ? Icons.check_circle_rounded : Icons.cancel_rounded,
                              color: right ? AppColors.success : AppColors.error,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(child: Text(q.question, style: Theme.of(context).textTheme.titleMedium)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Answer: ${q.options[q.correctIndex]}',
                          style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(q.explanation, style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              PrimaryButton(
                label: 'Retake Quiz',
                icon: Icons.replay_rounded,
                color: AppColors.purple,
                onPressed: _startQuiz,
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => setState(() => _started = false),
                child: const Text('Choose Another Level'),
              ),
            ],
          ),
        ),
      );
    }

    final q = _questions[_qIndex];
    final answered = _selectedOption != null;

    return Scaffold(
      appBar: AppBar(title: Text('$_level Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Question ${_qIndex + 1} / ${_questions.length}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                StatusBadge(label: q.topic, color: AppColors.purple),
              ],
            ),
            const SizedBox(height: 8),
            RoundedProgressBar(
              value: (_qIndex + 1) / _questions.length,
              color: AppColors.purple,
            ),
            const SizedBox(height: 18),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(q.question, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 19)),
                          const SizedBox(height: 16),
                          ...List.generate(q.options.length, (i) {
                            final isCorrect = i == q.correctIndex;
                            final isChosen = i == _selectedOption;
                            Color border = AppTheme.borderColor(context);
                            Color? bg;
                            if (answered) {
                              if (isCorrect) {
                                border = AppColors.success;
                                bg = AppTheme.subtleBg(context, AppColors.success);
                              } else if (isChosen) {
                                border = AppColors.error;
                                bg = AppTheme.subtleBg(context, AppColors.error);
                              }
                            }
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                onTap: () => _answer(i),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: bg ?? Theme.of(context).cardTheme.color,
                                    borderRadius: BorderRadius.circular(AppRadius.md),
                                    border: Border.all(color: border, width: 1.4),
                                  ),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 13,
                                        backgroundColor: AppTheme.surfaceAlt(context),
                                        child: Text(
                                          String.fromCharCode(65 + i),
                                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(q.options[i], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5)),
                                      ),
                                      if (answered && isCorrect)
                                        const Icon(Icons.check_circle_rounded, color: AppColors.success),
                                      if (answered && isChosen && !isCorrect)
                                        const Icon(Icons.cancel_rounded, color: AppColors.error),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                    if (answered) ...[
                      const SizedBox(height: 14),
                      AppCard(
                        color: AppTheme.subtleBg(
                          context,
                          _selectedOption == q.correctIndex ? AppColors.success : AppColors.warning,
                        ),
                        border: BorderSide(
                          color: _selectedOption == q.correctIndex ? AppColors.success : AppColors.warning,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _selectedOption == q.correctIndex ? 'Correct Answer!' : 'Explanation',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: _selectedOption == q.correctIndex ? AppColors.success : AppColors.warning,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(q.explanation, style: Theme.of(context).textTheme.bodyLarge),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: _qIndex + 1 < _questions.length ? 'Next Question' : 'View Results',
              icon: Icons.arrow_forward_rounded,
              color: AppColors.purple,
              onPressed: answered ? _next : null,
            ),
          ],
        ),
      ),
    );
  }
}
