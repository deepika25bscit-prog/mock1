import 'package:material_ui/material_ui.dart';

class BuilderCategory {
  final String id;
  final String title;
  final String subtitle;
  final String route;
  final Color color;
  final IconData icon;
  final String badge;
  final String instructions;
  final List<String> examples;

  const BuilderCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.route,
    required this.color,
    required this.icon,
    required this.badge,
    required this.instructions,
    required this.examples,
  });
}

class SvoExercise {
  final String id;
  final String title;
  final String subject;
  final String verb;
  final String object;
  final String prompt;
  final String hint;
  final List<String> subjectKeywords;
  final List<String> verbKeywords;
  final List<String> objectKeywords;
  final String suggestedAnswer;

  const SvoExercise({
    required this.id,
    required this.title,
    required this.subject,
    required this.verb,
    required this.object,
    required this.prompt,
    required this.hint,
    required this.subjectKeywords,
    required this.verbKeywords,
    required this.objectKeywords,
    required this.suggestedAnswer,
  });
}

class EverydaySituation {
  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final String description;
  final List<String> samples;
  final List<String> usefulPhrases;
  final String practicePrompt;
  final List<String> keywords;
  final String suggestedResponse;

  const EverydaySituation({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
    required this.samples,
    required this.usefulPhrases,
    required this.practicePrompt,
    required this.keywords,
    required this.suggestedResponse,
  });
}

class McqQuestion {
  final String id;
  final String level;
  final String topic;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const McqQuestion({
    required this.id,
    required this.level,
    required this.topic,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class GrammarExample {
  final String sentence;
  final String highlight;
  const GrammarExample({required this.sentence, required this.highlight});
}

class GrammarTopic {
  final String id;
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final String explanation;
  final List<String> rules;
  final List<GrammarExample> examples;
  final List<McqQuestion> exercises;

  const GrammarTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.explanation,
    required this.rules,
    required this.examples,
    required this.exercises,
  });
}

class VocabWord {
  final String id;
  final String word;
  final String level;
  final String pos;
  final String phonetic;
  final String meaning;
  final List<String> synonyms;
  final List<String> antonyms;
  final String example;

  const VocabWord({
    required this.id,
    required this.word,
    required this.level,
    required this.pos,
    required this.phonetic,
    required this.meaning,
    required this.synonyms,
    required this.antonyms,
    required this.example,
  });
}

class PracticeTopic {
  final String id;
  final String title;
  final Color color;
  final IconData icon;
  final String guidance;
  final List<String> starters;
  final List<String> keywords;
  final String sample;

  const PracticeTopic({
    required this.id,
    required this.title,
    required this.color,
    required this.icon,
    required this.guidance,
    required this.starters,
    required this.keywords,
    required this.sample,
  });
}

class RearrangementPuzzle {
  final String id;
  final String level;
  final List<String> words;
  final String answer;
  final String hint;
  final String explanation;

  const RearrangementPuzzle({
    required this.id,
    required this.level,
    required this.words,
    required this.answer,
    required this.hint,
    required this.explanation,
  });
}

class ImprovementExample {
  final String basic;
  final String improved;
  final String explanation;
  const ImprovementExample({
    required this.basic,
    required this.improved,
    required this.explanation,
  });
}

class DailyChallengeBundle {
  final String dateKey;
  final VocabWord vocabWord;
  final McqQuestion grammarQuestion;
  final SvoExercise builderExercise;

  const DailyChallengeBundle({
    required this.dateKey,
    required this.vocabWord,
    required this.grammarQuestion,
    required this.builderExercise,
  });
}

class LearningData {
  static const List<BuilderCategory> builderCategories = [
    BuilderCategory(
      id: 'basic',
      title: 'Basic Sentence Formation',
      subtitle: 'Master Subject + Verb + Object foundations',
      route: '/basic-formation',
      color: Color(0xFF2563EB),
      icon: Icons.view_module_rounded,
      badge: 'Foundation',
      instructions:
          'Start with who performs the action (Subject), the action itself (Verb), and what receives the action (Object).',
      examples: [
        'Aarav reads a story every night.',
        'The teacher explains the lesson clearly.',
        'My friends play football after college.',
      ],
    ),
    BuilderCategory(
      id: 'everyday',
      title: 'Everyday Communication',
      subtitle: 'Real-life dialogues & polite expressions',
      route: '/everyday-comm',
      color: Color(0xFF0D9488),
      icon: Icons.forum_rounded,
      badge: 'Practical',
      instructions:
          'Practice realistic situations with greetings, polite requests, directions, and everyday conversations.',
      examples: [
        'Excuse me, could you tell me the way to the library?',
        'Thank you so much for your kind help today!',
        'Hello, I am Priya. Nice to meet you!',
      ],
    ),
    BuilderCategory(
      id: 'grammar',
      title: 'Grammar-Based Sentences',
      subtitle: 'Apply nouns, verbs, prepositions & tenses',
      route: '/grammar',
      color: Color(0xFF7C3AED),
      icon: Icons.menu_book_rounded,
      badge: 'Accuracy',
      instructions:
          'Strengthen sentence accuracy by learning core parts of speech, articles, prepositions, and verb tenses.',
      examples: [
        'She has been practicing English for six months.',
        'The bright blue notebook is on the desk.',
        'An honest student always earns respect.',
      ],
    ),
    BuilderCategory(
      id: 'vocabulary',
      title: 'Vocabulary Development',
      subtitle: 'Upgrade words with synonyms & examples',
      route: '/vocabulary',
      color: Color(0xFFD97706),
      icon: Icons.auto_stories_rounded,
      badge: 'Fluency',
      instructions:
          'Build expressive sentences by learning new words, meanings, synonyms, antonyms, and contextual examples.',
      examples: [
        'Her presentation was concise and persuasive.',
        'Consistent effort builds resilient confidence.',
        'We appreciated their generous hospitality.',
      ],
    ),
    BuilderCategory(
      id: 'advanced',
      title: 'Advanced Sentence Practice',
      subtitle: 'Rearrange, correct & elevate your writing',
      route: '/sentence-improvement',
      color: Color(0xFF16A34A),
      icon: Icons.trending_up_rounded,
      badge: 'Mastery',
      instructions:
          'Move beyond simple sentences using grammar correction, rearrangement puzzles, and style upgrades.',
      examples: [
        'Although the topic was challenging, she explained it effortlessly.',
        'Not only did he finish early, he also helped his classmates.',
      ],
    ),
  ];

