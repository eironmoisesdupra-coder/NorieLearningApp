part of 'physical_sciences.dart';

typedef _Row = (String, String);
typedef _Case = (String, String, String, String);

ChoiceItem _eq(String prompt, String answer, String b, String c, String why) =>
    ChoiceItem(prompt, [answer, b, c], why);

ScienceUnit _earthUnit(
  String id,
  String period,
  String unit,
  String title, {
  required List<String> goals,
  required ChoiceItem opener,
  required List<_Row> cards,
  String? secondCardVisual,
  required List<_Row> diagram,
  required List<_Row> checks,
  required _Case example,
  required (String, String, ChoiceItem) guided,
  required List<_Row> mistakes,
  required String recap,
  required List<ChoiceItem> practice,
  required List<ChoiceItem> mastery,
  required List<ChoiceItem> daily,
  required List<ChoiceItem> speed,
}) {
  final lesson = ScienceLesson(
    id: id,
    title: title,
    minutes: 12,
    hook: example.$1,
    guess: HookGuess(opener.prompt, opener.options, opener.explanation),
    goals: goals,
    cards: [
      for (final (i, card) in cards.indexed)
        LearnCard(card.$1, card.$2,
          visual: i == 1 ? secondCardVisual : null,
            diagram: i == 1 ? diagram : const [],
            quickCheck: i < checks.length
                ? QuickCheck(checks[i].$1, checks[i].$2)
                : null),
    ],
    worked: WorkedExample(
        problem: example.$1,
        steps: [example.$2, example.$3],
        answer: example.$4),
    yourTurn: GuidedProblem(hints: [guided.$1, guided.$2], item: guided.$3),
    mistakes: [for (final pair in mistakes) CommonMistake(pair.$1, pair.$2)],
    recap: recap,
    cheatSheet: CheatSheet(
        formulas: diagram,
        tips: [
          for (final pair in mistakes) pair.$2,
          example.$4,
        ],
        funFact: checks.last.$2),
    practice: practice,
    mastery: mastery,
    daily: daily,
    speed: speed,
  );
  return ScienceUnit(unit, goals.first, period: period, lessons: [lesson]);
}
