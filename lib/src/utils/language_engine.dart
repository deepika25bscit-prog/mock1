class GrammarIssue {
  final String category;
  final String explanation;
  const GrammarIssue({required this.category, required this.explanation});
}

class GrammarAnalysis {
  final String original;
  final String corrected;
  final List<GrammarIssue> issues;
  final Set<String> errorWords;

  bool get isPerfect => issues.isEmpty;

  const GrammarAnalysis({
    required this.original,
    required this.corrected,
    required this.issues,
    required this.errorWords,
  });
}

class ImprovementSuggestion {
  final String type;
  final String tip;
  const ImprovementSuggestion({required this.type, required this.tip});
}

class ImprovementResult {
  final String original;
  final String improved;
  final List<ImprovementSuggestion> suggestions;
  final List<String> alternatives;
  const ImprovementResult({
    required this.original,
    required this.improved,
    required this.suggestions,
    required this.alternatives,
  });
}

class SvoFeedback {
  final bool ok;
  final int score;
  final String feedback;
  final String corrected;
  final String suggested;
  const SvoFeedback({
    required this.ok,
    required this.score,
    required this.feedback,
    required this.corrected,
    required this.suggested,
  });
}

class WritingFeedback {
  final bool ok;
  final int wordCount;
  final String message;
  final String corrected;
  final List<String> tips;
  const WritingFeedback({
    required this.ok,
    required this.wordCount,
    required this.message,
    required this.corrected,
    required this.tips,
  });
}

class _GrammarRule {
  final RegExp regex;
  final String Function(Match) replace;
  final bool Function(String)? onlyWhen;
  final String category;
  final String explanation;

  const _GrammarRule({
    required this.regex,
    required this.replace,
    required this.category,
    required this.explanation,
    this.onlyWhen,
  });
}

class LanguageEngine {
  static String _matchCase(String original, String replacement) {
    if (original.isEmpty || replacement.isEmpty) return replacement;
    if (original[0] == original[0].toUpperCase() && !replacement.startsWith('I')) {
      return replacement[0].toUpperCase() + replacement.substring(1);
    }
    return replacement;
  }