  static const List<SvoExercise> svoExercises = [
    SvoExercise(
      id: 'svo-1',
      title: 'Morning Reading',
      subject: 'She',
      verb: 'reads',
      object: 'a book',
      prompt: 'Write a sentence about someone reading a book in the morning.',
      hint: 'Start with a person (He / She / I), add "reads" or "read", then "a book".',
      subjectKeywords: ['i', 'he', 'she', 'aarav', 'maya', 'student', 'we', 'they'],
      verbKeywords: ['read', 'reads', 'reading'],
      objectKeywords: ['book', 'newspaper', 'story', 'novel', 'article'],
      suggestedAnswer: 'She reads a book every morning before breakfast.',
    ),
    SvoExercise(
      id: 'svo-2',
      title: 'Cooking Dinner',
      subject: 'My mother',
      verb: 'cooks',
      object: 'delicious dinner',
      prompt: 'Describe a family member preparing dinner at home.',
      hint: 'Subject (My mother / My father / We) + Verb (cooks / prepares) + Object (dinner / a meal).',
      subjectKeywords: ['mother', 'father', 'mom', 'dad', 'we', 'i', 'sister', 'brother'],
      verbKeywords: ['cook', 'cooks', 'prepare', 'prepares', 'make', 'makes', 'cooked'],
      objectKeywords: ['dinner', 'food', 'meal', 'soup', 'rice', 'pasta'],
      suggestedAnswer: 'My mother cooks a delicious dinner for our family.',
    ),
    SvoExercise(
      id: 'svo-3',
      title: 'Playing Sports',
      subject: 'The students',
      verb: 'play',
      object: 'cricket',
      prompt: 'Write a sentence about friends or students playing a sport.',
      hint: 'Subject + play / played + sport name (cricket / football / badminton).',
      subjectKeywords: ['student', 'students', 'friends', 'they', 'we', 'boys', 'girls', 'team'],
      verbKeywords: ['play', 'plays', 'played', 'enjoy', 'love'],
      objectKeywords: ['cricket', 'football', 'soccer', 'tennis', 'badminton', 'basketball', 'game'],
      suggestedAnswer: 'The students play cricket together on the playground.',
    ),
    SvoExercise(
      id: 'svo-4',
      title: 'Learning a Language',
      subject: 'I',
      verb: 'practice',
      object: 'English sentences',
      prompt: 'Make a sentence about yourself learning or practicing English.',
      hint: 'Start with "I" + action verb (learn / practice / write) + object (English / sentences).',
      subjectKeywords: ['i', 'we', 'they', 'he', 'she'],
      verbKeywords: ['practice', 'learn', 'study', 'write', 'speak', 'build'],
      objectKeywords: ['english', 'sentences', 'words', 'grammar', 'speaking', 'language'],
      suggestedAnswer: 'I practice English sentences daily using Sentora.',
    ),
    SvoExercise(
      id: 'svo-5',
      title: 'Helping a Friend',
      subject: 'Rohan',
      verb: 'helped',
      object: 'his classmate',
      prompt: 'Write a sentence about someone helping a friend or classmate.',
      hint: 'Use a past or present verb: helps / helped / supports.',
      subjectKeywords: ['i', 'he', 'she', 'rohan', 'friend', 'we', 'they'],
      verbKeywords: ['help', 'helps', 'helped', 'assist', 'support', 'supports'],
      objectKeywords: ['friend', 'classmate', 'brother', 'sister', 'neighbor', 'teacher', 'me', 'him', 'her'],
      suggestedAnswer: 'Rohan helped his classmate with the mathematics homework.',
    ),
  ];

  static const List<EverydaySituation> everydaySituations = [
    EverydaySituation(
      id: 'intro',
      title: 'Self-Introduction',
      icon: Icons.badge_rounded,
      color: Color(0xFF4F46E5),
      description: 'Introduce yourself clearly in class, an interview, or when meeting someone new.',
      samples: [
        'Hello! My name is Ananya, and I am currently studying computer science.',
        'It is a pleasure to meet you. I enjoy reading books and learning new languages.',
        'I am passionate about teamwork and improving my communication skills.',
      ],
      usefulPhrases: ['My name is...', 'I am from...', 'Nice to meet you', 'I enjoy...'],
      practicePrompt: 'Write a 2–3 sentence self-introduction including your name, what you do, and a hobby.',
      keywords: ['name', 'am', 'enjoy', 'hobby', 'from', 'meet'],
      suggestedResponse:
          'Hello! My name is Rahul, and I am a college student from Pune. I enjoy photography and reading science books. Nice to meet you!',
    ),
    EverydaySituation(
      id: 'friends',
      title: 'Conversations with Friends',
      icon: Icons.people_rounded,
      color: Color(0xFF0D9488),
      description: 'Start casual, friendly conversations and respond naturally to invitations.',
      samples: [
        'Hey! How has your week been going so far?',
        'Would you like to grab a cup of coffee after class today?',
        'That sounds like a fantastic plan! Count me in.',
      ],
      usefulPhrases: ['How have you been?', 'Sounds great!', 'Catch up soon', 'What do you think?'],
      practicePrompt: 'Invite a friend to study or hang out this weekend in 2 friendly sentences.',
      keywords: ['weekend', 'would', 'meet', 'study', 'coffee', 'free'],
      suggestedResponse:
          'Hey Priya! Are you free this Saturday afternoon? We could meet at the café and review our notes together.',
    ),
    EverydaySituation(
      id: 'help',
      title: 'Asking for Help',
      icon: Icons.help_outline_rounded,
      color: Color(0xFFD97706),
      description: 'Request assistance politely at college, work, or in public places.',
      samples: [
        'Excuse me, could you please help me carry these books?',
        'I am having trouble with this problem. Would you mind explaining it?',
        'If you have a moment, I would really appreciate your advice.',
      ],
      usefulPhrases: ['Could you please...', 'Would you mind...', 'I would appreciate...', 'Excuse me...'],
      practicePrompt: 'Politely ask someone to explain a difficult topic or lend you a notebook.',
      keywords: ['could', 'please', 'help', 'would', 'explain', 'thank'],
      suggestedResponse:
          'Excuse me, could you please help me understand this chapter? I would really appreciate a quick explanation.',
    ),
    EverydaySituation(
      id: 'teachers',
      title: 'Speaking with Teachers',
      icon: Icons.school_rounded,
      color: Color(0xFF7C3AED),
      description: 'Communicate respectfully when asking questions or seeking feedback.',
      samples: [
        "Good morning, Professor. May I ask a quick question about today's lecture?",
        'Thank you for your feedback on my essay. I will revise it carefully.',
        'Could you please clarify the deadline for our upcoming project?',
      ],
      usefulPhrases: ["Good morning, Sir/Ma'am", 'May I ask...', 'Thank you for guiding me', 'Could you clarify...'],
      practicePrompt: 'Ask your teacher politely for feedback or clarification on an assignment.',
      keywords: ['may', 'please', 'assignment', 'question', 'thank', 'teacher'],
      suggestedResponse:
          "Good morning, Ma'am. May I ask for your feedback on my assignment draft? I want to make sure I am on the right track.",
    ),
    EverydaySituation(
      id: 'directions',
      title: 'Asking Directions',
      icon: Icons.directions_rounded,
      color: Color(0xFF0284C7),
      description: 'Ask for and understand clear directions when visiting an unfamiliar place.',
      samples: [
        'Excuse me, could you tell me how to reach the nearest metro station?',
        'Go straight for two blocks, then turn left at the traffic signal.',
        'Is the hospital within walking distance from here?',
      ],
      usefulPhrases: ['How do I get to...', 'Go straight ahead', 'Turn left/right at...', 'Is it far from here?'],
      practicePrompt: 'Ask a passerby politely how to get to the bus stop or bookstore.',
      keywords: ['excuse', 'where', 'way', 'reach', 'near', 'please'],
      suggestedResponse:
          'Excuse me, could you please tell me the way to the nearest bookstore? Is it far from here?',
    ),
    EverydaySituation(
      id: 'gratitude',
      title: 'Expressing Gratitude',
      icon: Icons.favorite_rounded,
      color: Color(0xFFDB2777),
      description: 'Say thank you warmly in both casual and formal settings.',
      samples: [
        'Thank you so much for taking the time to help me prepare!',
        'I truly appreciate your patience and thoughtful support.',
        'Thanks a lot! You really made my day easier.',
      ],
      usefulPhrases: ['Thank you so much for...', 'I truly appreciate...', 'That means a lot', 'I am grateful for...'],
      practicePrompt: 'Write a warm thank-you message to someone who helped you during an exam or busy day.',
      keywords: ['thank', 'appreciate', 'grateful', 'kind', 'help', 'support'],
      suggestedResponse:
          'Thank you so much for your help before my exam! I truly appreciate your patience and support.',
    ),
  ];

