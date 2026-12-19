import '../domain/numeric_answer.dart';
import '../domain/science_lesson.dart';
import 'physical_sciences.dart' show motionLessons;

part 'physics_mechanics.dart';
part 'physics_waves_heat.dart';
part 'physics_electromagnetism.dart';
part 'physics_light_matter.dart';

final List<ScienceCourse> physicsPath = [
  ScienceCourse('Physics 1', 'Measurement, motion and mechanics', [
    ScienceUnit('Measurement and Vectors',
        'Convert SI readings and resolve motion along perpendicular axes.',
        period: 'Q1', lessons: [_measurement, _vectors]),
    ScienceUnit('Motion in One Dimension',
        'Track journeys, read motion graphs and predict free fall.',
        period: 'Q1', lessons: [...motionLessons, _fall]),
    ScienceUnit('Motion in Two Dimensions',
        'Build a coordinate system and follow motion on a line, in flight and around a bend.',
        period: 'Q1', lessons: [_ball, _circle, _relative]),
    ScienceUnit('Forces and Conservation',
        'Predict changes in motion using forces, energy and momentum.',
        period: 'Q2',
        lessons: [_newton, _energy, _momentum, _rotation, _oscillation]),
  ]),
  ScienceCourse('Physics 2', 'Gravity, fluids, waves and thermal physics', [
    ScienceUnit('Orbits, Fluids and Waves',
        'Connect orbital motion, flowing water and travelling disturbances to measurable quantities.',
        period: 'Q3', lessons: [_gravity, _buoyancy, _flow, _waves, _sound]),
    ScienceUnit('Heat and Thermodynamics',
        'Track energy as materials expand, change state and do work.',
        period: 'Q4', lessons: [_heat, _calorimetry, _gas, _thermo]),
  ]),
  ScienceCourse('Physics 3', 'Electricity and magnetism', [
    ScienceUnit('Electric Fields and Circuits',
        'Follow charges from static fields to energy storage and current in networks.',
        period: 'Term 1',
        lessons: [
          _charge,
          _flux,
          _potential,
          _capacitors,
          _current,
          _circuits
        ]),
    ScienceUnit('Magnetic Fields and Induction',
        'Connect moving charges to magnetic forces, fields and induced voltage.',
        period: 'Term 2', lessons: [_magnetic, _sources, _induction]),
  ]),
  ScienceCourse('Physics 4', 'Light and modern physics', [
    ScienceUnit('Alternating Current, Radiation and Rays',
        'Read a sinusoidal signal, compare electromagnetic waves and trace images.',
        period: 'Term 2', lessons: [_ac, _spectrum, _rays]),
    ScienceUnit('Wave Optics and Modern Physics',
        'Explain interference, moving clocks, photons and changes within atoms.',
        period: 'Term 3',
        lessons: [_optics, _relativity, _quantum, _atom, _decay]),
  ]),
];

typedef _Pair = (String, String);

ChoiceItem _q(String prompt, String answer, String b, String c, String why) =>
    ChoiceItem(prompt, [answer, b, c], why);

NumericItem _n(String prompt, num answer, String unit, String why) =>
    NumericItem(prompt, NumericKey(answer.toDouble()), why, unit: unit);

ScienceLesson _topic(
  String id,
  String title,
  String hook,
  ChoiceItem prediction,
  _Pair goals,
  _Pair first,
  _Pair check1,
  List<_Pair> diagram,
  _Pair second,
  _Pair check2,
  List<_Pair> formulas,
  String problem,
  List<String> steps,
  String result,
  List<String> hints,
  PracticeItem guided,
  _Pair error,
  String recap, {
  required List<PracticeItem> practice,
  required List<PracticeItem> mastery,
  required List<ChoiceItem> daily,
  required List<ChoiceItem> speed,
}) =>
    ScienceLesson(
      id: 'physics$id',
      title: title,
      minutes: 14,
      hook: hook,
      guess: HookGuess(
          prediction.prompt, prediction.options, prediction.explanation,
          correct: prediction.correct),
      goals: [goals.$1, goals.$2],
      cards: [
        LearnCard(first.$1, first.$2,
            diagram: diagram, quickCheck: QuickCheck(check1.$1, check1.$2)),
        LearnCard(second.$1, second.$2,
            quickCheck: QuickCheck(check2.$1, check2.$2)),
      ],
      worked: WorkedExample(problem: problem, steps: steps, answer: result),
      yourTurn: GuidedProblem(hints: hints, item: guided),
      mistakes: [CommonMistake(error.$1, error.$2)],
      recap: recap,
      cheatSheet: CheatSheet(formulas: formulas, tips: [error.$2]),
      practice: practice,
      mastery: mastery,
      daily: daily,
      speed: speed,
    );
