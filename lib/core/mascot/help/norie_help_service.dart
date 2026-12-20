import '../norie_app_context.dart';
import 'norie_help_models.dart';

class NorieHelpService {
  NorieHelpService._();

  static final NorieHelpService instance = NorieHelpService._();

  Future<NorieHelpResponse> answer(NorieHelpRequest request) async {
    final raw = request.text.trim();
    if (raw.isEmpty) {
      return const NorieHelpResponse(
        kind: NorieHelpResponseKind.validation,
        text: 'Type a question and I’ll help you find the right place.',
      );
    }

    final query =
        raw.toLowerCase().replaceAll(RegExp('[^a-z0-9]+'), ' ').trim();
    final destination = _classify(query);
    if (destination != null) {
      final intent = _intents[destination]!;
      return NorieHelpResponse(
          kind: NorieHelpResponseKind.appHelp,
          text: intent.reply,
          quickActions: [
            NorieHelpQuickAction(label: intent.label, destination: destination)
          ]);
    }

    if (query.contains('credit') || RegExp(r'\bxp\b').hasMatch(query)) {
      return const NorieHelpResponse(
        kind: NorieHelpResponseKind.appHelp,
        text:
            'XP tracks your learning progress and levels. Credits are Norie’s spendable reward currency, earned from eligible lessons, challenges, and other milestones.',
      );
    }

    if (query.contains('tutorial') || query.contains('guide me')) {
      return const NorieHelpResponse(
        kind: NorieHelpResponseKind.appHelp,
        text:
            'Start the complete app guide, then use Contents to search or jump to any section. It covers lessons, quizzes, AI Study, anatomy, progress, accounts, settings, and offline use.',
        quickActions: [
          NorieHelpQuickAction(
            label: 'Start Tutorial',
            destination: NorieHelpDestination.replayTutorial,
          ),
        ],
      );
    }

    if (query.contains('anatom')) {
      return const NorieHelpResponse(
        kind: NorieHelpResponseKind.appHelp,
        text:
            'The Anatomy Lab lets you explore body systems in 3D, rotate and zoom the model, and practice identification.',
        quickActions: [
          NorieHelpQuickAction(
            label: 'Open Anatomy Lab',
            destination: NorieHelpDestination.anatomy,
          ),
        ],
      );
    }

    if (query.contains('challenge') || query.contains('speed quiz')) {
      return const NorieHelpResponse(
        kind: NorieHelpResponseKind.appHelp,
        text:
            'Challenges are short practice runs. Daily Challenge focuses on steady progress, while Speed Quiz adds a timer.',
        quickActions: [
          NorieHelpQuickAction(
            label: 'Go to Challenges',
            destination: NorieHelpDestination.challenges,
          ),
        ],
      );
    }

    if (query.contains('ai study') ||
        query.contains('study set') ||
        query.contains('upload notes') ||
        query.contains('generate question')) {
      return const NorieHelpResponse(
        kind: NorieHelpResponseKind.appHelp,
        text:
            'AI Study can turn your notes or supported files into practice questions and flashcards grounded in your source.',
        quickActions: [
          NorieHelpQuickAction(
            label: 'Open AI Study',
            destination: NorieHelpDestination.aiStudy,
          ),
        ],
      );
    }

    if (_isContextHelp(query)) {
      return NorieHelpResponse(
        kind: NorieHelpResponseKind.appHelp,
        text: _contextHelp(request.context.area),
        quickActions: _contextActions(request.context.area),
      );
    }

    if (_looksLikeLearningQuestion(query)) {
      return const NorieHelpResponse(
        kind: NorieHelpResponseKind.learningRedirect,
        text:
            'That’s a learning question. Use AI Study so I can answer from your lesson or source material instead of guessing.',
        quickActions: [
          NorieHelpQuickAction(
            label: 'Open AI Study',
            destination: NorieHelpDestination.aiStudy,
          ),
        ],
      );
    }

    return NorieHelpResponse(
      kind: NorieHelpResponseKind.appHelp,
      text:
          'I can help with navigation, XP and Credits, quizzes, Anatomy Lab, AI Study, tutorials, or what to do in ${_areaLabel(request.context.area)}.',
      quickActions: _contextActions(request.context.area),
    );
  }

  static const _intents = {
    NorieHelpDestination.progress: (
      label: 'Open Progress',
      reply:
          'Progress shows your mastery and streak. Scroll down for trophies and achievements.',
      examples: [
        'progress',
        'achievements',
        'badges',
        'streak',
        'mastery',
        'trophies',
        'stats',
        'scores',
        'rank'
      ]
    ),
    NorieHelpDestination.settings: (
      label: 'Open Settings',
      reply:
          'In Settings, choose Sound & music, Accessibility, Exam goal & reminder, or App & progress for backups.',
      examples: [
        'settings',
        'sound',
        'volume',
        'music',
        'mute',
        'audio',
        'sfx',
        'accessibility',
        'backup',
        'back up',
        'restore',
        'reminder',
        'text size',
        'motion',
        'updates'
      ]
    ),
    NorieHelpDestination.account: (
      label: 'Open Account',
      reply: 'Open Account to sign in or manage your learner account.',
      examples: ['account', 'login', 'log in', 'sign in', 'sign up', 'password']
    ),
    NorieHelpDestination.profile: (
      label: 'Open Profile',
      reply:
          'Open Profile, then Profile studio to change your picture or explore your collection.',
      examples: ['profile', 'avatar', 'picture', 'collection', 'photo']
    ),
    NorieHelpDestination.home: (
      label: 'Go Home',
      reply: 'Home shows your daily goal and where to continue studying.',
      examples: ['home', 'dashboard', 'main screen']
    ),
    NorieHelpDestination.learn: (
      label: 'Open Learn',
      reply:
          'In Learn, choose your science subject and grade to find your plan, starting check and lessons.',
      examples: [
        'learn',
        'lessons',
        'subjects',
        'biology',
        'chemistry',
        'physics',
        'earth and space',
        'starting check',
        'science plan',
        'courses',
        'roadmap'
      ]
    ),
  };

