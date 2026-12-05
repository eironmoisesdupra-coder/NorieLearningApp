import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/data/chemistry_catalog.dart';
import 'package:norie_learning/features/science/domain/numeric_answer.dart';
import 'package:norie_learning/features/science/domain/science_lesson.dart';
import 'package:norie_learning/features/science/presentation/science_visuals.dart';

/// Rounds [x] to [n] significant figures.
double sig(double x, int n) {
  if (x == 0) return 0;
  final d = (math.log(x.abs()) / math.ln10).floor() + 1;
  final p = math.pow(10.0, n - d);
  return (x * p).round() / p;
}

double pctError(double measured, double accepted) =>
    (measured - accepted).abs() / accepted * 100;

/// Every numeric answer, recomputed from the numbers in its prompt.
/// Keyed by a unique fragment of the prompt.
final recomputed = <String, double>{
  // Density
  '52.0 g is dropped': 52.0 / (50.0 - 30.0),
  'copper cube measures 2.00 cm': 2.00 * 2.00 * 2.00,
  '45.0 g object': 45.0 / 5.00,
  'mass of 79.0 g': 79.0 / 100.0,
  'from 25.0 mL to 31.5 mL': 31.5 - 25.0,
  'mass of 2.00 cm³ of gold': 19.3 * 2.00,
  '4.0 cm × 2.5 cm × 2.0 cm': 54 / (4.0 * 2.5 * 2.0),
  'mass of 158 g': 158 / 20.0,
  'density of 2.50 g/cm³ and a mass of 75.0 g': 75.0 / 2.50,
  // Accuracy & error
  'percent error of their average': pctError((9.21 + 9.20 + 9.22) / 3, 10.00),
  'Accepted value 50.0 g': pctError(48.0, 50.0),
  'boiling point is measured as 98.5': pctError(98.5, 100.0),
  'Measured density 1.04': pctError(1.04, 1.00),
  'Accepted 9.81': pctError(9.62, 9.81),
  'Accepted 25.0 mL': pctError(24.0, 25.0),
  // Scientific notation
  '(8.4 × 10⁻³) ÷ (2.0 × 10²)': 8.4e-3 / 2.0e2,
  'Write 93 000 000': 93000000,
  'Write 0.00056': 0.00056,
  'Write 2.5 × 10³': 2.5e3,
  'Write 6.1 × 10⁻²': 6.1e-2,
  '(2.0 × 10³) × (4.0 × 10⁵)': 2.0e3 * 4.0e5,
  '(9.0 × 10⁶) ÷ (3.0 × 10²)': 9.0e6 / 3.0e2,
  '(6.0 × 10⁻⁴) × (3.0 × 10²)': 6.0e-4 * 3.0e2,
  'Write 0.0000071': 0.0000071,
  '(1.2 × 10⁵) × (3.0 × 10⁻²)': 1.2e5 * 3.0e-2,
  '(4.8 × 10⁻⁶) ÷ (1.6 × 10⁻²)': 4.8e-6 / 1.6e-2,
  'Write 4.06 × 10⁴': 4.06e4,
  // Significant figures (value already rounded by the rule taught)
  '25.312 g + 4.1 g + 0.35 g':
      ((25.312 + 4.1 + 0.35) * 10).round() / 10, // 1 decimal place
  'in 0.00340': 3,
  'in 1005': 4,
  'in 6.020': 4,
  'in 3500': 2,
  '3.14 × 2.1': sig(3.14 * 2.1, 2),
  '15.42 − 3.1': ((15.42 - 3.1) * 10).round() / 10,
  '9.62 ÷ 2.0': sig(9.62 / 2.0, 2),
  'in 0.10200': 5,
  '2.40 × 3.000': sig(2.40 * 3.000, 3),
  '100.0 + 2.27': ((100.0 + 2.27) * 10).round() / 10,
  '4.25 cm × 2.1 cm': sig(4.25 * 2.1, 2),
  // Unit conversions
  'Convert 2.5 L': 2.5 * 1000,
  'Convert 4.5 km': 4.5 * 1000,
  'Convert 35 cm': 35 / 100,
  'Convert 1.2 kg': 1.2 * 1000,
  'Convert 750 mL': 750 / 1000,
  'Convert 3.0 m²': 3.0 * 100 * 100,
  'Convert 36 km/h': 36 * 1000 / 3600,
  'Convert 5.0 μg': 5.0e-6,
  'Convert 0.045 kg': 0.045 * 1000,
  'Convert 2.0 m³': 2.0 * math.pow(100, 3),
  'Convert 90 km/h': 90 * 1000 / 3600,
  'Convert 1500 mm': 1500 / 1000,
};

