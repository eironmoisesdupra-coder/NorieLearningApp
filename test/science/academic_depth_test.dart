import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/features/science/data/chemistry_catalog.dart';
import 'package:norie_learning/features/science/data/lesson_exam.dart';
import 'package:norie_learning/features/science/data/science_extensions.dart';
import 'package:norie_learning/features/science/data/science_review.dart';
import 'package:norie_learning/features/science/domain/numeric_answer.dart';
import 'package:norie_learning/features/science/domain/science_lesson.dart';

ScienceLesson lesson(String id) => ScienceCatalog.locate(id)!.lesson;

String guidedAnswer(String id) {
  final item = lesson(id).yourTurn.item as ChoiceItem;
  return item.options[item.correct];
}

void main() {
  test('key terms appear before their check or guided task', () {
    for (final (id, count, terms) in [
      ('bio2.systems.circulation', 1, ['veins return', 'left atrium']),
      ('bio2.regulation.kidney', 1, ['filtrate', 'glucose']),
      ('bio4.evolution.speciation', 1, ['prezygotic', 'postzygotic']),
      ('earth1.resources.water', 2, ['infiltration', 'entering soil']),
      ('earth1.materials.rocks', 2, ['sedimentary', 'metamorphic']),
      ('physics2.thermal.gases', 2, ['isothermal', 'temperature fixed']),
      ('physics2.waves.standing', 2, ['fundamental', 'one loop']),
      ('chem3.solubility.thresholds', 2, ['spectator', 'dilution']),
    ]) {
      final teaching = lesson(id)
          .cards
          .take(count)
          .map((card) => card.body)
          .join(' ')
          .toLowerCase();
      for (final term in terms) {
        expect(teaching, contains(term), reason: id);
      }
    }
  });

  test('typed calculations include words beyond bare arithmetic', () {
    final arithmetic = RegExp(r'^[\d\s.,()×÷+*/^−=-]+$');
    for (final card in ReviewCard.byId.values) {
      if (card.item is! NumericItem) continue;
      final feedback = card.item.explanation.trim();
      expect(feedback, isNotEmpty, reason: card.id);
      expect(arithmetic.hasMatch(feedback), isFalse, reason: card.id);
    }
  });

  test('replacement exams use taught models and in-scope coaching', () {
    String answer(String id, int index) {
      final item = ReviewCard.byId[lessonExamId(id, index)]!.item as ChoiceItem;
      return item.options[item.correct];
    }

    for (final id in independentCaseTopics.keys) {
      expect(lessonSkill(lesson(id)), lesson(id).goals.join(' '));
    }
    const salts = 'chem3.solubility.thresholds';
    final product = (0.020 / 2) * math.pow(0.010 / 2, 2);
    expect(product, greaterThan(1e-7));
    expect(answer(salts, 0), 'Precipitation is favored');
    expect(answer(salts, 1), '5 × 10⁻⁶ M');
    const waves = 'physics2.waves.standing';
    expect(answer(waves, 0), '${(90 / (2 * 1.5)).round()} Hz');
    expect(answer(waves, 1), 'Wavelength halves and frequency doubles');
    const galaxies = 'earth4.cosmos.galaxies';
    expect(answer(galaxies, 0), '${70 * 60} km/s');
    expect(answer(galaxies, 1),
        'Nearly flat outer rotation speeds; distant supernova observations');
  });

  test('fixed gas amount conserves PV/T across both state changes', () {
    const id = 'chem2.gases.laws';
    final answer = double.parse(guidedAnswer(id).split(' ').first);
    expect(200 * answer / (87 + 273), closeTo(100 * 5 / (27 + 273), 1e-9));
  });

  test('yield uses the smaller product capacity and consistent units', () {
    const id = 'chem2.reactions.yield';
    final theoreticalMass = math.min(3, 4 / 2) * 100;
    final worked = lesson(id).worked.answer;
    expect(worked, contains('${theoreticalMass.round()} g'));
    expect(worked, contains('${(16000 / theoreticalMass).round()}%'));
    final possibleC = math.min(8 * 3 / 2, 3 * 3);
    expect(guidedAnswer(id), '${(100 * 7.2 / possibleC).round()}%');
  });

  test('Gibbs boundary puts negative free energy on the correct side', () {
    double gibbsJ(double temperature) => 20000 - temperature * 50;
    final boundary = 20000 / 50;
    final side = gibbsJ(boundary + 1) < 0 ? 'Above' : 'Below';
    expect(guidedAnswer('chem2.thermo.gibbs'), '$side ${boundary.round()} K');
  });

  test('compression changes the quotient, not the equilibrium constant', () {
    const id = 'chem3.equilibrium.direction';
    final expandedQ = (2 / 2) / math.pow(0.5 / 2, 2);
    expect(lesson(id).worked.answer,
        contains(expandedQ > 8 ? 'reverse' : 'forward'));
    final compressedQ = (0.30 * 2) / (0.20 * 2 * 0.50 * 2);
    expect(guidedAnswer(id), compressedQ < 3 ? 'Forward' : 'Reverse');
  });

  test('buffer pH uses post-neutralization amounts', () {
    const acid = 55 * 0.20;
    const base = 50 * 0.20;
    final hydronium = 1e-4 * (acid - base) / base;
    final ph = -math.log(hydronium) / math.ln10;
    expect(double.parse(guidedAnswer('chem3.acidbase.buffers')),
        closeTo(ph, 1e-9));
  });

  test('equal-volume dilution changes the MX₂ saturation prediction', () {
    final undiluted = 0.010 * math.pow(0.008, 2);
    final afterMixing = undiluted / math.pow(2, 3);
    expect(undiluted, greaterThan(1e-7));
    expect(afterMixing, lessThan(1e-7));
    expect(guidedAnswer('chem3.solubility.thresholds'), 'Unsaturated');
  });

  test('cell voltage and electrolysis use the electron count twice separately',
      () {
    const id = 'chem3.electrochemistry.cells';
    final logQ = math.log(0.010 / 0.00010) / math.ln10;
    final voltage = 0.34 - (-0.76) - 0.0592 * logQ / 2;
    expect(
        lesson(id).worked.answer, contains('${voltage.toStringAsFixed(2)} V'));
    final amount = double.parse(guidedAnswer(id).split(' ').first);
    expect(amount * 2 * 96500, closeTo(1.93 * 25 * 60, 1e-9));
  });

  test('atom economy and recovery use distinct mass denominators', () {
    final economy = (100 * 200 / (200 + 50)).round();
    final yieldPercent = (100 * 150 / 200).round();
    expect(guidedAnswer('chem4.biomolecules.links'),
        '$economy% and $yieldPercent%');
  });

  test('carrier probability conditions on the observed phenotype', () {
    final unshaded = [
      for (final a in ['A', 'a'])
        for (final b in ['A', 'a'])
          if ('$a$b' != 'aa') '$a$b',
    ];
    final transmissions = unshaded.expand((g) => g.split(''));
    final probability =
        transmissions.where((a) => a == 'a').length / transmissions.length;
    final fraction = guidedAnswer('bio3.inheritance.mendel')
        .split('/')
        .map(int.parse)
        .toList();
    expect(fraction.first / fraction.last, closeTo(probability, 1e-9));
  });

  test('expected heterozygotes exclude both homozygous groups', () {
    final p = 1 - math.sqrt(0.04);
    final expected = 250 * (1 - p * p - 0.04);
    expect(int.parse(guidedAnswer('bio4.evolution.frequencies')),
        expected.round());
  });

  test('density uses final area; feeding efficiencies compound', () {
    final finalCount = 180 - 24 - 16 + 12 + 8;
    expect(guidedAnswer('bio4.ecology.populations'),
        '${finalCount ~/ 4} birds/km²');
    final production = 2000 * 0.15 * 0.08;
    expect(guidedAnswer('bio4.ecology.cycles'), '${production.round()} kJ');
  });

  test('ash ages recover original parent counts before bracketing', () {
    int age(int parent, int daughter) =>
        (3 * math.log((parent + daughter) / parent) / math.ln2).round();
    expect(guidedAnswer('earth2.time.dating'),
        '${age(50, 150)} to ${age(25, 175)} million years');
  });

  test('S–P delay across a minute gives a path, not the map radius', () {
    final item = lesson('earth1.tectonics.waves').yourTurn.item as NumericItem;
    final times = RegExp(r'\d\d:\d\d:\d\d')
        .allMatches(item.prompt)
        .map((m) => DateTime.parse('2000-01-01T${m[0]}Z'));
    final delay = times.last.difference(times.first).inSeconds;
    final path = delay / (1 / 3 - 1 / 6);
    final radius = math.sqrt(path * path - 18 * 18);
    expect(item.key.check('$radius'), NumericVerdict.correct);
    expect(item.key.check('$path'), NumericVerdict.wrongValue);
  });
}
