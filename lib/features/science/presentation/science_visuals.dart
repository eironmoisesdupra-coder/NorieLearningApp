import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/norie_theme.dart';
import 'moon_phases.dart';

export 'science_diagram.dart' show ScienceDiagram;

/// Built-in teaching illustrations, referenced by key from lesson cards.
class ScienceVisual extends StatelessWidget {
  const ScienceVisual(this.visual, {super.key, required this.accent});

  final String visual;
  final Color accent;

  static const known = {
    'moon-phases',
    'density-cubes',
    'precision-targets',
    'decimal-hops',
    'sigfig-highlight',
    'prefix-ladder',
    'position-time',
    'velocity-time',
  };

  @override
  Widget build(BuildContext context) {
    final child = switch (visual) {
      'moon-phases' => MoonPhases(accent: accent),
      'density-cubes' => const _DensityCubes(),
      'precision-targets' => const _PrecisionTargets(),
      'decimal-hops' => _DecimalHops(accent: accent),
      'sigfig-highlight' => _SigFigHighlight(accent: accent),
      'prefix-ladder' => _PrefixLadder(accent: accent),
      'position-time' ||
      'velocity-time' =>
        _MotionGraph(velocity: visual == 'velocity-time', accent: accent),
      _ => const SizedBox.shrink(),
    };
    return Container(
      key: ValueKey('visual:$visual'),
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1838),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: .3)),
      ),
      child: child,
    );
  }
}

class _MotionGraph extends StatelessWidget {
  const _MotionGraph({required this.velocity, required this.accent});
  final bool velocity;
  final Color accent;

  @override
  Widget build(BuildContext context) => Column(children: [
        Text(velocity ? 'Velocity (m/s)' : 'Position (m)'),
        SizedBox(
          width: double.infinity,
          height: 182,
          child: CustomPaint(painter: _MotionPainter(velocity, accent)),
        ),
        const Text('Time (s)'),
        _Caption(velocity
            ? 'B to C: steady motion at 4 m/s. Below zero, motion reverses.'
            : 'B to C: at rest, 4 m from the origin. C to D: returning.'),
      ]);
}

class _MotionPainter extends CustomPainter {
  const _MotionPainter(this.velocity, this.accent);
  final bool velocity;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final last = velocity ? 8 : 7;
    Offset point(int t, int y) => Offset(26 + t * (size.width - 39) / last,
        26 + (4 - y) * (size.height - 53) / 6);
    void label(String text, Offset center) {
      final tp = TextPainter(
        text: TextSpan(
            text: text,
            style: const TextStyle(color: Colors.white, fontSize: 12)),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
      tp.dispose();
    }

    final grid = Paint()..color = NorieColors.border;
    final axis = Paint()..color = NorieColors.textSecondary;
    for (var y = -2; y <= 4; y += 2) {
      canvas.drawLine(point(0, y), point(last, y), y == 0 ? axis : grid);
      label('$y', point(0, y) - const Offset(14, 0));
    }
    for (var t = 0; t <= last; t++) {
      canvas.drawLine(point(t, -2), point(t, 4), t == 0 ? axis : grid);
      label('$t', point(t, -2) + const Offset(0, 15));
    }
    final points = [
      point(0, velocity ? 0 : -2),
      point(2, 4),
      point(5, 4),
      point(7, 0),
      if (velocity) point(8, -2)
    ];
    final stroke = Paint()
      ..color = accent
      ..strokeWidth = 3;
    for (final (index, p) in points.indexed) {
      if (index > 0) canvas.drawLine(points[index - 1], p, stroke);
      canvas.drawCircle(p, 4, stroke);
      label('ABCDE'[index], p - const Offset(0, 13));
    }
  }

  @override
  bool shouldRepaint(_MotionPainter old) =>
      old.velocity != velocity || old.accent != accent;
}

class _Caption extends StatelessWidget {
  const _Caption(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Text(text,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: NorieColors.textSecondary, fontSize: 14, height: 1.4)),
      );
}

class _DensityCubes extends StatefulWidget {
  const _DensityCubes();
  @override
  State<_DensityCubes> createState() => _DensityCubesState();
}

class _DensityCubesState extends State<_DensityCubes> {
  int volume = 1;