  static NorieHelpDestination? _classify(String query) {
    final words = query.split(' ').take(64).toSet();
    if (words.intersection({
          'tutorial',
          'anatomy',
          'challenge',
          'challenges',
          'credits'
        }).isNotEmpty ||
        query.contains('ai study') ||
        query.contains('study set') ||
        query.contains('speed quiz')) {
      return null;
    }
    if (RegExp(r'^(explain|teach me|solve|what is|what are|why|how does) ')
            .hasMatch(query) &&
        words.intersection({'biology', 'chemistry', 'physics'}).isNotEmpty) {
      return null;
    }
    var best = .69;
    NorieHelpDestination? result;
    for (final entry in _intents.entries) {
      for (final example in entry.value.examples) {
        if (example.contains(' ')) {
          if (' $query '.contains(' $example ')) return entry.key;
          continue;
        }
        for (final word in words) {
          if (word == example || '${word}s' == example) return entry.key;
          if (word.length < 5 || (word.length - example.length).abs() > 1) {
            continue;
          }
          final score = _similarity(word, example);
          if (score > best) {
            best = score;
            result = entry.key;
          }
        }
      }
    }
    return result;
  }

  static double _similarity(String word, String example) {
    Set<String> pairs(String value) => {
          for (var index = 1; index < value.length; index++)
            value.substring(index - 1, index + 1)
        };
    final input = pairs(word);
    final target = pairs(example);
    return 2 *
        input.intersection(target).length /
        (input.length + target.length);
  }

  static bool _isContextHelp(String query) {
    return query.contains('what can i do') ||
        query.contains('what do i do') ||
        query.contains('where am i') ||
        query.contains('help here') ||
        query.contains('how do i use this') ||
        query.contains('navigate');
  }

  static bool _looksLikeLearningQuestion(String query) {
    return query.startsWith('explain ') ||
        query.startsWith('teach me ') ||
        query.startsWith('quiz me ') ||
        query.startsWith('why ') ||
        query.startsWith('how does ') ||
        query.startsWith('how do ') ||
        query.startsWith('what is ') ||
        query.startsWith('what are ') ||
        query.startsWith('solve ');
  }

  static String _contextHelp(NorieAppArea area) {
    return switch (area) {
      NorieAppArea.home =>
        'Home shows your progress, current learning path, and shortcuts into the main Norie areas.',
      NorieAppArea.learn =>
        'Learn is where you choose subjects, open Anatomy Lab, or create practice with AI Study.',
      NorieAppArea.challenge =>
        'Challenge is for Daily Challenge and Speed Quiz sessions that build XP and mastery.',
      NorieAppArea.progress =>
        'Progress summarizes your XP, levels, mastery, streaks, and learning history.',
      NorieAppArea.profile =>
        'Profile contains your learner identity, achievements, rank, inventory, and account-related options.',
      NorieAppArea.lesson =>
        'This lesson teaches the topic before you move into active recall and quiz practice.',
      NorieAppArea.anatomy =>
        'In Anatomy Lab you can select systems, manipulate the 3D model, inspect structures, and start identification practice.',
      NorieAppArea.study =>
        'AI Study lets you create, review, and practice study sets based on your own source material.',
      NorieAppArea.quiz =>
        'Choose your answer, check it, review the explanation, then continue. Norie reacts without blocking your controls.',
      NorieAppArea.results =>
        'Results summarizes your score, XP, rewards, and review options.',
      NorieAppArea.tutorial =>
        'Tutorial mode guides you through a feature step by step and can be replayed later.',
      NorieAppArea.help =>
        'Help mode answers questions about Norie Learning and routes study questions to AI Study.',
      NorieAppArea.unknown =>
        'I can help you find lessons, AI Study, Anatomy Lab, challenges, progress, or profile features.',
    };
  }

  static List<NorieHelpQuickAction> _contextActions(NorieAppArea area) {
    return switch (area) {
      NorieAppArea.learn => const [
          NorieHelpQuickAction(
            label: 'Open AI Study',
            destination: NorieHelpDestination.aiStudy,
          ),
          NorieHelpQuickAction(
            label: 'Open Anatomy Lab',
            destination: NorieHelpDestination.anatomy,
          ),
        ],
      NorieAppArea.challenge => const [
          NorieHelpQuickAction(
            label: 'Go to Challenges',
            destination: NorieHelpDestination.challenges,
          ),
        ],
      _ => const [],
    };
  }

  static String _areaLabel(NorieAppArea area) => area.name;
}
