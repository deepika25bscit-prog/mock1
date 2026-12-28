import 'package:flutter/foundation.dart';
import '../utils/local_storage.dart';

class ActivityLogItem {
  final String id;
  final String module;
  final String title;
  final bool? isCorrect;
  final int? score;
  final String timestamp;

  const ActivityLogItem({
    required this.id,
    required this.module,
    required this.title,
    this.isCorrect,
    this.score,
    required this.timestamp,
  });

  factory ActivityLogItem.fromMap(Map<String, dynamic> map) => ActivityLogItem(
        id: map['id'] as String? ?? '',
        module: map['module'] as String? ?? 'Practice',
        title: map['title'] as String? ?? 'Completed exercise',
        isCorrect: map['isCorrect'] as bool?,
        score: (map['score'] as num?)?.toInt(),
        timestamp: map['timestamp'] as String? ?? DateTime.now().toIso8601String(),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'module': module,
        'title': title,
        'isCorrect': isCorrect,
        'score': score,
        'timestamp': timestamp,
      };
}

class QuizResultRecord {
  final String level;
  final int score;
  final int total;
  final String timestamp;

  const QuizResultRecord({
    required this.level,
    required this.score,
    required this.total,
    required this.timestamp,
  });

  int get percentage => total == 0 ? 0 : ((score / total) * 100).round();

  factory QuizResultRecord.fromMap(Map<String, dynamic> map) => QuizResultRecord(
        level: map['level'] as String? ?? 'Beginner',
        score: (map['score'] as num?)?.toInt() ?? 0,
        total: (map['total'] as num?)?.toInt() ?? 1,
        timestamp: map['timestamp'] as String? ?? DateTime.now().toIso8601String(),
      );

  Map<String, dynamic> toMap() => {
        'level': level,
        'score': score,
        'total': total,
        'timestamp': timestamp,
      };
}

class ProgressProvider extends ChangeNotifier {
  String? _userId;
  int _completedExercises = 0;
  int _correctAnswers = 0;
  int _incorrectAnswers = 0;
  Set<String> _completedTopics = {};
  Set<String> _favoriteWords = {};
  Map<String, String> _topicDrafts = {};
  Set<String> _dailyCompletedDates = {};
  Map<String, Set<String>> _dailyTaskProgress = {};
  List<QuizResultRecord> _quizHistory = [];
  List<ActivityLogItem> _history = [];

  int get completedExercises => _completedExercises;
  int get correctAnswers => _correctAnswers;
  int get incorrectAnswers => _incorrectAnswers;
  Set<String> get completedTopics => _completedTopics;
  Set<String> get favoriteWords => _favoriteWords;
  Map<String, String> get topicDrafts => _topicDrafts;
  Set<String> get dailyCompletedDates => _dailyCompletedDates;
  List<QuizResultRecord> get quizHistory => _quizHistory;
  List<ActivityLogItem> get history => _history;

  int get totalAttempts => _correctAnswers + _incorrectAnswers;
  int get accuracyPercent =>
      totalAttempts == 0 ? 0 : ((_correctAnswers / totalAttempts) * 100).round();

  int get overallProgressPercent {
    // Goal: 25 exercises + 8 grammar/topic completions = 100%
    final raw = ((_completedExercises * 3) + (_completedTopics.length * 4)).clamp(0, 100);
    return raw;
  }

  int get bestQuizPercent {
    if (_quizHistory.isEmpty) return 0;
    return _quizHistory.map((q) => q.percentage).reduce((a, b) => a > b ? a : b);
  }

  String _todayKey() {
    final now = DateTime.now();
    return '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  int get currentStreak {
    if (_dailyCompletedDates.isEmpty) return 0;
    var streak = 0;
    var cursor = DateTime.now();
    while (true) {
      final key =
          '${cursor.year.toString().padLeft(4, '0')}-${cursor.month.toString().padLeft(2, '0')}-${cursor.day.toString().padLeft(2, '0')}';
      if (_dailyCompletedDates.contains(key)) {
        streak++;
        cursor = cursor.subtract(const Duration(days: 1));
      } else if (streak == 0) {
        // Allow checking yesterday if today isn't completed yet
        final prev = cursor.subtract(const Duration(days: 1));
        final prevKey =
            '${prev.year.toString().padLeft(4, '0')}-${prev.month.toString().padLeft(2, '0')}-${prev.day.toString().padLeft(2, '0')}';
        if (_dailyCompletedDates.contains(prevKey)) {
          cursor = prev;
        } else {
          break;
        }
      } else {
        break;
      }
    }
    return streak;
  }

  bool isDailyTaskDone(String dateKey, String taskId) {
    return _dailyTaskProgress[dateKey]?.contains(taskId) ?? false;
  }

  bool isDailyCompleted(String dateKey) => _dailyCompletedDates.contains(dateKey);

  bool isTodayCompleted() => _dailyCompletedDates.contains(_todayKey());