  @override
  Widget build(BuildContext context) => Column(children: [
        const Text('Mass = density × volume',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Semantics(
            liveRegion: true, child: Text('Volume of each cube: $volume cm³')),
        Slider(
          min: 1,
          max: 8,
          divisions: 7,
          value: volume.toDouble(),
          semanticFormatterCallback: (value) =>
              '${value.round()} cubic centimetres per cube',
          onChanged: (value) => setState(() => volume = value.round()),
        ),
        Row(children: [
          Expanded(
              child: _Cube(
                  label: 'Aluminum',
                  density: 2.70,
                  volume: volume,
                  hue: 0xFFCBD5E1)),
          const SizedBox(width: 12),
          Expanded(
              child: _Cube(
                  label: 'Gold',
                  density: 19.3,
                  volume: volume,
                  hue: 0xFFFBBF24)),
        ]),
        const _Caption(
            'Double the volume and the mass doubles. Each metal keeps its own density.'),
      ]);
}

class _Cube extends StatelessWidget {
  const _Cube(
      {required this.label,
      required this.density,
      required this.volume,
      required this.hue});
  final String label;
  final double density;
  final int volume;
  final int hue;
  @override
  Widget build(BuildContext context) => Column(children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 174),
          child: AspectRatio(
            aspectRatio: 1.15,
            child: Transform.scale(
              scale: math.pow(volume / 8, 1 / 3).toDouble(),
              alignment: Alignment.bottomCenter,
              child: CustomPaint(painter: _CubePainter(Color(hue))),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
        Text('${density.toStringAsPrecision(3)} g/cm³',
            textAlign: TextAlign.center),
        Text('${(density * volume).toStringAsPrecision(3)} g',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Color(hue), fontSize: 17, fontWeight: FontWeight.w700)),
      ]);
}

class _CubePainter extends CustomPainter {
  _CubePainter(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final d = w * .18;
    final front = Rect.fromLTWH(w * .12, h * .28, w * .6, h * .62);
    final top = Path()
      ..moveTo(front.left, front.top)
      ..lineTo(front.left + d, front.top - d)
      ..lineTo(front.right + d, front.top - d)
      ..lineTo(front.right, front.top)
      ..close();
    final side = Path()
      ..moveTo(front.right, front.top)
      ..lineTo(front.right + d, front.top - d)
      ..lineTo(front.right + d, front.bottom - d)
      ..lineTo(front.right, front.bottom)
      ..close();
    canvas.drawPath(
        top, Paint()..color = Color.lerp(color, Colors.white, .36)!);
    canvas.drawPath(
        side, Paint()..color = Color.lerp(color, Colors.black, .48)!);
    canvas.drawRect(
        front,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color, Color.lerp(color, Colors.black, .32)!, color],
          ).createShader(front));
    final edge = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    canvas.drawRect(front, edge);
    canvas.drawPath(top, edge);
    canvas.drawPath(side, edge);
  }

  @override
  bool shouldRepaint(covariant _CubePainter old) => old.color != color;
}

// The four classic dartboards.
class _PrecisionTargets extends StatelessWidget {
  const _PrecisionTargets();
  static const _boards = [
    (
      'Accurate &\nprecise',
      [Offset(0, 0), Offset(.06, -.04), Offset(-.05, .05), Offset(.03, .06)]
    ),
    (
      'Precise,\nnot accurate',
      [Offset(.5, -.45), Offset(.56, -.4), Offset(.47, -.38), Offset(.53, -.5)]
    ),
    (
      'Accurate on\naverage only',
      [Offset(.55, .1), Offset(-.5, -.2), Offset(.1, .6), Offset(-.15, -.5)]
    ),
    (
      'Neither',
      [Offset(.6, .5), Offset(-.2, .7), Offset(.75, -.1), Offset(.3, .78)]
    ),
  ];
  @override
  Widget build(BuildContext context) => Column(children: [
        Row(children: [
          for (final (label, hits) in _boards)
            Expanded(
              child: Column(children: [
                AspectRatio(
                    aspectRatio: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: CustomPaint(painter: _TargetPainter(hits)),
                    )),
                const SizedBox(height: 4),
                Text(label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        height: 1.2)),
              ]),
            ),
        ]),
        const _Caption('Bullseye = true value. Dots = repeated measurements.'),
      ]);
}

