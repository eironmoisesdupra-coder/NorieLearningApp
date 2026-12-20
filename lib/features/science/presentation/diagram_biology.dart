part of 'science_diagram.dart';

const _biologyFigures = {
  'bio1.cells.transport': _Figure(
    'Osmosis across a cell membrane',
    'At equal starting pressure, only water can cross this membrane. Water moves both ways, but more moves out toward the higher sucrose concentration. The cell initially loses water. Gold dots represent sucrose.',
    _osmosis,
  ),
  'bio1.cells.organelles': _Figure(
    'Inside an animal cell',
    'The membrane controls entry and exit. Inside, the nucleus holds most DNA. Ribosomes build proteins, and mitochondria make much of the ATP during aerobic respiration.',
    _cell,
  ),
  'bio1.cells.division': _Figure(
    'Two routes from a diploid cell',
    'Start with one duplicated chromosome pair. Mitosis separates sister chromatids into two diploid cells. Meiosis I separates homologues; meiosis II separates sisters. Each of four haploid products gets one chromosome.',
    _division,
  ),
  'bio3.inheritance.mendel': _Figure(
    'Punnett square: Aa × Aa',
    'Each parent contributes A or a with equal probability. Read a row and a column together. The four equally likely outcomes give 25% AA, 50% Aa and 25% aa for each offspring.',
    _punnett,
  ),
  'bio4.ecology.cycles': _Figure(
    'Energy pyramid: production at each level',
    'In this example, grass produces 5,000 kJ of biomass. Grasshoppers gain 500 kJ and frogs gain 50 kJ over the same area and time. Each transfer here is 10%; real efficiencies vary.',
    _pyramid,
  ),
};

void _osmosis(_Drawing drawing) {
  drawing.label('Inside', 63, 14, _blue);
  drawing.label('Outside', 225, 14, _blue);
  drawing.label('0.1 M sucrose', 63, 37, _gold);
  drawing.label('0.2 M sucrose', 225, 37, _gold);
  for (final row in [59.0, 72.0, 85.0, 98.0, 111.0, 124.0, 137.0]) {
    for (final side in [-1.0, 1.0]) {
      drawing.line(144 + side * 11, row, 144 + side * 2, row, _blue);
      drawing.dot(144 + side * 13, row, _blue, 5);
    }
  }
  for (final row in [68.0, 99.0, 130.0]) {
    for (final column in [37.0, 225.0, 258.0]) {
      drawing.dot(column, row, _gold, 6);
    }
  }
  drawing.arrow(78, 77, 201, 77, Colors.white);
  drawing.arrow(201, 103, 78, 103, Colors.white);
  drawing.arrow(78, 129, 201, 129, Colors.white);
  drawing.label('Net water movement', 115, 166, _mint);
  drawing.arrow(201, 166, 258, 166, _mint);
}

void _cell(_Drawing d) {
  const body = Rect.fromLTRB(9, 22, 184, 174);
  d.canvas.drawOval(body, Paint()..color = const Color(0xFF153959));
  d.canvas.drawOval(body, d.stroke(_blue, 3));
  d.dot(79, 82, _rose, 29);
  d.dot(79, 82, _night, 26);
  d.dot(72, 78, _rose, 10);
  for (final (x, y) in [(46.0, 119.0), (130.0, 59.0)]) {
    d.canvas.drawOval(
        Rect.fromCenter(center: Offset(x, y), width: 42, height: 22),
        d.stroke(_gold));
    final folds = Path()..moveTo(x - 15, y);
    for (var i = 1; i <= 6; i++) {
      folds.lineTo(x - 15 + i * 5, y + (i.isOdd ? 6 : -6));
    }
    d.canvas.drawPath(folds, d.stroke(_gold));
  }
  for (final x in [94.0, 106.0, 118.0, 130.0]) {
    d.dot(x, 135, _mint, 3);
    d.dot(x - 5, 146, _mint, 3);
  }
  d.line(136, 31, 173, 17, _blue);
  d.label('Membrane', 220, 17, _blue);
  d.line(151, 59, 169, 59, _gold);
  d.label('Mitochondrion', 227, 59, _gold);
  d.line(100, 102, 188, 102, _rose);
  d.label('Nucleus', 229, 102, _rose);
  d.line(130, 135, 181, 146, _mint);
  d.label('Ribosomes', 231, 146, _mint);
}

void _division(_Drawing d) {
  void cell(double x, double y, List<Color> colors, {bool copied = false}) {
    d.canvas.drawCircle(Offset(x, y), 16, d.stroke(_grid));
    for (var i = 0; i < colors.length; i++) {
      final center = x + (i - (colors.length - 1) / 2) * 12;
      final half = copied ? 3.5 : 0.0;
      d.line(center - half, y - 7, center + half, y + 7, colors[i], 3);
      if (copied) {
        d.line(center + half, y - 7, center - half, y + 7, colors[i], 3);
      }
    }
  }

  d.label('Mitosis', 66, 16);
  d.label('Meiosis I', 165, 16);
  d.label('II', 256, 16);
  d.line(119, 7, 119, 181);
  for (final x in [26.0, 145.0]) {
    cell(x, 95, [_blue, _rose], copied: true);
  }
  for (final (y, color) in [(56.0, _blue), (134.0, _rose)]) {
    d.arrow(42, 95, 67, y, _mint);
    cell(85, y, [_blue, _rose]);
    d.arrow(161, 95, 186, y, _mint);
    cell(205, y, [color], copied: true);
    for (final dy in [-20.0, 20.0]) {
      d.arrow(221, y, 239, y + dy, _mint);
      cell(258, y + dy, [color]);
    }
  }
  d.label('2 × diploid', 57, 174, _mint);
  d.label('4 × haploid', 187, 174, _mint);
}

void _punnett(_Drawing d) {
  d.label('Parent 1', 183, 14, _blue);
  d.label('Parent 2', 43, 47, _gold);
  for (var i = 0; i <= 2; i++) {
    final x = 111.0 + i * 72;
    final y = 58.0 + i * 59;
    d.line(x, 58, x, 176);
    d.line(111, y, 255, y);
    if (i == 2) continue;
    final allele = i == 0 ? 'A' : 'a';
    d.label(allele, x + 36, 40, _blue, 20);
    d.label(allele, 85, y + 30, _gold, 20);
  }
  d.label('AA', 147, 88, Colors.white, 21);
  d.label('Aa', 219, 88, _mint, 21);
  d.label('Aa', 147, 147, _mint, 21);
  d.label('aa', 219, 147, _rose, 21);
}

void _pyramid(_Drawing d) {
  for (var i = 0; i < 3; i++) {
    final top = 9.0 + i * 57;
    final half = i * 21.0;
    final color = [_rose, _gold, _mint][i];
    d.canvas.drawPath(
        Path()
          ..moveTo(71 - half, top)
          ..lineTo(71 + half, top)
          ..lineTo(90 + half, top + 51)
          ..lineTo(52 - half, top + 51)
          ..close(),
        Paint()..color = color);
    d.line(85 + half, top + 28, 151, top + 28, color);
    d.label(['Frogs', 'Grasshoppers', 'Grass'][i], 217, top + 17);
    d.label(['50 kJ', '500 kJ', '5,000 kJ'][i], 217, top + 38, color);
  }
}
