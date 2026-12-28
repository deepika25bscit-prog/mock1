import 'package:flutter_test/flutter_test.dart';
import 'package:sentora/src/utils/language_engine.dart';
import 'package:sentora/src/utils/learning_data.dart';

void main() {
  group('LanguageEngine.analyzeGrammar', () {
    test('corrects capitalization, subject-verb agreement, contraction, and punctuation', () {
      final res = LanguageEngine.analyzeGrammar(
        'she go to college everyday and dont like waking up early',
      );
      expect(res.isPerfect, isFalse);
      expect(res.corrected, contains('She goes'));
      expect(res.corrected, contains("don't"));
      expect(res.corrected, contains('every day'));
      expect(res.corrected.endsWith('.'), isTrue);
    });

    test('corrects irregular verbs and did+past mistakes', () {
      final res = LanguageEngine.analyzeGrammar('i did not went yesterday');
      expect(res.corrected, contains('I did not go'));
      expect(res.issues, isNotEmpty);
    });

    test('accepts a clean sentence as perfect', () {
      final res = LanguageEngine.analyzeGrammar('She reads an interesting book every morning.');
      expect(res.isPerfect, isTrue);
      expect(res.corrected, 'She reads an interesting book every morning.');
    });
  });

  group('LanguageEngine.improveSentence', () {
    test('upgrades weak vocabulary phrases', () {
      final res = LanguageEngine.improveSentence('This book is very good and taught me a lot of things.');
      expect(res.improved, contains('excellent'));
      expect(res.improved, contains('numerous'));
      expect(res.suggestions, isNotEmpty);
    });
  });

  group('LearningData', () {
    test('includes all required grammar topics and practice topics', () {
      expect(LearningData.grammarTopics.length, 8);
      expect(LearningData.practiceTopics.length, 8);
      expect(LearningData.everydaySituations.length, 6);
      expect(LearningData.builderCategories.length, 5);
    });

    test('generates deterministic daily challenge for a given date', () {
      final d = DateTime(2026, 12, 23);
      final a = LearningData.getDailyChallenge(d);
      final b = LearningData.getDailyChallenge(d);
      expect(a.dateKey, b.dateKey);
      expect(a.vocabWord.id, b.vocabWord.id);
      expect(a.grammarQuestion.id, b.grammarQuestion.id);
    });
  });
}