  static const List<GrammarTopic> grammarTopics = [
    GrammarTopic(
      id: 'nouns',
      title: 'Nouns',
      subtitle: 'People, places, things & ideas',
      color: Color(0xFF7C3AED),
      icon: Icons.category_rounded,
      explanation:
          'A noun names a person, place, object, or idea. Nouns can be common (city), proper (Mumbai), countable (apple), or uncountable (water, information).',
      rules: [
        'Capitalize proper nouns like India, Monday, and Sentora.',
        'Uncountable nouns (advice, luggage, water) do not take plural "-s".',
        'Some nouns have irregular plurals: child → children, person → people.',
      ],
      examples: [
        GrammarExample(sentence: 'The library is full of inspiring books.', highlight: 'library, books'),
        GrammarExample(sentence: 'Honesty builds lasting trust.', highlight: 'Honesty, trust'),
      ],
      exercises: [
        McqQuestion(
          id: 'g-n-1',
          level: 'Beginner',
          topic: 'Nouns',
          question: 'Which word is an uncountable noun?',
          options: ['Chair', 'Advice', 'Apple', 'Pencil'],
          correctIndex: 1,
          explanation: '"Advice" is uncountable — you say "some advice", not "advices".',
        ),
        McqQuestion(
          id: 'g-n-2',
          level: 'Beginner',
          topic: 'Nouns',
          question: 'Choose the proper noun: "Meera visited Delhi last week."',
          options: ['visited', 'last', 'Delhi', 'week'],
          correctIndex: 2,
          explanation: '"Delhi" is the specific name of a city, making it a proper noun.',
        ),
      ],
    ),
    GrammarTopic(
      id: 'pronouns',
      title: 'Pronouns',
      subtitle: 'Words that replace nouns',
      color: Color(0xFF2563EB),
      icon: Icons.person_outline_rounded,
      explanation:
          'Pronouns replace nouns to avoid repetition: subject pronouns (I, he, she, we, they), object pronouns (me, him, her, us, them), and possessive pronouns (mine, yours, theirs).',
      rules: [
        'Use subject pronouns before a verb (She sings well).',
        'Use object pronouns after a verb or preposition (Call him later).',
        'The pronoun "I" is always capitalized.',
      ],
      examples: [
        GrammarExample(sentence: 'Rina loves painting; she practices every Sunday.', highlight: 'she'),
        GrammarExample(sentence: 'The teacher gave us a helpful checklist.', highlight: 'us'),
      ],
      exercises: [
        McqQuestion(
          id: 'g-p-1',
          level: 'Beginner',
          topic: 'Pronouns',
          question: 'Choose the correct pronoun: "___ went to the science fair together."',
          options: ['Us', 'We', 'Our', 'Them'],
          correctIndex: 1,
          explanation: '"We" is a subject pronoun and comes before the verb "went".',
        ),
        McqQuestion(
          id: 'g-p-2',
          level: 'Beginner',
          topic: 'Pronouns',
          question: 'Fill in the blank: "Please send the notes to ___."',
          options: ['I', 'he', 'me', 'they'],
          correctIndex: 2,
          explanation: '"Me" is the object pronoun used after the preposition "to".',
        ),
      ],
    ),
    GrammarTopic(
      id: 'verbs',
      title: 'Verbs',
      subtitle: 'Action, state & helping words',
      color: Color(0xFF0D9488),
      icon: Icons.bolt_rounded,
      explanation:
          'Verbs express an action (run, write, build), a state of being (is, am, seem), or help another verb (can, have, will). Every complete sentence needs a verb.',
      rules: [
        'Add "-s" or "-es" to present simple verbs for he, she, and it.',
        "After \"did/didn't\" or modal verbs (can, should), use the base verb.",
        'Irregular verbs change form in past tense (go → went, write → wrote).',
      ],
      examples: [
        GrammarExample(sentence: 'He writes thoughtful articles for the magazine.', highlight: 'writes'),
        GrammarExample(sentence: 'They should arrive before noon.', highlight: 'should arrive'),
      ],
      exercises: [
        McqQuestion(
          id: 'g-v-1',
          level: 'Beginner',
          topic: 'Verbs',
          question: 'Choose the right verb: "She ___ to college by bus."',
          options: ['go', 'goes', 'going', 'gone'],
          correctIndex: 1,
          explanation: 'Singular subject "she" takes "goes" in the present simple.',
        ),
        McqQuestion(
          id: 'g-v-2',
          level: 'Intermediate',
          topic: 'Verbs',
          question: 'Select the correct past tense sentence:',
          options: [
            'He did not went home.',
            "He didn't go home.",
            "He didn't goes home.",
            'He not went home.'
          ],
          correctIndex: 1,
          explanation: 'After "didn\'t", always use the base form of the verb ("go").',
        ),
      ],
    ),
    GrammarTopic(
      id: 'adjectives',
      title: 'Adjectives',
      subtitle: 'Describing nouns & qualities',
      color: Color(0xFFD97706),
      icon: Icons.palette_rounded,
      explanation:
          'Adjectives describe or modify nouns by telling us which one, what kind, or how many. They make your writing vivid and clear.',
      rules: [
        'Usually placed before a noun (a confident speaker) or after "be" (She is confident).',
        'Avoid double comparatives like "more better" — just say "better".',
        'Order: opinion → size → age → color → material.',
      ],
      examples: [
        GrammarExample(sentence: 'We heard an inspiring speech in the auditorium.', highlight: 'inspiring'),
        GrammarExample(sentence: 'Today feels much brighter than yesterday.', highlight: 'brighter'),
      ],
      exercises: [
        McqQuestion(
          id: 'g-adj-1',
          level: 'Beginner',
          topic: 'Adjectives',
          question: 'Which sentence uses the comparative correctly?',
          options: [
            'This book is more better.',
            'This book is better.',
            'This book is best than that.',
            'This book is gooder.'
          ],
          correctIndex: 1,
          explanation: '"Better" is already the comparative form of "good".',
        ),
        McqQuestion(
          id: 'g-adj-2',
          level: 'Beginner',
          topic: 'Adjectives',
          question: 'Identify the adjective: "The calm river flowed slowly."',
          options: ['river', 'calm', 'flowed', 'slowly'],
          correctIndex: 1,
          explanation: '"Calm" describes the noun "river", so it is an adjective.',
        ),
      ],
    ),
    GrammarTopic(
      id: 'adverbs',
      title: 'Adverbs',
      subtitle: 'How, when & where actions happen',
      color: Color(0xFFDB2777),
      icon: Icons.speed_rounded,
      explanation:
          'Adverbs modify verbs, adjectives, or other adverbs. Many adverbs of manner end in "-ly" (quickly, politely, clearly).',
      rules: [
        'Adverbs describe verbs ("speaks fluently"), whereas adjectives describe nouns ("fluent speaker").',
        'Frequency adverbs (always, usually, often) usually sit before the main verb.',
        'Some adverbs do not end in "-ly": fast, well, hard, late.',
      ],
      examples: [
        GrammarExample(sentence: 'She answered every question politely.', highlight: 'politely'),
        GrammarExample(sentence: 'I usually revise my notes at night.', highlight: 'usually'),
      ],
      exercises: [
        McqQuestion(
          id: 'g-adv-1',
          level: 'Intermediate',
          topic: 'Adverbs',
          question: 'Choose the correct word: "He drives very ___."',
          options: ['careful', 'carefully', 'care', 'caring'],
          correctIndex: 1,
          explanation: 'Use the adverb "carefully" to describe how he performs "drives".',
        ),
        McqQuestion(
          id: 'g-adv-2',
          level: 'Beginner',
          topic: 'Adverbs',
          question: 'Which word is an adverb of frequency?',
          options: ['Bright', 'Always', 'Notebook', 'Across'],
          correctIndex: 1,
          explanation: '"Always" tells us how often an action occurs.',
        ),
      ],
    ),
    GrammarTopic(
      id: 'prepositions',
      title: 'Prepositions',
      subtitle: 'Time, place & direction links',
      color: Color(0xFF0284C7),
      icon: Icons.place_rounded,
      explanation:
          'Prepositions connect nouns or pronouns to other words, showing place (on, under, in), time (at, on, in), and direction (to, into, across).',
      rules: [
        'Time: "at" for exact times (at 7 PM), "on" for days/dates (on Monday), "in" for months/years (in June).',
        'Say "good at", "listen to", "reply to", and "married to".',
        'Do not add "about" after "discuss".',
      ],
      examples: [
        GrammarExample(sentence: 'Our workshop begins at 9:30 AM on Friday.', highlight: 'at, on'),
        GrammarExample(sentence: 'She is very good at solving puzzles.', highlight: 'at'),
      ],
      exercises: [
        McqQuestion(
          id: 'g-prep-1',
          level: 'Beginner',
          topic: 'Prepositions',
          question: 'Fill in the blank: "The meeting is scheduled ___ Monday."',
          options: ['in', 'on', 'at', 'by'],
          correctIndex: 1,
          explanation: 'Use "on" with specific days of the week.',
        ),
        McqQuestion(
          id: 'g-prep-2',
          level: 'Intermediate',
          topic: 'Prepositions',
          question: 'Choose the correct phrase:',
          options: ['Listen music', 'Listen to music', 'Listen at music', 'Listen on music'],
          correctIndex: 1,
          explanation: 'The verb "listen" always takes the preposition "to" before an object.',
        ),
      ],
    ),
    GrammarTopic(
      id: 'articles',
      title: 'Articles',
      subtitle: 'Mastering a, an & the',
      color: Color(0xFF16A34A),
      icon: Icons.text_fields_rounded,
      explanation:
          'Articles clarify whether a noun is general (a, an) or specific (the). Choosing between "a" and "an" depends on the opening sound.',
      rules: [
        'Use "a" before consonant sounds: a book, a university ("yoo" sound).',
        'Use "an" before vowel sounds: an apple, an hour (silent "h").',
        'Use "the" for unique or previously mentioned items: the sun, the book we bought.',
      ],
      examples: [
        GrammarExample(sentence: 'It took him an hour to write a unique essay.', highlight: 'an, a'),
        GrammarExample(sentence: 'The moon looked bright last night.', highlight: 'The'),
      ],
      exercises: [
        McqQuestion(
          id: 'g-art-1',
          level: 'Intermediate',
          topic: 'Articles',
          question: 'Choose the right article: "She is ___ honest leader."',
          options: ['a', 'an', 'the', 'none'],
          correctIndex: 1,
          explanation: '"Honest" starts with a silent "h" (vowel sound), so use "an".',
        ),
        McqQuestion(
          id: 'g-art-2',
          level: 'Intermediate',
          topic: 'Articles',
          question: 'Pick the correct option: "He studies at ___ university in Bengaluru."',
          options: ['a', 'an', 'those', 'any'],
          correctIndex: 0,
          explanation: '"University" starts with a consonant "y" sound, so use "a".',
        ),
      ],
    ),
    GrammarTopic(
      id: 'tenses',
      title: 'Tenses',
      subtitle: 'Past, present & future time',
      color: Color(0xFFEA580C),
      icon: Icons.schedule_rounded,
      explanation:
          'Verb tenses tell when an action happens: Present (habits, current facts), Past (completed actions), and Future (plans, predictions).',
      rules: [
        'Present Simple: routines & facts ("She reads daily").',
        'Past Simple: finished actions at a specific time ("Yesterday, I went shopping").',
        'Future Simple: "will + base verb" or "going to + base verb".',
      ],
      examples: [
        GrammarExample(sentence: 'We visited the museum last weekend.', highlight: 'visited (Past Simple)'),
        GrammarExample(sentence: 'They are preparing for the debate right now.', highlight: 'are preparing'),
      ],
      exercises: [
        McqQuestion(
          id: 'g-t-1',
          level: 'Beginner',
          topic: 'Tenses',
          question: 'Choose the correct tense: "Last year, we ___ to Jaipur."',
          options: ['travel', 'travelled', 'will travel', 'travelling'],
          correctIndex: 1,
          explanation: '"Last year" signals a completed past action, so use "travelled".',
        ),
        McqQuestion(
          id: 'g-t-2',
          level: 'Beginner',
          topic: 'Tenses',
          question: 'Which sentence is in the Present Continuous tense?',
          options: ['She plays chess.', 'She played chess.', 'She is playing chess.', 'She will play chess.'],
          correctIndex: 2,
          explanation: 'Present Continuous uses "am/is/are + verb-ing".',
        ),
      ],
    ),
  ];

