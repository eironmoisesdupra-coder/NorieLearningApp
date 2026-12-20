part of 'science_diagram.dart';

const _earthFigures = {
  'earth1.resources.water': _Figure(
    'Where does rain go?',
    'Runoff flows downhill. Infiltration moves water into soil, still inside the basin. Groundwater can feed the stream. Water leaves through the outlet or returns to the air by evaporation and plant transpiration.',
    _basin,
  ),
  'earth1.tectonics.plates': _trench,
  'earth1.tectonics.slab': _trench,
  'earth2.plates.volcanism': _trench,
  'earth1.materials.rocks': _Figure(
    'Rock cycle: one possible route',
    'Magma cools into igneous rock. Weathering makes sediment. Burial, compaction and cementation form sedimentary rock. Heat and pressure change it without melting. Melting makes magma again. Igneous rock can also become metamorphic directly.',
    _rocks,
  ),
  'earth3.air.layers': _Figure(
    'Atmosphere: temperature with height',
    'Read upward from the surface. Temperature falls in the troposphere, rises as ozone absorbs ultraviolet light in the stratosphere, falls in the mesosphere and rises in the thermosphere. Layer heights are approximate, not to scale.',
    _layers,
  ),
  'earth4.stars.hr': _Figure(
    'Hertzsprung–Russell diagram',
    'Hotter stars lie to the left; more luminous stars lie higher. The main sequence runs from hot and bright to cool and faint. Red giants are cool but luminous. White dwarfs are hot but faint.',
    _stars,
  ),
};

const _trench = _Figure(
  'Manila Trench: west to east',
  'West of Luzon, the oceanic plate bends down toward the east. Earthquake foci trace the descending slab: shallow near the trench and progressively deeper beneath the island.',
  _subduction,
);

void _basin(_Drawing drawing) {
  drawing.canvas.drawPath(
      Path()..moveTo(5, 56)..lineTo(196, 120)..lineTo(283, 120)..lineTo(283, 184)..lineTo(5, 184)..close(),
      Paint()..color = const Color(0xff354354));
  drawing.line(5, 56, 196, 120, _mint, 4);
  drawing.line(196, 120, 281, 120, _blue, 6);
  drawing.label('Rain', 38, 12, _blue);
  for (final x in [16.0, 38.0, 60.0]) {
    drawing.arrow(x, 28, x, 51, _blue);
  }
  drawing.label('Runoff', 121, 53);
  drawing.arrow(82, 68, 177, 100, _blue);
  drawing.label('To air', 244, 17, _gold);
  drawing.arrow(244, 74, 244, 35, _gold);
  drawing.label('Outlet', 246, 88);
  drawing.arrow(216, 105, 277, 105, _blue);
  drawing.label('Infiltration', 56, 99);
  drawing.arrow(55, 113, 55, 146, _blue);
  drawing.arrow(74, 148, 196, 126, _blue);
  drawing.label('Groundwater', 139, 169);
}

void _subduction(_Drawing d) {
  d.label('West', 29, 15);
  d.label('East', 256, 15);
  d.label('Trench', 110, 16, _blue);
  d.arrow(110, 31, 110, 76, _blue);
  d.label('Sea', 50, 49, _blue);
  d.line(10, 62, 163, 62, _blue);
  d.canvas.drawPath(
      Path()
        ..moveTo(111, 85)
        ..lineTo(167, 58)
        ..lineTo(193, 54)
        ..lineTo(213, 30)
        ..lineTo(233, 54)
        ..lineTo(278, 57)
        ..lineTo(278, 101)
        ..lineTo(159, 101)
        ..close(),
      Paint()..color = const Color(0xFF31655D));
  d.label('Luzon', 213, 77);
  d.canvas.drawPath(
      Path()
        ..moveTo(12, 86)
        ..cubicTo(104, 86, 117, 86, 171, 130)
        ..lineTo(225, 174),
      d.stroke(_grid, 19));
  d.arrow(20, 86, 74, 86, _blue);
  d.arrow(177, 135, 217, 168, _blue);
  for (final (x, y) in [
    (108.0, 90.0),
    (131.0, 102.0),
    (154.0, 114.0),
    (186.0, 142.0),
    (208.0, 158.0)
  ]) {
    d.dot(x, y, _gold);
  }
  d.label('Oceanic plate', 60, 114, _blue);
  d.dot(17, 157, _gold);
  d.label('Quake focus', 76, 157, _gold);
}

void _rocks(_Drawing d) {
  d.label('Magma', 51, 22, _rose, 17);
  d.label('Igneous', 226, 22, _gold, 17);
  d.arrow(94, 22, 183, 22, _grid);
  d.label('Cooling', 138, 39);
  d.arrow(226, 40, 226, 83, _grid);
  d.label('Weathering', 172, 63, Colors.white, 14);
  d.label('Sediment', 226, 99, _blue);
  d.arrow(226, 114, 226, 150, _grid);
  d.label('Lithification', 171, 132, Colors.white, 14);
  d.label('Sedimentary', 226, 169, _blue, 16);
  d.arrow(171, 169, 125, 169, _grid);
  d.label('Metamorphic', 61, 169, _mint, 16);
  d.label('Heat +', 74, 119);
  d.label('pressure', 74, 138);
  d.line(110, 139, 145, 164);
  d.arrow(14, 149, 14, 39, _grid);
  d.label('Melting', 55, 79);
}

void _layers(_Drawing d) {
  for (var i = 0; i < 4; i++) {
    final y = 154.0 - 36 * i;
    d.line(40, y, 278, y);
    d.label(['0', '12', '50', '85'][i], 20, y);
    d.label(['Troposphere', 'Stratosphere', 'Mesosphere', 'Thermosphere'][i],
        107, y - 18);
    final x = [253.0, 208.0, 240.0, 186.0, 268.0];
    d.line(x[i], y, x[i + 1], y - 36, _gold, 3);
    d.dot(x[i], y, _gold);
  }
  d.label('km', 20, 14, _blue);
  d.arrow(40, 154, 40, 10, _blue);
  d.label('Colder', 122, 175, _gold);
  d.arrow(156, 175, 199, 175, _gold);
  d.label('Warmer', 237, 175, _gold);
}

void _stars(_Drawing d) {
  d.arrow(21, 153, 21, 10, _blue);
  d.arrow(21, 153, 278, 153, _blue);
  d.label('Luminosity', 83, 13, _blue);
  d.label('Hot', 32, 174);
  d.label('Temperature', 144, 174, _blue);
  d.label('Cool', 256, 174);
  for (var i = 0; i <= 20; i++) {
    final t = i / 20;
    final color = t < .5
        ? Color.lerp(_blue, _gold, 2 * t)!
        : Color.lerp(_gold, _rose, 2 * t - 1)!;
    d.dot(43 + 211 * t, 33 + 104 * t + 3 * math.sin(5 * i), color, 5 - 2 * t);
  }
  d.dot(228, 23, _rose, 10);
  d.dot(255, 32, _rose, 7);
  d.label('Red giants', 227, 54, _rose);
  d.canvas.save();
  d.canvas.translate(154, 66);
  d.canvas.rotate(.46);
  d.label('Main sequence', 0, 0);
  d.canvas.restore();
  for (final x in [49.0, 68.0, 90.0]) {
    d.dot(x, 93 + x * .24, Colors.white, 2.5);
  }
  d.label('White dwarfs', 83, 133);
}
