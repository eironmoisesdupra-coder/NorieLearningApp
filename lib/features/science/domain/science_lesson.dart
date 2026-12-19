import 'numeric_answer.dart';

/// A lesson in the Science curriculum, following the Norie lesson template:
/// hook (with a guess) → goals → learn cards (with quick checks) → worked
/// example → your turn → common mistakes → cheat sheet → practice → mastery
/// check.
class ScienceLesson {
  const ScienceLesson({
    required this.id,
    required this.title,
    required this.minutes,
    required this.hook,
    required this.goals,
    required this.cards,
    required this.worked,
    required this.yourTurn,
    required this.mistakes,
    required this.recap,
    required this.practice,
    required this.mastery,
    this.daily = const [],
    this.speed = const [],
    this.guess,
    this.cheatSheet,
  });

  final String id;
  final String title;
  final int minutes;
  final String hook;
  final List<String> goals;
  final List<LearnCard> cards;
  final WorkedExample worked;
  final GuidedProblem yourTurn;
  final List<CommonMistake> mistakes;
  final String recap;
  final List<PracticeItem> practice;
  final List<PracticeItem> mastery;
  final List<ChoiceItem> daily;
  final List<ChoiceItem> speed;

  /// A quick, ungraded prediction on the hook screen.
  final HookGuess? guess;

  /// Formulas, tips and a fun fact shown before practice and from the lesson
  /// list. [recap] is its summary.
  final CheatSheet? cheatSheet;

  /// Mastery needs at least 80% on the mastery check.
  static bool isMastered(int correct, int total) =>
      total > 0 && correct * 5 >= total * 4;
}

class LearnCard {
  const LearnCard(this.title, this.body,
      {this.visual,
      this.figure,
      this.quickCheck,
      this.diagram = const [],
      this.openAtlas = false});
  final List<(String, String)> diagram;
  final bool openAtlas;
  final String title;
  final String body;

  /// Key of a built-in illustration (see science_visuals.dart).
  final String? visual;

  /// A real photo or illustration, bundled with the app, with its source.
  final LessonFigure? figure;

  /// An optional tap-to-reveal question about this card.
  final QuickCheck? quickCheck;
}

/// A photo or illustration shown under a lesson card. Every figure is bundled
/// (lessons work offline) and credits its author, license and source page.
/// Sources must allow reuse in a paid app: public domain, CC0, CC BY or
/// CC BY-SA. Record each file in assets/science/figures/ATTRIBUTION.md.
class LessonFigure {
  const LessonFigure({
    required this.asset,
    required this.caption,
    required this.alt,
    required this.author,
    required this.license,
    required this.source,
  });

  /// Path under assets/science/figures/.
  final String asset;

  /// What the learner should notice, tied to the card's idea.
  final String caption;

  /// Screen-reader description of the picture itself.
  final String alt;
  final String author;
  final String license;

  /// The page the image comes from (license and full-size original).
  final String source;
}

/// A one-line question with a tap-to-reveal answer. Not graded.
class QuickCheck {
  const QuickCheck(this.question, this.answer);
  final String question;
  final String answer;
}

/// "What's your guess?" on the hook screen. Every guess is fine: the reveal
/// explains the answer, and nothing is scored.
class HookGuess {
  const HookGuess(this.question, this.options, this.reveal, {this.correct = 0});
  final String question;
  final List<String> options;
  final int correct;
  final String reveal;
}

/// The lesson on one screen: key formulas, tips and tricks, and a fun fact.
class CheatSheet {
  const CheatSheet({
    required this.formulas,
    required this.tips,
    this.funFact,
  });

  /// Label and formula pairs, like ('Density', 'd = m ÷ V').
  final List<(String, String)> formulas;

  /// Shortcuts, memory tricks and exam tips.
  final List<String> tips;
  final String? funFact;
}

class WorkedExample {
  const WorkedExample(
      {required this.problem, required this.steps, required this.answer});
  final String problem;
  final List<String> steps;
  final String answer;
}

class GuidedProblem {
  const GuidedProblem({required this.hints, required this.item});
  final List<String> hints;
  final PracticeItem item;
}

class CommonMistake {
  const CommonMistake(this.wrong, this.right);
  final String wrong;
  final String right;
}

sealed class PracticeItem {
  const PracticeItem(this.prompt, this.explanation);
  final String prompt;
  final String explanation;
}

class ChoiceItem extends PracticeItem {
  const ChoiceItem(super.prompt, this.options, super.explanation,
      {this.correct = 0, this.corrections = const {}});

  final Map<int, String> corrections;

  /// Options in authored order; the player shuffles them.
  final List<String> options;
  final int correct;
}

class NumericItem extends PracticeItem {
  const NumericItem(super.prompt, this.key, super.explanation,
      {this.unit = ''});
  final NumericKey key;
  final String unit;
}

class ScienceUnit {
  const ScienceUnit(this.title, this.summary,
      {this.period, this.lessons = const [], this.planned = const []});
  final String? period;
  final String title;
  final String summary;
  final List<ScienceLesson> lessons;

  /// Titles of lessons that are planned but not written yet. They show as
  /// locked "coming soon" placeholders.
  final List<String> planned;
  bool get available => lessons.isNotEmpty;
}

class ScienceCourse {
  const ScienceCourse(this.title, this.subtitle, this.units);
  final String title;
  final String subtitle;
  final List<ScienceUnit> units;
}