  static const List<VocabWord> vocabularyWords = [
    VocabWord(id: 'v1', word: 'Polite', level: 'Beginner', pos: 'adjective', phonetic: '/pəˈlaɪt/', meaning: 'Showing good manners and respect toward others.', synonyms: ['courteous', 'respectful', 'kind'], antonyms: ['rude', 'impolite'], example: 'He gave a polite reply when asked for directions.'),
    VocabWord(id: 'v2', word: 'Curious', level: 'Beginner', pos: 'adjective', phonetic: '/ˈkjʊə.ri.əs/', meaning: 'Eager to know or learn something new.', synonyms: ['inquisitive', 'interested', 'eager'], antonyms: ['indifferent', 'uninterested'], example: 'Curious students always ask thoughtful questions in class.'),
    VocabWord(id: 'v3', word: 'Helpful', level: 'Beginner', pos: 'adjective', phonetic: '/ˈhelp.fəl/', meaning: 'Giving or ready to give useful assistance.', synonyms: ['supportive', 'useful', 'kind'], antonyms: ['unhelpful', 'useless'], example: 'Our librarian was very helpful in finding reference books.'),
    VocabWord(id: 'v4', word: 'Calm', level: 'Beginner', pos: 'adjective', phonetic: '/kɑːm/', meaning: 'Peaceful, quiet, and free from worry or anger.', synonyms: ['peaceful', 'relaxed', 'composed'], antonyms: ['anxious', 'agitated'], example: 'Take a deep breath and stay calm before your presentation.'),
    VocabWord(id: 'v5', word: 'Clear', level: 'Beginner', pos: 'adjective', phonetic: '/klɪər/', meaning: 'Easy to see, hear, or understand.', synonyms: ['plain', 'simple', 'obvious'], antonyms: ['confusing', 'unclear'], example: 'She wrote clear instructions for the entire group.'),
    VocabWord(id: 'v6', word: 'Improve', level: 'Beginner', pos: 'verb', phonetic: '/ɪmˈpruːv/', meaning: 'To make or become better than before.', synonyms: ['enhance', 'better', 'upgrade'], antonyms: ['worsen', 'decline'], example: 'Daily reading will steadily improve your sentence structure.'),
    VocabWord(id: 'v7', word: 'Brave', level: 'Beginner', pos: 'adjective', phonetic: '/breɪv/', meaning: 'Ready to face danger, fear, or difficult situations.', synonyms: ['courageous', 'bold', 'fearless'], antonyms: ['timid', 'cowardly'], example: 'It was brave of her to speak on stage for the first time.'),
    VocabWord(id: 'v8', word: 'Grateful', level: 'Beginner', pos: 'adjective', phonetic: '/ˈɡreɪt.fəl/', meaning: 'Feeling or showing thankfulness for kindness or help.', synonyms: ['thankful', 'appreciative'], antonyms: ['ungrateful'], example: "I am grateful for my teacher's patient guidance."),
    VocabWord(id: 'v9', word: 'Consistent', level: 'Intermediate', pos: 'adjective', phonetic: '/kənˈsɪs.tənt/', meaning: 'Acting or happening in the same steady way over time.', synonyms: ['steady', 'reliable', 'regular'], antonyms: ['inconsistent', 'irregular'], example: 'Consistent practice leads to lasting fluency.'),
    VocabWord(id: 'v10', word: 'Concise', level: 'Intermediate', pos: 'adjective', phonetic: '/kənˈsaɪs/', meaning: 'Giving lots of information clearly in just a few words.', synonyms: ['brief', 'succinct', 'short'], antonyms: ['wordy', 'lengthy'], example: 'Her email was concise, polite, and easy to follow.'),
    VocabWord(id: 'v11', word: 'Collaborate', level: 'Intermediate', pos: 'verb', phonetic: '/kəˈlæb.ə.reɪt/', meaning: 'To work jointly with others on a task or project.', synonyms: ['cooperate', 'partner', 'team up'], antonyms: ['compete', 'oppose'], example: 'Students collaborate in groups to solve real-world problems.'),
    VocabWord(id: 'v12', word: 'Essential', level: 'Intermediate', pos: 'adjective', phonetic: '/ɪˈsen.ʃəl/', meaning: 'Absolutely necessary and extremely important.', synonyms: ['vital', 'crucial', 'necessary'], antonyms: ['optional', 'unnecessary'], example: 'Active listening is essential for effective communication.'),
    VocabWord(id: 'v13', word: 'Confident', level: 'Intermediate', pos: 'adjective', phonetic: '/ˈkɒn.fɪ.dənt/', meaning: 'Feeling sure about your own abilities or qualities.', synonyms: ['assured', 'self-reliant', 'certain'], antonyms: ['shy', 'doubtful'], example: 'Preparation made him feel confident during the interview.'),
    VocabWord(id: 'v14', word: 'Adapt', level: 'Intermediate', pos: 'verb', phonetic: '/əˈdæpt/', meaning: 'To adjust smoothly to new conditions or surroundings.', synonyms: ['adjust', 'modify'], antonyms: ['resist', 'stagnate'], example: 'Good communicators adapt their tone to their audience.'),
    VocabWord(id: 'v15', word: 'Reliable', level: 'Intermediate', pos: 'adjective', phonetic: '/rɪˈlaɪ.ə.bəl/', meaning: 'Consistently good in quality and able to be trusted.', synonyms: ['dependable', 'trustworthy'], antonyms: ['unreliable'], example: 'My study partner is reliable and always finishes on time.'),
    VocabWord(id: 'v16', word: 'Clarify', level: 'Intermediate', pos: 'verb', phonetic: '/ˈklær.ɪ.faɪ/', meaning: 'To make a statement less confused and easier to understand.', synonyms: ['explain', 'simplify'], antonyms: ['confuse', 'obscure'], example: 'Could you clarify the second point in your presentation?'),
    VocabWord(id: 'v17', word: 'Articulate', level: 'Advanced', pos: 'adjective', phonetic: '/ɑːˈtɪk.jʊ.lət/', meaning: 'Able to speak fluently, clearly, and coherently.', synonyms: ['eloquent', 'expressive', 'fluent'], antonyms: ['hesitant', 'inarticulate'], example: 'She is an articulate speaker who engages every listener.'),
    VocabWord(id: 'v18', word: 'Resilient', level: 'Advanced', pos: 'adjective', phonetic: '/rɪˈzɪl.jənt/', meaning: 'Able to recover quickly from difficulties or setbacks.', synonyms: ['adaptable', 'determined', 'strong'], antonyms: ['fragile', 'vulnerable'], example: 'Resilient learners treat mistakes as stepping stones to mastery.'),
    VocabWord(id: 'v19', word: 'Eloquent', level: 'Advanced', pos: 'adjective', phonetic: '/ˈel.ə.kwənt/', meaning: 'Fluent, persuasive, and graceful in speaking or writing.', synonyms: ['expressive', 'persuasive'], antonyms: ['awkward'], example: 'His eloquent essay inspired the entire college community.'),
    VocabWord(id: 'v20', word: 'Pragmatic', level: 'Advanced', pos: 'adjective', phonetic: '/præɡˈmæt.ɪk/', meaning: 'Dealing with things sensibly and realistically.', synonyms: ['practical', 'realistic', 'sensible'], antonyms: ['idealistic', 'impractical'], example: 'We took a pragmatic approach to finish the project on schedule.'),
    VocabWord(id: 'v21', word: 'Meticulous', level: 'Advanced', pos: 'adjective', phonetic: '/məˈtɪk.jʊ.ləs/', meaning: 'Showing great attention to detail; very careful.', synonyms: ['thorough', 'precise', 'careful'], antonyms: ['careless', 'sloppy'], example: 'Meticulous proofreading eliminates small grammar errors.'),
    VocabWord(id: 'v22', word: 'Nuance', level: 'Advanced', pos: 'noun', phonetic: '/ˈnjuː.ɑːns/', meaning: 'A subtle difference in meaning, tone, or expression.', synonyms: ['subtlety', 'distinction'], antonyms: ['obviousness'], example: 'Reading widely teaches you the subtle nuance of English words.'),
    VocabWord(id: 'v23', word: 'Persuasive', level: 'Advanced', pos: 'adjective', phonetic: '/pəˈsweɪ.sɪv/', meaning: 'Good at convincing someone through reasoning.', synonyms: ['convincing', 'compelling'], antonyms: ['unconvincing', 'weak'], example: 'She presented a persuasive argument backed by evidence.'),
    VocabWord(id: 'v24', word: 'Alleviate', level: 'Advanced', pos: 'verb', phonetic: '/əˈliː.vi.eɪt/', meaning: 'To make suffering, stress, or a problem less severe.', synonyms: ['ease', 'reduce', 'relieve'], antonyms: ['worsen', 'aggravate'], example: 'Regular preparation helps alleviate public-speaking anxiety.'),
  ];