  static final List<_GrammarRule> _rules = [
    _GrammarRule(
      regex: RegExp(r'\bi\b'),
      replace: (_) => 'I',
      category: 'Capitalization',
      explanation: 'The pronoun "I" is always capitalized in English.',
    ),
    _GrammarRule(
      regex: RegExp(
        r'\b(dont|cant|wont|didnt|isnt|arent|wasnt|werent|havent|hasnt|doesnt|wouldnt|couldnt|shouldnt|im|ive|youre|theyre|weve)\b',
        caseSensitive: false,
      ),
      replace: (m) {
        const map = {
          'dont': "don't",
          'cant': "can't",
          'wont': "won't",
          'didnt': "didn't",
          'isnt': "isn't",
          'arent': "aren't",
          'wasnt': "wasn't",
          'werent': "weren't",
          'havent': "haven't",
          'hasnt': "hasn't",
          'doesnt': "doesn't",
          'wouldnt': "wouldn't",
          'couldnt': "couldn't",
          'shouldnt': "shouldn't",
          'im': "I'm",
          'ive': "I've",
          'youre': "you're",
          'theyre': "they're",
          'weve': "we've",
        };
        final raw = m.group(0)!;
        final repl = map[raw.toLowerCase()] ?? raw;
        return _matchCase(raw, repl);
      },
      category: 'Punctuation',
      explanation: 'Add an apostrophe for missing letters in standard English contractions.',
    ),
    _GrammarRule(
      regex: RegExp(r'\b(he|she|it)\s+go\b', caseSensitive: false),
      replace: (m) => '${m.group(1)} goes',
      category: 'Subject-Verb Agreement',
      explanation: 'With third-person singular subjects (he, she, it) in present simple, add "-es" to "go".',
    ),
    _GrammarRule(
      regex: RegExp(r'\b(he|she|it)\s+have\b', caseSensitive: false),
      replace: (m) => '${m.group(1)} has',
      category: 'Subject-Verb Agreement',
      explanation: 'Use "has" instead of "have" with he, she, or it.',
    ),
    _GrammarRule(
      regex: RegExp(r"\b(he|she|it)\s+don't\b", caseSensitive: false),
      replace: (m) => "${m.group(1)} doesn't",
      category: 'Subject-Verb Agreement',
      explanation: 'Use "doesn\'t" instead of "don\'t" with he, she, or it.',
    ),
    _GrammarRule(
      regex: RegExp(r'\b(he|she|it)\s+(like|play|work|eat|read|write|speak|walk)\b', caseSensitive: false),
      replace: (m) => '${m.group(1)} ${m.group(2)}s',
      category: 'Subject-Verb Agreement',
      explanation: 'Add "-s" to the present simple verb when the subject is he, she, or it.',
    ),
    _GrammarRule(
      regex: RegExp(r'\b(they|we|you)\s+is\b', caseSensitive: false),
      replace: (m) => '${m.group(1)} are',
      category: 'Subject-Verb Agreement',
      explanation: 'Use the plural verb "are" with "they", "we", and "you".',
    ),
    _GrammarRule(
      regex: RegExp(r'\b(they|we|you)\s+was\b', caseSensitive: false),
      replace: (m) => '${m.group(1)} were',
      category: 'Subject-Verb Agreement',
      explanation: 'Use "were" instead of "was" with "they", "we", and "you".',
    ),
    _GrammarRule(
      regex: RegExp(r'\b(they|we|you|I)\s+has\b', caseSensitive: false),
      replace: (m) => '${m.group(1)} have',
      category: 'Subject-Verb Agreement',
      explanation: 'Use "have" with "I", "you", "we", and "they".',
    ),
    _GrammarRule(
      regex: RegExp(r'\bI\s+(is|are)\b', caseSensitive: false),
      replace: (_) => 'I am',
      category: 'Subject-Verb Agreement',
      explanation: 'Always pair the pronoun "I" with "am" in the present tense.',
    ),
    _GrammarRule(
      regex: RegExp(r'\b(there)\s+is\s+(many|several|two|three|four|five|lots of)\b', caseSensitive: false),
      replace: (m) => '${m.group(1)} are ${m.group(2)}',
      category: 'Subject-Verb Agreement',
      explanation: 'Use "there are" before plural nouns or plural quantifiers.',
    ),
    _GrammarRule(
      regex: RegExp(r"\b(did|did not|didn't)\s+(went|ate|saw|bought|came|wrote|made)\b", caseSensitive: false),
      replace: (m) {
        const base = {
          'went': 'go',
          'ate': 'eat',
          'saw': 'see',
          'bought': 'buy',
          'came': 'come',
          'wrote': 'write',
          'made': 'make',
        };
        return '${m.group(1)} ${base[m.group(2)!.toLowerCase()] ?? m.group(2)}';
      },
      category: 'Verb Tense',
      explanation: 'After "did" or "didn\'t", always use the base form of the verb.',
    ),
    _GrammarRule(
      regex: RegExp(r'\b(should|could|would|must|can|will)\s+(went|ate|saw|came|did)\b', caseSensitive: false),
      replace: (m) {
        const base = {'went': 'go', 'ate': 'eat', 'saw': 'see', 'came': 'come', 'did': 'do'};
        return '${m.group(1)} ${base[m.group(2)!.toLowerCase()] ?? m.group(2)}';
      },
      category: 'Modal Verbs',
      explanation: 'After modal verbs like "should" or "can", use the base form of the verb.',
    ),
    _GrammarRule(
      regex: RegExp(r'\bto\s+(went|ate|saw|did|made|came)\b', caseSensitive: false),
      replace: (m) {
        const base = {'went': 'go', 'ate': 'eat', 'saw': 'see', 'did': 'do', 'made': 'make', 'came': 'come'};
        return 'to ${base[m.group(1)!.toLowerCase()] ?? m.group(1)}';
      },
      category: 'Verb Form',
      explanation: 'After "to" (infinitive), always use the base form of the verb.',
    ),
    _GrammarRule(
      regex: RegExp(r'\bgoed\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'went'),
      category: 'Irregular Verb',
      explanation: '"Go" is irregular — its past tense is "went", not "goed".',
    ),
    _GrammarRule(
      regex: RegExp(r'\beated\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'ate'),
      category: 'Irregular Verb',
      explanation: '"Eat" is irregular — its past tense is "ate", not "eated".',
    ),
    _GrammarRule(
      regex: RegExp(r'\bbuyed\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'bought'),
      category: 'Irregular Verb',
      explanation: '"Buy" is irregular — its past tense is "bought", not "buyed".',
    ),
    _GrammarRule(
      regex: RegExp(r'\bwrited\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'wrote'),
      category: 'Irregular Verb',
      explanation: '"Write" is irregular — its past tense is "wrote", not "writed".',
    ),
    _GrammarRule(
      regex: RegExp(r'\bcomed\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'came'),
      category: 'Irregular Verb',
      explanation: '"Come" is irregular — its past tense is "came", not "comed".',
    ),
    _GrammarRule(
      regex: RegExp(r'\bchilds\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'children'),
      category: 'Plurals',
      explanation: '"Children" is the irregular plural form of "child".',
    ),
    _GrammarRule(
      regex: RegExp(r'\bpeoples\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'people'),
      category: 'Plurals',
      explanation: '"People" is already plural when referring to a group of persons.',
    ),
    _GrammarRule(
      regex: RegExp(r'\binformations\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'information'),
      category: 'Uncountable Noun',
      explanation: '"Information" is uncountable and does not take "-s".',
    ),
    _GrammarRule(
      regex: RegExp(r'\badvices\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'advice'),
      category: 'Uncountable Noun',
      explanation: '"Advice" is uncountable — say "advice" or "pieces of advice".',
    ),
    _GrammarRule(
      regex: RegExp(r'\bmore better\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'better'),
      category: 'Adjectives',
      explanation: 'Avoid double comparatives — "better" already means "more good".',
    ),
    _GrammarRule(
      regex: RegExp(r'\bmore easier\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'easier'),
      category: 'Adjectives',
      explanation: 'Avoid double comparatives — use "easier" instead of "more easier".',
    ),
    _GrammarRule(
      regex: RegExp(r'\bmost tallest\b', caseSensitive: false),
      replace: (m) => _matchCase(m.group(0)!, 'tallest'),
      category: 'Adjectives',
      explanation: 'Avoid double superlatives — use "tallest" directly.',
    ),
    _GrammarRule(
      regex: RegExp(r'\bam agree\b', caseSensitive: false),
      replace: (_) => 'agree',
      category: 'Word Usage',
      explanation: '"Agree" is already a verb, so omit "am" (say "I agree").',
    ),
    _GrammarRule(
      regex: RegExp(r'\bgood\s+in\s+(English|math|maths|science|sports|music|drawing|speaking|painting)\b', caseSensitive: false),
      replace: (m) => 'good at ${m.group(1)}',
      category: 'Prepositions',
      explanation: 'Use the preposition "at" with "good" when talking about skills or subjects.',
    ),
    _GrammarRule(
      regex: RegExp(r'\bexplain\s+me\b', caseSensitive: false),
      replace: (_) => 'explain to me',
      category: 'Prepositions',
      explanation: 'Include "to" before the listener after "explain".',
    ),
    _GrammarRule(
      regex: RegExp(r'\breply\s+me\b', caseSensitive: false),
      replace: (_) => 'reply to me',
      category: 'Prepositions',
      explanation: 'Use "to" after "reply" when specifying a person.',
    ),
    _GrammarRule(
      regex: RegExp(r'\blisten\s+music\b', caseSensitive: false),
      replace: (_) => 'listen to music',
      category: 'Prepositions',
      explanation: 'Always use "to" after "listen" before an object.',
    ),
    _GrammarRule(
      regex: RegExp(r'\bdiscuss\s+about\b', caseSensitive: false),
      replace: (_) => 'discuss',
      category: 'Prepositions',
      explanation: '"Discuss" already means "talk about", so omit "about".',
    ),
    _GrammarRule(
      regex: RegExp(r'\breturn\s+back\b', caseSensitive: false),
      replace: (_) => 'return',
      category: 'Word Usage',
      explanation: '"Return" already means "go back", so "back" is unnecessary.',
    ),
    _GrammarRule(
      regex: RegExp(r'\bmarried\s+with\b', caseSensitive: false),
      replace: (_) => 'married to',
      category: 'Prepositions',
      explanation: 'Use the preposition "to" with "married" ("married to").',
    ),
    _GrammarRule(
      regex: RegExp(r'\ba\s+([aeiou]\w*|hour|honest|honor|honour)\b', caseSensitive: false),
      onlyWhen: (full) {
        final w = full.split(RegExp(r'\s+'))[1].toLowerCase();
        return !['university', 'uniform', 'unique', 'unit', 'use', 'useful', 'european', 'one', 'once']
            .any((e) => w.startsWith(e));
      },
      replace: (m) {
        final first = m.group(0)![0];
        return '${first == 'A' ? 'An' : 'an'} ${m.group(1)}';
      },
      category: 'Articles',
      explanation: 'Use "an" before words that begin with a vowel sound (e.g., an apple, an honest leader).',
    ),
    _GrammarRule(
      regex: RegExp(r'\ban\s+([bcdfgjklmnpqrstvwxyz]\w*)\b', caseSensitive: false),
      replace: (m) {
        final first = m.group(0)![0];
        return '${first == 'A' ? 'A' : 'a'} ${m.group(1)}';
      },
      category: 'Articles',
      explanation: 'Use "a" before words that begin with a consonant sound.',
    ),
    _GrammarRule(
      regex: RegExp(r'\beveryday\b', caseSensitive: false),
      onlyWhen: (_) => true,
      replace: (m) => _matchCase(m.group(0)!, 'every day'),
      category: 'Word Usage',
      explanation: 'Use two words ("every day") when you mean "each day". Use "everyday" only as an adjective before a noun.',
    ),
    _GrammarRule(
      regex: RegExp(r'\s{2,}'),
      replace: (_) => ' ',
      category: 'Formatting',
      explanation: 'Remove extra spaces between words.',
    ),
  ];

  static String _cleanToken(String token) {
    return token.replaceAll(RegExp(r'[^a-zA-Z0-9\x27]'), '').toLowerCase();
  }

  static GrammarAnalysis analyzeGrammar(String rawInput) {
    final original = rawInput.trim();
    if (original.isEmpty) {
      return const GrammarAnalysis(
        original: '',
        corrected: '',
        issues: [],
        errorWords: {},
      );
    }

    var corrected = original;
    final issues = <GrammarIssue>[];
    final errorWords = <String>{};

    for (final rule in _rules) {
      bool applied = false;
      corrected = corrected.replaceAllMapped(rule.regex, (match) {
        final full = match.group(0)!;
        if (rule.onlyWhen != null && !rule.onlyWhen!(full)) {
          return full;
        }
        final next = rule.replace(match);
        if (next != full) {
          applied = true;
          for (final w in full.trim().split(RegExp(r'\s+'))) {
            final clean = _cleanToken(w);
            if (clean.isNotEmpty) errorWords.add(clean);
          }
        }
        return next;
      });
      if (applied) {
        issues.add(GrammarIssue(category: rule.category, explanation: rule.explanation));
      }
    }

    if (corrected.isNotEmpty && RegExp(r'^[a-z]').hasMatch(corrected)) {
      final firstWord = _cleanToken(corrected.split(RegExp(r'\s+')).first);
      if (firstWord.isNotEmpty) errorWords.add(firstWord);
      corrected = corrected[0].toUpperCase() + corrected.substring(1);
      issues.add(
        const GrammarIssue(
          category: 'Capitalization',
          explanation: 'Start every English sentence with a capital letter.',
        ),
      );
    }

    if (corrected.isNotEmpty && !RegExp(r'[.!?]$').hasMatch(corrected)) {
      final isQuestion = RegExp(
        r'^(who|what|where|when|why|how|is|are|am|was|were|do|does|did|can|could|will|would|should|have|has)\b',
        caseSensitive: false,
      ).hasMatch(corrected);
      corrected = '$corrected${isQuestion ? '?' : '.'}';
      issues.add(
        GrammarIssue(
          category: 'Punctuation',
          explanation: isQuestion
              ? 'Questions should end with a question mark (?).'
              : 'Complete statements should end with a full stop (.).',
        ),
      );
    }

    return GrammarAnalysis(
      original: original,
      corrected: corrected,
      issues: issues,
      errorWords: errorWords,
    );
  }

  static final List<Map<String, String>> _upgrades = [
    {'pattern': r'\bvery good\b', 'replace': 'excellent', 'tip': 'Replace "very good" with "excellent" or "remarkable".'},
    {'pattern': r'\bvery bad\b', 'replace': 'terrible', 'tip': 'Use "terrible" or "unacceptable" for stronger impact.'},
    {'pattern': r'\bvery big\b', 'replace': 'enormous', 'tip': 'Swap "very big" for "enormous" or "substantial".'},
    {'pattern': r'\bvery small\b', 'replace': 'tiny', 'tip': 'Use "tiny" or "compact" instead of "very small".'},
    {'pattern': r'\bvery happy\b', 'replace': 'delighted', 'tip': 'Try "delighted" or "thrilled" instead of "very happy".'},
    {'pattern': r'\bvery sad\b', 'replace': 'heartbroken', 'tip': 'Try "sorrowful" or "disappointed" instead of "very sad".'},
    {'pattern': r'\bvery tired\b', 'replace': 'exhausted', 'tip': '"Exhausted" expresses fatigue more vividly than "very tired".'},
    {'pattern': r'\bvery fast\b', 'replace': 'rapid', 'tip': 'Use "rapid" or "swift" instead of "very fast".'},
    {'pattern': r'\bvery important\b', 'replace': 'essential', 'tip': '"Essential" or "crucial" sounds more polished.'},
    {'pattern': r'\bvery easy\b', 'replace': 'straightforward', 'tip': 'Replace "very easy" with "straightforward" or "effortless".'},
    {'pattern': r'\ba lot of\b', 'replace': 'numerous', 'tip': 'In formal writing, "numerous" reads cleaner than "a lot of".'},
    {'pattern': r'\bstuff\b', 'replace': 'materials', 'tip': 'Replace informal "stuff" with a precise noun like "materials" or "tasks".'},
    {'pattern': r'\bthings\b', 'replace': 'aspects', 'tip': 'Replace vague "things" with "aspects", "details", or "insights".'},
    {'pattern': r'\bnice\b', 'replace': 'pleasant', 'tip': 'Choose a specific word like "pleasant", "thoughtful", or "welcoming".'},
    {'pattern': r'\bhelp me\b', 'replace': 'assist me', 'tip': 'In polite or formal contexts, "assist me" elevates the tone.'},
    {'pattern': r'\bI think\b', 'replace': 'I believe', 'tip': '"I believe" or "In my view" expresses opinions with greater confidence.'},
    {'pattern': r'\bget\b', 'replace': 'obtain', 'tip': 'Use a sharper verb like "obtain", "achieve", or "complete".'},
    {'pattern': r'\bbecause\b', 'replace': 'since', 'tip': 'Vary "because" with "since" or "as" for natural flow.'},
    {'pattern': r'\bgood\b', 'replace': 'impressive', 'tip': 'Replace generic "good" with a descriptive word like "impressive" or "beneficial".'},
  ];

  static ImprovementResult improveSentence(String rawInput) {
    final base = analyzeGrammar(rawInput);
    var improved = base.corrected;
    final suggestions = <ImprovementSuggestion>[];

    if (!base.isPerfect) {
      suggestions.add(
        const ImprovementSuggestion(
          type: 'Grammar First',
          tip: 'Fixed grammar, capitalization, or punctuation before elevating vocabulary.',
        ),
      );
    }

    for (final rule in _upgrades) {
      final rx = RegExp(rule['pattern']!, caseSensitive: false);
      if (rx.hasMatch(improved)) {
        improved = improved.replaceAllMapped(
          rx,
          (m) => _matchCase(m.group(0)!, rule['replace']!),
        );
        suggestions.add(ImprovementSuggestion(type: 'Vocabulary Upgrade', tip: rule['tip']!));
        if (suggestions.length >= 4) break;
      }
    }

    final words = improved.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).length;
    final bodyNoPunct = improved.replaceAll(RegExp(r'[.!?]+$'), '');
    final lowerStart = bodyNoPunct.isEmpty
        ? ''
        : bodyNoPunct[0].toLowerCase() + bodyNoPunct.substring(1);

    final alternatives = words <= 6
        ? [
            'Clearly, $lowerStart every day.',
            'Overall, $lowerStart, which makes a meaningful difference.',
          ]
        : [
            '$bodyNoPunct, which makes a meaningful difference.',
            'In my experience, $lowerStart.',
          ];

    if (words <= 6) {
      suggestions.add(
        const ImprovementSuggestion(
          type: 'Structure Tip',
          tip: 'Adding a time phrase, reason, or descriptive detail turns short statements into rich sentences.',
        ),
      );
    }

    if (suggestions.isEmpty) {
      suggestions.add(
        const ImprovementSuggestion(
          type: 'Polish Tip',
          tip: 'Your sentence is already clear and natural! Try varying its opening phrase for extra style.',
        ),
      );
    }

    return ImprovementResult(
      original: base.original,
      improved: improved,
      suggestions: suggestions,
      alternatives: alternatives,
    );
  }

  static SvoFeedback evaluateSVO({
    required String input,
    required List<String> subjectKeywords,
    required List<String> verbKeywords,
    required List<String> objectKeywords,
    required String suggestedAnswer,
  }) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      return SvoFeedback(
        ok: false,
        score: 0,
        feedback: 'Please enter a sentence to check.',
        corrected: '',
        suggested: suggestedAnswer,
      );
    }

    final analysis = analyzeGrammar(trimmed);
    final words = trimmed.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    final lower = trimmed.toLowerCase();

    final hasMinWords = words.length >= 3;
    final hasSubj = subjectKeywords.any((k) => lower.contains(k.toLowerCase()));
    final hasVerb = verbKeywords.any((k) => lower.contains(k.toLowerCase()));
    final hasObj = objectKeywords.any((k) => lower.contains(k.toLowerCase()));

    var score = 0;
    if (hasMinWords) score += 25;
    if (analysis.isPerfect) score += 25;
    if (hasSubj || words.length >= 3) score += 15;
    if (hasVerb) score += 20;
    if (hasObj || words.length >= 4) score += 15;

    final ok = hasMinWords && (hasVerb || hasObj);
    final tips = <String>[];
    if (!hasMinWords) tips.add('Use at least 3 words (Subject + Verb + Object).');
    if (!hasVerb) tips.add('Try adding an action verb like "${verbKeywords.first}".');
    if (!analysis.isPerfect) tips.add('Grammar polish: "${analysis.corrected}"');

    return SvoFeedback(
      ok: ok,
      score: score.clamp(0, 100),
      feedback: ok
          ? 'Well structured! Clear Subject + Verb + Object order.${analysis.isPerfect ? '' : ' Minor tip: "${analysis.corrected}"'}'
          : tips.join(' '),
      corrected: analysis.corrected,
      suggested: suggestedAnswer,
    );
  }

  static WritingFeedback evaluateWriting({
    required String text,
    int minWords = 8,
    List<String> keywords = const [],
  }) {
    final clean = text.trim();
    final words = clean.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) {
      return const WritingFeedback(
        ok: false,
        wordCount: 0,
        message: 'Write your response first to get helpful feedback.',
        corrected: '',
        tips: [],
      );
    }

    final analysis = analyzeGrammar(clean);
    final lower = clean.toLowerCase();
    final tips = <String>[];

    if (words.length < minWords) {
      tips.add('Add more detail — aim for at least $minWords words (you wrote ${words.length}).');
    }
    final matched = keywords.where((k) => lower.contains(k.toLowerCase())).toList();
    if (keywords.isNotEmpty && matched.isEmpty) {
      tips.add('Try including helpful words like: ${keywords.take(3).join(', ')}.');
    }
    if (!analysis.isPerfect) {
      tips.add('Grammar polish: "${analysis.corrected}"');
    }
    if (clean.split(RegExp(r'[.!?]+')).where((s) => s.trim().isNotEmpty).length >= 2) {
      tips.add('Nice flow — using more than one sentence enriches your writing.');
    }

    final ok = words.length >= minWords && analysis.issues.length <= 1;
    return WritingFeedback(
      ok: ok,
      wordCount: words.length,
      message: ok
          ? 'Excellent response! Clear, polite, and well-structured.'
          : 'Good attempt! Review the suggestions below to strengthen your sentence.',
      corrected: analysis.corrected,
      tips: tips,
    );
  }
}
