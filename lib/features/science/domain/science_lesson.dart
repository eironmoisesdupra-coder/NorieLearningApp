import 'numeric_answer.dart';

/// A lesson in the Science curriculum, following the Norie lesson template:
/// hook → goals → learn cards → worked example → your turn → common mistakes
/// → recap → practice → mastery check.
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

  /// Mastery needs at least 80% on the mastery check.
  static bool isMastered(int correct, int total) =>
      total > 0 && correct * 5 >= total * 4;
}

class LearnCard {
  const LearnCard(this.title, this.body, {this.visual});
  final String title;
  final String body;

  /// Key of a built-in illustration (see science_visuals.dart).
  final String? visual;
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
      {this.correct = 0});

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
  const ScienceUnit(this.title, this.summary, {this.lessons = const []});
  final String title;
  final String summary;
  final List<ScienceLesson> lessons;
  bool get available => lessons.isNotEmpty;
}

class ScienceCourse {
  const ScienceCourse(this.title, this.subtitle, this.units);
  final String title;
  final String subtitle;
  final List<ScienceUnit> units;
}