  static const List<PracticeTopic> practiceTopics = [
    PracticeTopic(
      id: 'my-family',
      title: 'My Family',
      color: Color(0xFFDB2777),
      icon: Icons.family_restroom_rounded,
      guidance: 'Describe who is in your family, what they do, and what makes your time together special.',
      starters: ['There are ... members in my family.', 'What I admire most about my family is...', 'Every weekend, we enjoy...'],
      keywords: ['supportive', 'together', 'respect', 'care', 'grateful'],
      sample: 'There are four members in my family: my parents, my younger sister, and me. My family is supportive and encourages me to pursue my goals with confidence. Every evening, we have dinner together and share stories from our day.',
    ),
    PracticeTopic(
      id: 'my-college',
      title: 'My College',
      color: Color(0xFF2563EB),
      icon: Icons.account_balance_rounded,
      guidance: 'Write about your campus, favourite subjects, teachers, library, or activities.',
      starters: ['My college is known for...', 'My favourite place on campus is...', 'I enjoy studying here because...'],
      keywords: ['campus', 'professors', 'library', 'projects', 'friends'],
      sample: 'My college has a peaceful green campus and a well-equipped library. The professors are approachable and guide us patiently during projects. Studying here has helped me build strong friendships and practical skills.',
    ),
    PracticeTopic(
      id: 'my-friends',
      title: 'My Friends',
      color: Color(0xFF0D9488),
      icon: Icons.diversity_3_rounded,
      guidance: 'Share how you met your friends, qualities you value in them, and a happy memory.',
      starters: ['My closest friends are...', 'A true friend always...', 'One unforgettable memory with them is...'],
      keywords: ['trustworthy', 'laughter', 'support', 'honest', 'memory'],
      sample: 'My friends bring positivity and laughter into my life. They are trustworthy, honest, and always ready to help during difficult exams. Spending quiet evenings chatting with them reminds me how lucky I am.',
    ),
    PracticeTopic(
      id: 'education',
      title: 'Education',
      color: Color(0xFF7C3AED),
      icon: Icons.school_rounded,
      guidance: 'Explain why education matters, what makes learning effective, and your learning goals.',
      starters: ['Education empowers people by...', "In today's world, lifelong learning is...", 'I believe good education focuses on...'],
      keywords: ['knowledge', 'skills', 'confidence', 'opportunity', 'growth'],
      sample: 'Education is much more than memorizing facts from textbooks. It builds critical thinking, communication skills, and self-confidence. With quality education, young people gain the opportunity to improve their communities.',
    ),
    PracticeTopic(
      id: 'technology',
      title: 'Technology',
      color: Color(0xFF0284C7),
      icon: Icons.devices_rounded,
      guidance: 'Discuss how technology helps students and daily life, plus one healthy habit for using it.',
      starters: ['Technology has transformed the way we...', 'One useful tool I rely on is...', 'However, it is important to balance...'],
      keywords: ['innovation', 'learning', 'connected', 'balance', 'digital'],
      sample: 'Modern technology has made learning faster and more accessible than ever before. Apps allow students to practice languages anywhere in the world. Still, maintaining a healthy balance between screen time and real-world conversations is essential.',
    ),
    PracticeTopic(
      id: 'environment',
      title: 'Environment',
      color: Color(0xFF16A34A),
      icon: Icons.eco_rounded,
      guidance: 'Describe why protecting nature matters and simple actions individuals can take every day.',
      starters: ['Protecting our environment is essential because...', 'Small daily habits like...', 'If everyone contributes...'],
      keywords: ['sustainability', 'recycle', 'trees', 'clean', 'future'],
      sample: 'A clean environment is vital for our health and the well-being of future generations. Small daily habits such as reducing plastic, saving electricity, and planting trees create a meaningful impact.',
    ),
    PracticeTopic(
      id: 'daily-routine',
      title: 'Daily Routine',
      color: Color(0xFFD97706),
      icon: Icons.wb_sunny_rounded,
      guidance: 'Walk through your morning, afternoon, and evening routine using clear time connectors.',
      starters: ['I usually wake up at...', 'In the afternoon, I focus on...', 'Before sleeping, I like to...'],
      keywords: ['morning', 'usually', 'exercise', 'study', 'evening'],
      sample: 'I usually wake up at 6:30 AM and go for a brisk walk to feel energized. During the day, I attend classes and complete my assignments on schedule. In the evening, I practice English sentences on Sentora.',
    ),
    PracticeTopic(
      id: 'favourite-hobby',
      title: 'My Favourite Hobby',
      color: Color(0xFFEA580C),
      icon: Icons.brush_rounded,
      guidance: 'Describe your favourite hobby, when you started it, and why it makes you happy.',
      starters: ['My favourite hobby is...', 'I started doing this when...', 'It relaxes my mind because...'],
      keywords: ['creative', 'relaxing', 'passion', 'practice', 'joy'],
      sample: 'My favourite hobby is sketching landscapes in my notebook. It is both creative and deeply relaxing after a busy week of classes. Whenever I draw, I feel a calm sense of joy.',
    ),
  ];

