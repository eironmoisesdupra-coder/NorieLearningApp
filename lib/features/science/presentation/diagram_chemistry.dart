part of 'science_diagram.dart';

const _chemistryFigures = {
  'chem1.electronic.orbitals': _orbitals,
  'chem1.electronic.configuration': _orbitals,
  'chem3.acidbase.buffers': _Figure(
    'Titrating 10 mmol of weak acid HA',
    'At 5 mmol of added strong base, equal amounts of HA and A⁻ give pH ≈ pKa. At 10 mmol, all HA has been neutralized. A⁻ reacts with water to form OH⁻, so equivalence is above pH 7 at 25 °C.',
    _titration,
  ),
  'chem2.kinetics.collisions': _barrier,
  'bio1.energy.enzymes': _barrier,
  'chem1.bonding.polarity': _Figure(
    'When do bond dipoles cancel?',
    'Arrows point toward the more electron-rich oxygen. In linear carbon dioxide the two equal pulls cancel. In bent water the sideways parts cancel, but both pulls have a component toward the oxygen, so water is polar.',
    _dipoles,
  ),
  'chem2.gases.laws': _fixedVolume,
  'chem4.carbon.geometry': _geometry,
};

const _orbitals = _Figure(
  'Oxygen: eight electrons in two shells',
  'Each box is one orbital. Shell 1 holds two electrons in 1s. Shell 2 holds two in 2s and four in 2p. The three 2p boxes fill singly before pairing. Paired arrows show opposite spins.',
  _oxygen,
);

const _barrier = _Figure(
  'Activation energy: two pathways',
  'Measure the climb from the reactants to each peak. A catalyst lowers that energy barrier, so more collisions can succeed. The products finish at the same energy on both paths.',
  _activation,
);

const _geometry = _Figure(
  'Methane: four bonds in three dimensions',
  'Four identical C–H bonds point toward the corners of a tetrahedron. The solid wedge comes toward you; the striped bond goes behind the page. At about 109.5° apart, the bond dipoles cancel.',
  _methane,
);

void _dipoles(_Drawing drawing) {
  void atom(String symbol, double x, double y, Color color) {
    drawing.dot(x, y, color, 15);
    drawing.label(symbol, x, y, _night, 17);
  }

  drawing.label('Linear', 70, 16, _blue);
  drawing.label('Bent', 217, 16, _blue);
  drawing.line(144, 8, 144, 181);
  for (final side in [-1.0, 1.0]) {
    final end = 70 + side * 48;
    drawing.line(70, 83, end, 83, Colors.white);
    drawing.line(70, 91, end, 91, Colors.white);
    drawing.arrow(70 + side * 6, 56, end, 56, _gold);
    atom('O', end, 87, _rose);
    drawing.line(217, 66, 217 + side * 48, 103, Colors.white, 4);
    drawing.arrow(217 + side * 54, 84, 217 + side * 21, 59, _gold);
    atom('H', 217 + side * 48, 103, _blue);
  }
  atom('C', 70, 87, _mint);
  atom('O', 217, 66, _rose);
  drawing.arrow(217, 123, 217, 91, _mint);
  drawing.label('No net pull', 70, 153, _mint);
  drawing.label('Net pull up', 217, 153, _mint);
}

void _oxygen(_Drawing d) {
  void box(double x, double y, {bool paired = true}) {
    d.canvas.drawRect(Rect.fromLTWH(x, y, 40, 40), d.stroke(_blue));
    final up = x + (paired ? 12 : 20);
    d.arrow(up, y + 31, up, y + 9, _mint);
    if (paired) d.arrow(x + 28, y + 9, x + 28, y + 31, _gold);
  }

  d.label('Shell 2', 35, 60, _blue);
  d.label('2p', 97, 32);
  d.label('2s', 97, 88);
  box(125, 12);
  box(176, 12, paired: false);
  box(227, 12, paired: false);
  box(125, 68);
  d.line(10, 121, 278, 121);
  d.label('Shell 1', 35, 154, _blue);
  d.label('1s', 97, 154);
  box(125, 134);
}

void _titration(_Drawing d) {
  d.arrow(30, 146, 30, 12, _blue);
  d.arrow(30, 146, 278, 146, _blue);
  d.label('pH', 14, 17, _blue);
  d.line(30, 76, 270, 76);
  d.label('7', 16, 76);
  d.line(110, 99, 110, 146);
  d.line(190, 59, 190, 146);
  d.canvas.drawPath(
      Path()
        ..moveTo(30, 117)
        ..cubicTo(34, 105, 69, 103, 110, 99)
        ..cubicTo(182, 92, 189, 87, 190, 59)
        ..cubicTo(191, 32, 193, 29, 270, 23),
      d.stroke(_mint, 3));
  d.dot(110, 99, _gold);
  d.dot(190, 59, _gold);
  d.label('pKa', 83, 119, _gold);
  d.label('Equivalence', 111, 47, _gold);
  d.line(157, 50, 184, 58, _gold);
  for (final n in [0, 5, 10, 15]) {
    d.label('$n', 30.0 + 16 * n, 158);
  }
  d.label('OH⁻ added (mmol)', 150, 179, _blue);
}

void _activation(_Drawing d) {
  d.arrow(16, 158, 16, 11, _blue);
  d.arrow(16, 158, 278, 158, _blue);
  d.label('Energy', 53, 14, _blue);
  d.label('Reaction progress', 148, 176, _blue);
  d.label('Reactants', 62, 130);
  d.label('Products', 246, 118);
  d.label('No catalyst', 151, 14, _rose);
  d.label('Catalyst', 149, 102, _mint);
  for (final (peak, color) in [(30.0, _rose), (80.0, _mint)]) {
    d.canvas.drawPath(
        Path()
          ..moveTo(23, 111)
          ..lineTo(65, 111)
          ..cubicTo(104, 111, 111, peak, 146, peak)
          ..cubicTo(184, peak, 185, 138, 231, 138)
          ..lineTo(274, 138),
        d.stroke(color, 3));
  }
  d.line(48, 111, 48, 30, _gold);
  d.arrow(48, 56, 48, 30, _gold);
  d.line(48, 30, 146, 30, _gold, 1);
  d.label('Ea', 68, 65, _gold);
}

void _methane(_Drawing d) {
  d.line(131, 92, 131, 28, _blue, 3);
  d.line(131, 92, 55, 118, _blue, 3);
  d.canvas.drawPath(
      Path()
        ..moveTo(131, 92)
        ..lineTo(144, 157)
        ..lineTo(165, 147)
        ..close(),
      Paint()..color = _mint);
  for (var i = 1; i <= 6; i++) {
    final x = 131.0 + i * 13;
    final y = 92.0 + i * 3;
    d.line(x, y - 1.7 * i, x, y + 1.7 * i, _gold, 3);
  }
  d.canvas.drawArc(const Rect.fromLTRB(96, 57, 166, 127), -math.pi / 2, -1.91,
      false, d.stroke(_rose));
  d.label('109.5°', 64, 51, _rose);
  d.dot(131, 92, _blue, 15);
  d.label('C', 131, 92, _night, 19);
  d.label('H', 131, 15);
  d.label('H', 43, 123);
  d.label('H', 159, 168, _mint);
  d.label('H', 223, 113, _gold);
  d.label('Behind', 231, 80, _gold);
  d.label('In front', 210, 166, _mint);
}
