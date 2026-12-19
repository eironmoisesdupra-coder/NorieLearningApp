import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/features/science/domain/numeric_answer.dart';

void main() {
  group('parsing', () {
    for (final (input, value, scientific) in [
      ('2.5', 2.5, false),
      (' 2,500 ', 2500.0, false),
      ('.5', 0.5, false),
      ('-3.1', -3.1, false),
      ('4.2e-5', 4.2e-5, true),
      ('4.2E-5', 4.2e-5, true),
      ('4.2 x 10^-5', 4.2e-5, true),
      ('4.2x10-5', 4.2e-5, true),
      ('4.2 × 10⁻⁵', 4.2e-5, true),
      ('4.2*10^5', 4.2e5, true),
      ('6.02 X 10^23', 6.02e23, true),
      ('−7.1 x 10^-6', -7.1e-6, true),
    ]) {
      test('"$input"', () {
        final parsed = ParsedNumber.parse(input)!;
        expect(parsed.value, closeTo(value, value.abs() * 1e-12));
        expect(parsed.scientific, scientific);
      });
    }
    for (final bad in ['', 'abc', '2.5.1', '10^5', 'x10^3', '2 g']) {
      test('rejects "$bad"', () => expect(ParsedNumber.parse(bad), isNull));
    }
  });

  group('significant figures', () {
    for (final (digits, count) in [
      ('205', 3),
      ('0.0042', 2),
      ('2.50', 3),
      ('2500', 2),
      ('2500.', 4),
      ('0.00340', 3),
      ('1005', 4),
      ('6.020', 4),
      ('0.10200', 5),
      ('7.20', 3),
      ('-0.050', 2),
      ('5', 1),
    ]) {
      test('$digits has $count', () {
        expect(countSignificantFigures(digits), count);
      });
    }
    test('counts the mantissa of scientific notation', () {
      expect(ParsedNumber.parse('2.50 x 10^3')!.significantFigures, 3);
    });
  });

  group('marking', () {
    test('tiny equilibrium values and extreme exponents cannot bypass grading',
        () {
      const key = NumericKey(1e-14);
      expect(key.check('0'), NumericVerdict.wrongValue);
      expect(key.check('1e-15'), NumericVerdict.wrongValue);
      expect(key.check('1 × 10⁻¹⁴'), NumericVerdict.correct);
      expect(key.check('0e999'), isNot(NumericVerdict.correct));
      expect(key.check('1e9999999999999999999999'), NumericVerdict.unreadable);
    });
    test('value within tolerance is correct', () {
      expect(const NumericKey(2.60).check('2.6'), NumericVerdict.correct);
      expect(const NumericKey(2.60).check('2.7'), NumericVerdict.wrongValue);
    });
    test('required significant figures', () {
      const key = NumericKey(7.20, relativeTolerance: 0.001, sigFigs: 3);
      expect(key.check('7.20'), NumericVerdict.correct);
      expect(key.check('7.2'), NumericVerdict.wrongSigFigs);
      expect(key.check('7.3'), NumericVerdict.wrongValue);
    });
    test('scientific form must be a × 10ⁿ with 1 ≤ a < 10', () {
      const key = NumericKey(4.2e-5, form: NumberForm.scientific);
      expect(key.check('4.2 x 10^-5'), NumericVerdict.correct);
      expect(key.check('42 x 10^-6'), NumericVerdict.wrongForm);
      expect(key.check('0.000042'), NumericVerdict.wrongForm);
    });
    test('standard form must not use an exponent', () {
      const key = NumericKey(2500, form: NumberForm.standard);
      expect(key.check('2500'), NumericVerdict.correct);
      expect(key.check('2.5 x 10^3'), NumericVerdict.wrongForm);
    });
    test('counts are exact', () {
      const key = NumericKey(3, relativeTolerance: 0);
      expect(key.check('3'), NumericVerdict.correct);
      expect(key.check('4'), NumericVerdict.wrongValue);
    });
    test('unreadable input', () {
      expect(const NumericKey(1).check('one'), NumericVerdict.unreadable);
    });
  });
}