  static const List<RearrangementPuzzle> rearrangementPuzzles = [
    RearrangementPuzzle(id: 'r1', level: 'Easy', words: ['reads', 'every', 'book', 'She', 'a', 'day.'], answer: 'She reads a book every day.', hint: 'Start with "She".', explanation: 'Subject (She) + Verb (reads) + Object (a book) + Time (every day).'),
    RearrangementPuzzle(id: 'r2', level: 'Easy', words: ['is', 'blue.', 'The', 'sky', 'very'], answer: 'The sky is very blue.', hint: 'Start with "The sky".', explanation: 'Subject + linking verb (is) + adverb + adjective.'),
    RearrangementPuzzle(id: 'r3', level: 'Easy', words: ['to', 'walk', 'I', 'school.', 'morning', 'every'], answer: 'I walk to school every morning.', hint: 'Begin with "I walk".', explanation: 'Time phrases like "every morning" naturally go at the end.'),
    RearrangementPuzzle(id: 'r4', level: 'Easy', words: ['are', 'playing', 'park.', 'The', 'children', 'the', 'in'], answer: 'The children are playing in the park.', hint: 'Subject is "The children".', explanation: 'Present continuous: Subject + are + verb-ing + place.'),
    RearrangementPuzzle(id: 'r5', level: 'Medium', words: ['helps', 'daily', 'build', 'confidence.', 'English', 'Practicing'], answer: 'Practicing English daily helps build confidence.', hint: 'Start with "Practicing English daily".', explanation: 'A gerund phrase acts as the subject before "helps".'),
    RearrangementPuzzle(id: 'r6', level: 'Medium', words: ['you', 'tell', 'Could', 'the', 'me', 'library?', 'to', 'way'], answer: 'Could you tell me the way to the library?', hint: 'Begin with "Could".', explanation: 'Polite questions start with "Could you + base verb".'),
    RearrangementPuzzle(id: 'r7', level: 'Medium', words: ['visited', 'We', 'during', 'our', 'vacation.', 'museum', 'the'], answer: 'We visited the museum during our vacation.', hint: 'Start with "We visited".', explanation: 'Subject + past verb + object + time phrase.'),
    RearrangementPuzzle(id: 'r8', level: 'Medium', words: ['never', 'late', 'arrives', 'She', 'and', 'always', 'starts', 'early.'], answer: 'She never arrives late and always starts early.', hint: 'Frequency adverbs go before action verbs.', explanation: '"Never" and "always" sit right before "arrives" and "starts".'),
    RearrangementPuzzle(id: 'r9', level: 'Hard', words: ['he', 'Although', 'tired,', 'his', 'project.', 'finished', 'was', 'he'], answer: 'Although he was tired, he finished his project.', hint: 'Start with "Although".', explanation: '"Although" introduces a contrast clause followed by a comma.'),
    RearrangementPuzzle(id: 'r10', level: 'Hard', words: ['is', 'clear', 'to', 'communication', 'success.', 'key', 'Effective', 'and'], answer: 'Effective and clear communication is key to success.', hint: 'Pair adjectives before "communication".', explanation: 'Two adjectives modify the singular noun "communication".'),
    RearrangementPuzzle(id: 'r11', level: 'Hard', words: ['consistency,', 'With', 'fluency', 'becomes', 'achievable', 'for', 'everyone.'], answer: 'With consistency, fluency becomes achievable for everyone.', hint: 'Begin with "With consistency,".', explanation: 'An introductory prepositional phrase sets the condition.'),
    RearrangementPuzzle(id: 'r12', level: 'Hard', words: ['did', 'not', 'only', 'she', 'write', 'well,', 'she', 'also', 'spoke', 'clearly.'], answer: 'Not only did she write well, she also spoke clearly.', hint: 'Start with "Not only did...".', explanation: '"Not only" triggers inversion ("did she write") for emphasis.'),
  ];