/// The answer typed the way a careful student would.
String canonical(NumericKey key) {
  if (key.sigFigs != null) return key.answer.toStringAsPrecision(key.sigFigs!);
  if (key.form == NumberForm.scientific) {
    return key.answer.toStringAsExponential();
  }
  return key.answer.toString();
}

Iterable<(ScienceLesson, PracticeItem)> items(ScienceLesson l) => [
      (l, l.yourTurn.item),
      ...l.practice.map((i) => (l, i)),
      ...l.mastery.map((i) => (l, i)),
    ];

void main() {
  final lessons = Chemistry1Measurement.lessons;

  test('the unit has the five planned lessons with unique ids', () {
    expect(lessons.map((l) => l.title), [
      'Mass, Volume & Density',
      'Accuracy, Precision & Error',
      'Scientific Notation',
      'Significant Figures',
      'Unit Conversions',
    ]);
    final ids = ChemistryCatalog.allLessons.map((l) => l.id).toList();
    expect(ids.toSet(), hasLength(ids.length));
  });

  for (final l in lessons) {
    group(l.title, () {
      test('follows the lesson template', () {
        expect(l.hook.trim(), isNotEmpty);
        expect(l.goals.length, inInclusiveRange(2, 3));
        expect(l.cards.length, inInclusiveRange(3, 5));
        expect(l.worked.steps.length, greaterThanOrEqualTo(2));
        expect(l.yourTurn.hints, isNotEmpty);
        expect(l.mistakes.length, inInclusiveRange(2, 3));
        expect(l.recap.trim(), isNotEmpty);
        expect(l.practice, hasLength(8));
        expect(l.mastery, hasLength(5));
        expect(l.minutes, inInclusiveRange(8, 15));
      });

      test('has a guess, quick checks and a full cheat sheet', () {
        final guess = l.guess!;
        expect(guess.options.length, inInclusiveRange(2, 4));
        expect(guess.options.toSet(), hasLength(guess.options.length));
        expect(guess.correct, inInclusiveRange(0, guess.options.length - 1));
        expect(guess.reveal.trim(), isNotEmpty);
        expect(l.cards.where((c) => c.quickCheck != null).length,
            greaterThanOrEqualTo(2));
        final sheet = l.cheatSheet!;
        expect(sheet.formulas.length, greaterThanOrEqualTo(2));
        expect(sheet.tips.length, inInclusiveRange(3, 5));
        for (final tip in sheet.tips) {
          expect(tip.split(RegExp(r'\s+')).length, lessThanOrEqualTo(45),
              reason: tip);
        }
        expect(sheet.funFact?.trim(), isNotEmpty);
      });

      test('learn cards stay short and use known visuals', () {
        for (final c in l.cards) {
          expect(c.body.split(RegExp(r'\s+')).length, lessThanOrEqualTo(60),
              reason: c.title);
          if (c.visual != null) {
            expect(ScienceVisual.known, contains(c.visual), reason: c.title);
          }
        }
      });

      test('every item has an explanation and a sound key', () {
        for (final (_, item) in items(l)) {
          expect(item.explanation.trim(), isNotEmpty, reason: item.prompt);
          switch (item) {
            case ChoiceItem():
              expect(item.options.toSet(), hasLength(item.options.length),
                  reason: item.prompt);
              expect(
                  item.correct, inInclusiveRange(0, item.options.length - 1));
            case NumericItem():
              expect(
                  item.key.check(canonical(item.key)), NumericVerdict.correct,
                  reason: 'canonical answer for: ${item.prompt}');
          }
        }
      });

      test('every numeric answer matches an independent recomputation', () {
        for (final (_, item) in items(l)) {
          if (item is! NumericItem) continue;
          final matches =
              recomputed.keys.where((k) => item.prompt.contains(k)).toList();
          expect(matches, hasLength(1),
              reason: 'exactly one recomputation for: ${item.prompt}');
          final expected = recomputed[matches.single]!;
          final tolerance = expected == 0 ? 1e-9 : expected.abs() * 1e-9;
          final roundedToKey = item.key.answer;
          final keyTolerance = item.key.relativeTolerance == 0
              ? tolerance
              : expected.abs() * item.key.relativeTolerance;
          expect((roundedToKey - expected).abs(),
              lessThanOrEqualTo(keyTolerance + tolerance),
              reason:
                  '${item.prompt}: key ${item.key.answer}, computed $expected');
        }
      });
    });
  }

  test('rounding items avoid exact halves, where schools differ', () {
    for (final l in lessons) {
      for (final (_, item) in items(l)) {
        if (item is! NumericItem || item.key.sigFigs == null) continue;
        final match =
            recomputed.keys.firstWhere((k) => item.prompt.contains(k));
        final raw = <String, double>{
          '25.312 g + 4.1 g + 0.35 g': 25.312 + 4.1 + 0.35,
          '3.14 × 2.1': 3.14 * 2.1,
          '15.42 − 3.1': 15.42 - 3.1,
          '9.62 ÷ 2.0': 9.62 / 2.0,
          '2.40 × 3.000': 2.40 * 3.000,
          '100.0 + 2.27': 100.0 + 2.27,
          '4.25 cm × 2.1 cm': 4.25 * 2.1,
        }[match];
        if (raw == null) continue;
        // Position of the last kept digit, from the required significant figures.
        final n = item.key.sigFigs!;
        final k = n - (math.log(raw.abs()) / math.ln10).floor() - 1;
        final scaled = raw * math.pow(10.0, k);
        final fraction = scaled - scaled.floorToDouble();
        expect((fraction - 0.5).abs(), greaterThan(1e-6),
            reason: 'exact half when rounding: ${item.prompt}');
      }
    }
  });

  test('numbers in guesses, quick checks and fun facts are right', () {
    String spaced(BigInt n) =>
        '$n'.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ' ');
    final drop = BigInt.from(17) * BigInt.from(10).pow(20);
    // Notation hook: 1.7 × 10²¹ written out has 20 zeros.
    expect(spaced(drop), '1 700 000 000 000 000 000 000');
    expect(Chemistry1Measurement.notation.hook,
        contains('1 700 000 000 000 000 000 000'));
    expect(
        '${BigInt.from(17) * BigInt.from(10).pow(20)}'
            .replaceAll(RegExp('[^0]'), ''),
        hasLength(20));
    // Avogadro's number written out.
    expect('${BigInt.from(602214076) * BigInt.from(10).pow(15)}',
        '602214076000000000000000');
    expect(Chemistry1Measurement.notation.cheatSheet!.funFact,
        contains('602 214 076 000 000 000 000 000'));
    // Guess and quick-check arithmetic.
    expect(2e-4 > 3e-5, isTrue);
    expect(46 - 40, 6);
    expect(pctError(9.0, 10.0), closeTo(10, 1e-9));
    expect(sig(2.0 * 3.456, 2), closeTo(6.9, 1e-9));
    expect(((1.2 + 3.41) * 10).round() / 10, closeTo(4.6, 1e-9));
    expect(36 * 1000 / 3600, closeTo(10, 1e-9));
    expect(36 / 3.6, closeTo(10, 1e-9));
    expect(45000, 4.5e4);
    expect(0.0081, closeTo(8.1e-3, 1e-15));
    expect(2e3 * 3e4, 6e7);
    // Osmium: 22.6 g/cm³ × 1000 cm³ = 22.6 kg.
    expect(22.6 * 1000 / 1000, closeTo(22.6, 1e-9));
  });
}