  Future<void> loadForUser(String? userId) async {
    _userId = userId;
    if (userId == null) {
      _resetInMemory();
      notifyListeners();
      return;
    }

    final map = await LocalStorage.getJsonMap(StorageKeys.progressFor(userId));
    if (map == null) {
      _resetInMemory();
      notifyListeners();
      return;
    }

    _completedExercises = (map['completedExercises'] as num?)?.toInt() ?? 0;
    _correctAnswers = (map['correctAnswers'] as num?)?.toInt() ?? 0;
    _incorrectAnswers = (map['incorrectAnswers'] as num?)?.toInt() ?? 0;
    _completedTopics = ((map['completedTopics'] as List?) ?? []).map((e) => e.toString()).toSet();
    _favoriteWords = ((map['favoriteWords'] as List?) ?? []).map((e) => e.toString()).toSet();
    _topicDrafts = ((map['topicDrafts'] as Map?) ?? {})
        .map((k, v) => MapEntry(k.toString(), v.toString()));
    _dailyCompletedDates =
        ((map['dailyCompletedDates'] as List?) ?? []).map((e) => e.toString()).toSet();

    final rawDaily = (map['dailyTaskProgress'] as Map?) ?? {};
    _dailyTaskProgress = rawDaily.map(
      (k, v) => MapEntry(k.toString(), ((v as List?) ?? []).map((e) => e.toString()).toSet()),
    );

    _quizHistory = ((map['quizHistory'] as List?) ?? [])
        .map((e) => QuizResultRecord.fromMap(e as Map<String, dynamic>))
        .toList();
    _history = ((map['history'] as List?) ?? [])
        .map((e) => ActivityLogItem.fromMap(e as Map<String, dynamic>))
        .toList();

    notifyListeners();
  }

  void _resetInMemory() {
    _completedExercises = 0;
    _correctAnswers = 0;
    _incorrectAnswers = 0;
    _completedTopics = {};
    _favoriteWords = {};
    _topicDrafts = {};
    _dailyCompletedDates = {};
    _dailyTaskProgress = {};
    _quizHistory = [];
    _history = [];
  }

  Future<void> _persist() async {
    if (_userId == null) return;
    await LocalStorage.setJson(StorageKeys.progressFor(_userId!), {
      'completedExercises': _completedExercises,
      'correctAnswers': _correctAnswers,
      'incorrectAnswers': _incorrectAnswers,
      'completedTopics': _completedTopics.toList(),
      'favoriteWords': _favoriteWords.toList(),
      'topicDrafts': _topicDrafts,
      'dailyCompletedDates': _dailyCompletedDates.toList(),
      'dailyTaskProgress': _dailyTaskProgress.map((k, v) => MapEntry(k, v.toList())),
      'quizHistory': _quizHistory.map((e) => e.toMap()).toList(),
      'history': _history.take(50).map((e) => e.toMap()).toList(),
    });
  }

  Future<void> recordExercise({
    required String module,
    required String title,
    bool? isCorrect,
    String? topicKey,
    int? score,
  }) async {
    _completedExercises++;
    if (isCorrect == true) _correctAnswers++;
    if (isCorrect == false) _incorrectAnswers++;
    if (topicKey != null && topicKey.isNotEmpty) {
      _completedTopics.add(topicKey);
    }

    _history.insert(
      0,
      ActivityLogItem(
        id: 'act_${DateTime.now().microsecondsSinceEpoch}',
        module: module,
        title: title,
        isCorrect: isCorrect,
        score: score,
        timestamp: DateTime.now().toIso8601String(),
      ),
    );
    if (_history.length > 50) {
      _history = _history.take(50).toList();
    }

    await _persist();
    notifyListeners();
  }

  Future<void> recordQuizResult({
    required String level,
    required int score,
    required int total,
  }) async {
    _quizHistory.insert(
      0,
      QuizResultRecord(
        level: level,
        score: score,
        total: total,
        timestamp: DateTime.now().toIso8601String(),
      ),
    );
    _correctAnswers += score;
    _incorrectAnswers += (total - score).clamp(0, total);
    _completedExercises++;
    _completedTopics.add('quiz-$level');

    _history.insert(
      0,
      ActivityLogItem(
        id: 'quiz_${DateTime.now().microsecondsSinceEpoch}',
        module: 'Quiz',
        title: '$level Quiz ($score/$total)',
        isCorrect: score >= (total / 2),
        score: total == 0 ? 0 : ((score / total) * 100).round(),
        timestamp: DateTime.now().toIso8601String(),
      ),
    );

    await _persist();
    notifyListeners();
  }

  Future<void> toggleFavoriteWord(String wordId) async {
    if (_favoriteWords.contains(wordId)) {
      _favoriteWords.remove(wordId);
    } else {
      _favoriteWords.add(wordId);
    }
    await _persist();
    notifyListeners();
  }

  Future<void> saveTopicDraft(String topicId, String text, String topicTitle) async {
    _topicDrafts[topicId] = text;
    _completedTopics.add('topic-$topicId');
    await recordExercise(
      module: 'Topic Practice',
      title: 'Saved draft: $topicTitle',
      isCorrect: true,
      topicKey: 'topic-$topicId',
    );
  }

  Future<void> completeDailyTask(String dateKey, String taskId, String label) async {
    final set = _dailyTaskProgress.putIfAbsent(dateKey, () => <String>{});
    final newlyAdded = set.add(taskId);
    if (set.length >= 3 && !_dailyCompletedDates.contains(dateKey)) {
      _dailyCompletedDates.add(dateKey);
      _completedTopics.add('daily-$dateKey');
    }
    if (newlyAdded) {
      await recordExercise(
        module: 'Daily Challenge',
        title: label,
        isCorrect: true,
      );
    } else {
      await _persist();
      notifyListeners();
    }
  }

  Future<void> clearHistory() async {
    _completedExercises = 0;
    _correctAnswers = 0;
    _incorrectAnswers = 0;
    _completedTopics = {};
    _dailyCompletedDates = {};
    _dailyTaskProgress = {};
    _quizHistory = [];
    _history = [];
    await _persist();
    notifyListeners();
  }
}