class _TargetPainter extends CustomPainter {
  _TargetPainter(this.hits);
  final List<Offset> hits;
  @override
  void paint(Canvas canvas, Size s) {
    final c = s.center(Offset.zero);
    final r = s.shortestSide / 2;
    for (final (f, color) in [
      (1.0, const Color(0xFF1E293B)),
      (.72, const Color(0xFF334155)),
      (.44, const Color(0xFF475569)),
      (.18, const Color(0xFFEF4444)),
    ]) {
      canvas.drawCircle(c, r * f, Paint()..color = color);
    }
    for (final h in hits) {
      final p = c + Offset(h.dx * r, h.dy * r);
      canvas.drawCircle(p, r * .1, Paint()..color = const Color(0xFF22D3EE));
      canvas.drawCircle(
          p,
          r * .1,
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1);
    }
  }

  @override
  bool shouldRepaint(covariant _TargetPainter old) => false;
}

// Moving the decimal point: 602 000 → 6.02 × 10⁵ and 0.00072 → 7.2 × 10⁻⁴.
class _DecimalHops extends StatelessWidget {
  const _DecimalHops({required this.accent});
  final Color accent;
  Widget _row(String from, String hops, String to) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(from,
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.5)),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
                color: accent.withValues(alpha: .18),
                borderRadius: BorderRadius.circular(99)),
            child: Text(hops,
                style: TextStyle(
                    color: accent, fontSize: 11, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(to,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: accent)),
            ),
          ),
        ]),
      );
  @override
  Widget build(BuildContext context) => Column(children: [
        _row('602 000.', '← 5 hops', '6.02 × 10⁵'),
        _row('0.000 72', '4 hops →', '7.2 × 10⁻⁴'),
        const _Caption(
            'Hops to the left give a positive exponent; to the right, negative.'),
      ]);
}

// Significant digits coloured; non-significant zeros greyed.
class _SigFigHighlight extends StatelessWidget {
  const _SigFigHighlight({required this.accent});
  final Color accent;
  static const _examples = [
    ('205', [true, true, true], '3'),
    ('0.0042', [false, false, false, false, true, true], '2'),
    ('2.50', [true, false, true, true], '3'),
    ('2500', [true, true, false, false], '2'),
  ];
  @override
  Widget build(BuildContext context) => Column(children: [
        for (final (number, marks, count) in _examples)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text.rich(TextSpan(children: [
                    for (var i = 0; i < number.length; i++)
                      TextSpan(
                        text: number[i],
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                          color: number[i] == '.'
                              ? NorieColors.textSecondary
                              : marks[i]
                                  ? accent
                                  : NorieColors.textSecondary
                                      .withValues(alpha: .45),
                        ),
                      ),
                  ])),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text('$count significant',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 12)),
              ),
            ]),
          ),
        const _Caption(
            'Coloured digits are significant; grey ones are placeholders.'),
      ]);
}

// kilo → base → centi → milli → micro, each step with its power of ten.
class _PrefixLadder extends StatelessWidget {
  const _PrefixLadder({required this.accent});
  final Color accent;
  static const _steps = [
    ('kilo', 'k', '10³', '1 km = 1000 m'),
    ('base', '—', '10⁰', 'm, g, L'),
    ('centi', 'c', '10⁻²', '1 cm = 0.01 m'),
    ('milli', 'm', '10⁻³', '1 mg = 0.001 g'),
    ('micro', 'μ', '10⁻⁶', '1 μg = 0.000001 g'),
  ];
  @override
  Widget build(BuildContext context) => Column(children: [
        for (var i = 0; i < _steps.length; i++)
          Padding(
            padding: EdgeInsets.only(left: i * 10.0, bottom: 5),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: .08 + i * .04),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: accent.withValues(alpha: .35)),
              ),
              child: Row(children: [
                SizedBox(
                    width: 46,
                    child: Text(_steps[i].$1,
                        style: const TextStyle(fontWeight: FontWeight.w800))),
                SizedBox(
                    width: 22,
                    child: Text(_steps[i].$2,
                        style: TextStyle(
                            color: accent, fontWeight: FontWeight.w900))),
                SizedBox(
                    width: 44,
                    child: Text(_steps[i].$3,
                        style: const TextStyle(fontWeight: FontWeight.w700))),
                Expanded(
                    child: Text(_steps[i].$4,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: NorieColors.textSecondary, fontSize: 12))),
              ]),
            ),
          ),
        const _Caption(
            'Going down a step makes the unit smaller, so the number gets bigger.'),
      ]);
}