  static const List<String> grammarCorrectionSamples = [
    'she go to college everyday and dont like waking up early',
    'i did not went to the market yesterday because i was tired',
    'he is good in english and explain me the topic clearly',
    'there is many peoples waiting outside for a honest teacher',
    'they is happy because she buyed more better notebooks',
  ];

  static const List<ImprovementExample> improvementExamples = [
    ImprovementExample(
      basic: 'This book is very good and it taught me a lot of things.',
      improved: 'This book is remarkable and taught me numerous valuable insights.',
      explanation: 'Replaced weak phrases ("very good", "a lot of things") with vivid, precise vocabulary.',
    ),
    ImprovementExample(
      basic: 'I am very tired but I will get my work done.',
      improved: 'I am exhausted; however, I will complete my work on schedule.',
      explanation: 'Upgraded "very tired" → "exhausted" and added the formal connector "however".',
    ),
    ImprovementExample(
      basic: 'He is very happy because his teacher gave him good feedback.',
      improved: 'He is delighted since his teacher offered impressive feedback.',
      explanation: 'Stronger adjective ("delighted") and natural pairing ("offered feedback").',
    ),
    ImprovementExample(
      basic: 'Help me with this stuff, I think it is very important.',
      improved: 'Could you please assist me with these materials? I believe they are essential.',
      explanation: 'Transformed an informal request into polite, professional English.',
    ),
    ImprovementExample(
      basic: 'The city is very big and very fast.',
      improved: 'The city is enormous and moves at a rapid pace.',
      explanation: 'Eliminated repeated "very" and added an idiomatic expression.',
    ),
  ];

