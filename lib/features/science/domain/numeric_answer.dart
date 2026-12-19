/// A learner's typed number, in plain form ("0.0250") or scientific notation
/// ("2.50e-2", "2.50 x 10^-2", "2.50×10⁻²").
class ParsedNumber {
  const ParsedNumber(this.value, this.mantissa, this.scientific);

  final double value;

  /// The digits as typed before any exponent, used to count significant
  /// figures ("2.50" in "2.50 x 10^-2").
  final String mantissa;

  /// Whether the learner used an exponent.
  final bool scientific;

  static const _superscripts = {
    '⁰': '0', '¹': '1', '²': '2', '³': '3', '⁴': '4', //
    '⁵': '5', '⁶': '6', '⁷': '7', '⁸': '8', '⁹': '9', '⁻': '-', '⁺': '+',
  };

  static ParsedNumber? parse(String input) {
    var s = input.trim();
    if (s.isEmpty) return null;
    // A run of superscripts like ⁻⁵ is one exponent: ^-5.
    s = s.replaceAllMapped(RegExp('[${_superscripts.keys.join()}]+'),
        (m) => '^${m[0]!.split('').map((c) => _superscripts[c]).join()}');
    s = s
        .replaceAll(RegExp(r'\s+'), '')
        .replaceAll(',', '')
        .replaceAll('−', '-')
        .replaceAll('×', 'x')
        .replaceAll('*', 'x')
        .replaceAll('X', 'x')
        .replaceAll('E', 'e')
        .replaceAll(RegExp(r'\^+'), '^');
    const mantissa = r'([+-]?(?:\d+\.?\d*|\.\d+))';
    final plain = RegExp('^$mantissa\$').firstMatch(s);
    if (plain != null) {
      final m = plain.group(1)!;
      final value = double.parse(m);
      return value.isFinite ? ParsedNumber(value, m, false) : null;
    }
    final e = RegExp('^${mantissa}e([+-]?\\d+)\$').firstMatch(s);
    final x = RegExp('^${mantissa}x10\\^?([+-]?\\d+)\$').firstMatch(s);
    final match = e ?? x;
    if (match == null) return null;
    final m = match.group(1)!;
    final value = double.tryParse('${m}e${match.group(2)}');
    if (value == null ||
        !value.isFinite ||
        (value == 0 && m.contains(RegExp('[1-9]')))) {
      return null;
    }
    return ParsedNumber(value, m, true);
  }

  /// Significant figures in [mantissa] using the standard rules: non-zero
  /// digits and zeros between them count; leading zeros never count; trailing
  /// zeros count only when a decimal point is shown.
  int get significantFigures => countSignificantFigures(mantissa);

  /// Whether the number is written as a × 10ⁿ with 1 ≤ |a| < 10.
  bool get isNormalizedScientific {
    if (!scientific) return false;
    final a = double.tryParse(mantissa)?.abs() ?? 0;
    return a >= 1 && a < 10;
  }
}

int countSignificantFigures(String digits) {
  var s = digits.replaceAll(RegExp(r'^[+-]'), '');
  final hasPoint = s.contains('.');
  s = s.replaceAll('.', '');
  final firstNonZero = s.indexOf(RegExp(r'[1-9]'));
  if (firstNonZero < 0) return 1;
  var significant = s.substring(firstNonZero);
  if (!hasPoint) significant = significant.replaceAll(RegExp(r'0+$'), '');
  return significant.length;
}

enum NumericVerdict { correct, wrongValue, wrongSigFigs, wrongForm, unreadable }

/// How a numeric item is marked.
class NumericKey {
  const NumericKey(
    this.answer, {
    this.relativeTolerance = 0.01,
    this.sigFigs,
    this.form = NumberForm.any,
  });

  final double answer;
  final double relativeTolerance;

  /// When set, the learner's answer must have exactly this many significant
  /// figures (used in the significant-figures lesson).
  final int? sigFigs;
  final NumberForm form;

  NumericVerdict check(String input) {
    final parsed = ParsedNumber.parse(input);
    if (parsed == null) return NumericVerdict.unreadable;
    if (form == NumberForm.scientific && !parsed.isNormalizedScientific) {
      return NumericVerdict.wrongForm;
    }
    if (form == NumberForm.standard && parsed.scientific) {
      return NumericVerdict.wrongForm;
    }
    final allowed =
        answer == 0 ? relativeTolerance : (answer.abs() * relativeTolerance);
    if ((parsed.value - answer).abs() > allowed * (1 + 1e-12)) {
      return NumericVerdict.wrongValue;
    }
    if (sigFigs != null && parsed.significantFigures != sigFigs) {
      return NumericVerdict.wrongSigFigs;
    }
    return NumericVerdict.correct;
  }
}

enum NumberForm { any, scientific, standard }
