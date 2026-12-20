part of 'science_diagram.dart';

const _physicsFigures = {
  'physics2.thermal.gases': _fixedVolume,
  'physics1.forces.newton': _Figure(
    'Free body: a book at rest',
    'Weight pulls straight down. The normal force points away from the tilted desk at a right angle. Static friction points uphill. Together these two contact forces balance the weight.',
    _forces,
  ),
  'physics3.electric.current': _circuit,
  'physics3.electric.circuits': _circuit,
  'physics4.optics.rays': _Figure(
    'Converging lens: object at twice the focal length',
    'The parallel ray bends through the far focus F. The central ray goes straight. They meet at twice the focal length on the right, forming a real, inverted image the same size as the object.',
    _rays,
  ),
  'physics2.waves.standing': _waves,
  'physics4.optics.waves': _waves,
};

const _circuit = _Figure(
  'DC circuit: two parallel paths',
  'Both resistors have 6 V across them. Divide voltage by resistance: the 3 Ω branch carries 2 A and the 6 Ω branch carries 1 A. The currents rejoin to give 3 A.',
  _parallel,
);

const _waves = _Figure(
  'Superposition: add the displacements',
  'Read down each column at one instant. Two matching crests give twice the height on the left. On the right, equal and opposite waves cancel at every point.',
  _interference,
);

const _fixedVolume = _Figure(
  'Heating a sealed, rigid container',
  'The same number of gas particles occupies the same volume. Longer arrows show faster motion on average. More frequent, harder impacts raise pressure. For an ideal gas, doubling the kelvin temperature doubles the absolute pressure.',
  _gasMotion,
);

void _gasMotion(_Drawing drawing) {
  for (final hot in [false, true]) {
    final left = hot ? 157.0 : 9.0;
    final color = hot ? _gold : _blue;
    drawing.label(hot ? '600 K' : '300 K', left + 61, 16, color, 17);
    drawing.canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(left, 36, 122, 111), const Radius.circular(8)),
        drawing.stroke(color, 3));
    for (final (x, y, dx, dy) in const [
      (19.0, 62.0, 17.0, 9.0), (88.0, 70.0, -9.0, -14.0),
      (60.0, 87.0, -15.0, 8.0), (99.0, 98.0, -7.0, 17.0),
      (28.0, 128.0, 18.0, -4.0),
    ]) {
      final scale = hot ? math.sqrt2 : 1.0;
      drawing.arrow(left + x, y, left + x + dx * scale, y + dy * scale, color);
      drawing.dot(left + x, y, Colors.white, 5);
    }
    drawing.label(hot ? '160 kPa' : '80 kPa', left + 61, 171, color, 17);
  }
}

void _forces(_Drawing d) {
  // At tan(theta) = 3/4, the two contact vectors sum to (0, -75).
  d.canvas.save();
  d.canvas.translate(140, 83);
  d.canvas.rotate(-math.atan(.75));
  d.line(-108, 12, 104, 12);
  d.canvas.drawRect(const Rect.fromLTRB(-26, -11, 26, 11), d.stroke(_blue));
  d.canvas.restore();
  d.arrow(140, 83, 104, 35, _mint);
  d.arrow(140, 83, 176, 56, _gold);
  d.arrow(140, 83, 140, 158, _rose);
  d.dot(140, 83, Colors.white);
  d.label('Normal', 81, 20, _mint);
  d.label('Friction', 222, 57, _gold);
  d.label('Weight', 140, 175, _rose);
  d.label('Desk', 86, 159, _blue);
}

void _parallel(_Drawing d) {
  d.line(50, 36, 50, 89, _blue);
  d.line(31, 89, 69, 89, _gold, 3);
  d.line(40, 101, 60, 101, _gold, 3);
  d.line(50, 101, 50, 157, _blue);
  d.line(50, 36, 230, 36, _blue);
  d.line(50, 157, 230, 157, _blue);
  d.label('+', 22, 81, _gold);
  d.label('−', 22, 108, _gold);
  d.label('6 V', 79, 96, _gold);
  d.arrow(62, 36, 111, 36, _mint);
  d.label('3 A', 86, 18, _mint);
  for (final x in [135.0, 230.0]) {
    d.dot(x, 36, _blue);
    d.dot(x, 157, _blue);
    d.arrow(x, 36, x, 67, _mint);
    d.line(x, 67, x, 77, _blue);
    d.canvas.drawRect(Rect.fromLTWH(x - 9, 77, 18, 43), d.stroke(_gold));
    d.line(x, 120, x, 157, _blue);
    d.label(x == 135 ? '2 A' : '1 A', x + 28, 56, _mint);
    d.label(x == 135 ? '3 Ω' : '6 Ω', x + 31, 98, _gold);
  }
  d.arrow(111, 157, 62, 157, _mint);
  d.label('3 A', 86, 175, _mint);
}

void _rays(_Drawing d) {
  d.line(9, 95, 279, 95);
  d.canvas.drawOval(const Rect.fromLTRB(133, 25, 155, 165), d.stroke(_blue));
  d.label('Lens', 144, 13, _blue);
  for (final x in [89.0, 199.0]) {
    d.dot(x, 95, Colors.white, 3);
    d.label('F', x, 111);
  }
  d.arrow(34, 95, 34, 45, _mint);
  d.label('Object', 35, 28, _mint);
  d.arrow(254, 95, 254, 145, _mint);
  d.label('Image', 250, 165, _mint);
  d.arrow(34, 45, 102, 45, _gold);
  d.line(102, 45, 144, 45, _gold);
  d.line(144, 45, 254, 145, _gold);
  d.arrow(34, 45, 100, 75, _rose);
  d.line(100, 75, 254, 145, _rose);
}

void _interference(_Drawing d) {
  d.label('In phase', 91, 15);
  d.label('Opposite', 223, 15);
  d.label('A', 16, 46, _blue);
  d.label('B', 16, 89, _gold);
  d.label('A+B', 17, 146, _mint, 13);
  for (final x in [36.0, 168.0]) {
    void wave(double y, double amplitude, Color color) {
      d.line(x, y, x + 110, y);
      final path = Path()..moveTo(x, y);
      for (var i = 1; i <= 110; i++) {
        path.lineTo(x + i, y - amplitude * math.sin(i * math.pi / 55));
      }
      d.canvas.drawPath(path, d.stroke(color, 2.5));
    }

    final b = x == 36 ? 16.0 : -16.0;
    wave(46, 16, _blue);
    wave(89, b, _gold);
    wave(146, 16 + b, _mint);
  }
}