  static const List<McqQuestion> quizQuestions = [
    McqQuestion(id: 'q1', level: 'Beginner', topic: 'Grammar', question: 'Choose the correct sentence:', options: ['She go to school daily.', 'She goes to school daily.', 'She going to school daily.', 'She gone to school daily.'], correctIndex: 1, explanation: 'With singular third-person "she", add "-es" to "go".'),
    McqQuestion(id: 'q2', level: 'Beginner', topic: 'Articles', question: 'Fill in the blank: "I ate ___ apple for breakfast."', options: ['a', 'an', 'the', 'none'], correctIndex: 1, explanation: '"Apple" starts with a vowel sound, so use "an".'),
    McqQuestion(id: 'q3', level: 'Beginner', topic: 'Vocabulary', question: 'Which word is a synonym for "polite"?', options: ['Rude', 'Courteous', 'Careless', 'Noisy'], correctIndex: 1, explanation: '"Courteous" means polite and showing good manners.'),
    McqQuestion(id: 'q4', level: 'Beginner', topic: 'Sentence Formation', question: 'Identify the subject in: "The dog chased the ball."', options: ['chased', 'the ball', 'The dog', 'ball'], correctIndex: 2, explanation: '"The dog" performs the action, so it is the subject.'),
    McqQuestion(id: 'q5', level: 'Beginner', topic: 'Tenses', question: 'Choose the past tense of "write":', options: ['writed', 'wrote', 'writing', 'writes'], correctIndex: 1, explanation: '"Write" is irregular; its simple past tense is "wrote".'),
    McqQuestion(id: 'q6', level: 'Beginner', topic: 'Grammar', question: 'Fill in the blank: "They ___ playing football now."', options: ['is', 'am', 'are', 'was'], correctIndex: 2, explanation: 'Plural subject "they" pairs with "are".'),
    McqQuestion(id: 'q7', level: 'Intermediate', topic: 'Grammar', question: 'Select the grammatically accurate sentence:', options: ["He didn't went to class.", "He didn't go to class.", "He didn't goes to class.", 'He not went to class.'], correctIndex: 1, explanation: 'After "didn\'t", always use the base verb ("go").'),
    McqQuestion(id: 'q8', level: 'Intermediate', topic: 'Prepositions', question: 'Choose the right preposition: "My sister is very good ___ painting."', options: ['in', 'on', 'at', 'with'], correctIndex: 2, explanation: 'Use "at" after "good" for skills or subjects.'),
    McqQuestion(id: 'q9', level: 'Intermediate', topic: 'Vocabulary', question: 'What does "concise" mean?', options: ['Long and repetitive', 'Clear and brief', 'Confusing and vague', 'Very loud'], correctIndex: 1, explanation: '"Concise" means expressing ideas clearly in few words.'),
    McqQuestion(id: 'q10', level: 'Intermediate', topic: 'Tenses', question: 'Fill in the blank: "By the time we arrived, the movie ___."', options: ['starts', 'had started', 'starting', 'will start'], correctIndex: 1, explanation: 'Past perfect ("had started") marks an earlier past event.'),
    McqQuestion(id: 'q11', level: 'Intermediate', topic: 'Articles', question: 'Pick the correct article: "He waited for ___ hour."', options: ['a', 'an', 'these', 'some'], correctIndex: 1, explanation: '"Hour" begins with a silent "h" (vowel sound), so use "an".'),
    McqQuestion(id: 'q12', level: 'Intermediate', topic: 'Sentence Formation', question: 'Which sentence is punctuated correctly?', options: ['although it rained we played outside', 'Although it rained, we played outside.', 'Although it rained we played, outside', 'Although, it rained we played outside.'], correctIndex: 1, explanation: 'Place a comma after an introductory dependent clause.'),
    McqQuestion(id: 'q13', level: 'Advanced', topic: 'Vocabulary', question: 'Which word describes someone who speaks fluently and persuasively?', options: ['Hesitant', 'Eloquent', 'Pragmatic', 'Timid'], correctIndex: 1, explanation: '"Eloquent" means graceful, fluent, and persuasive.'),
    McqQuestion(id: 'q14', level: 'Advanced', topic: 'Grammar', question: 'Choose the sentence with correct parallel structure:', options: ['She likes reading, swimming, and to paint.', 'She likes reading, swimming, and painting.', 'She likes to read, swimming, and paint.', 'She likes read, swim, and painting.'], correctIndex: 1, explanation: 'Match grammatical forms in lists (all "-ing" gerunds).'),
    McqQuestion(id: 'q15', level: 'Advanced', topic: 'Tenses', question: 'Fill in the blank: "If I ___ harder, I would have passed easily."', options: ['study', 'studied', 'had studied', 'will study'], correctIndex: 2, explanation: 'Third conditional uses "If + past perfect".'),
    McqQuestion(id: 'q16', level: 'Advanced', topic: 'Vocabulary', question: 'Choose the antonym of "resilient":', options: ['Strong', 'Fragile', 'Adaptable', 'Steady'], correctIndex: 1, explanation: '"Fragile" is the opposite of "resilient".'),
    McqQuestion(id: 'q17', level: 'Advanced', topic: 'Sentence Formation', question: 'Which sentence uses inversion correctly?', options: ['Not only she spoke well, she also inspired us.', 'Not only did she speak well, she also inspired us.', 'Not only she did speak well, she also inspired us.', 'Not only speaks she well, she also inspired us.'], correctIndex: 1, explanation: '"Not only" requires auxiliary-subject inversion ("did she speak").'),
    McqQuestion(id: 'q18', level: 'Advanced', topic: 'Grammar', question: 'Identify the error-free sentence:', options: ['Let us discuss about the new proposal.', 'Let us discuss the new proposal.', 'He returned back to his hometown.', 'She gave me many useful advices.'], correctIndex: 1, explanation: '"Discuss" does not need "about"; "return" omits "back"; "advice" is uncountable.'),
  ];

  static DailyChallengeBundle getDailyChallenge(DateTime date) {
    final dateKey =
        '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    var hash = 0;
    for (final code in dateKey.codeUnits) {
      hash = (hash * 31 + code) % 10000;
    }
    return DailyChallengeBundle(
      dateKey: dateKey,
      vocabWord: vocabularyWords[hash % vocabularyWords.length],
      grammarQuestion: quizQuestions[hash % quizQuestions.length],
      builderExercise: svoExercises[hash % svoExercises.length],
    );
  }
}
