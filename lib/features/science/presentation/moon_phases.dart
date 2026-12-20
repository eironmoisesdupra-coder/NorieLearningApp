import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/norie_theme.dart';

class MoonPhases extends StatefulWidget {
  const MoonPhases({super.key, required this.accent});

  final Color accent;

  @override
  State<MoonPhases> createState() => _MoonPhasesState();
}

class _MoonPhasesState extends State<MoonPhases> {
  static const names = [
    'New Moon',
    'Waxing crescent',
    'First quarter',
    'Waxing gibbous',
    'Full Moon',
    'Waning gibbous',
    'Last quarter',
    'Waning crescent',
  ];
  int phase = 2;

  void move(int steps) =>
      setState(() => phase = (phase + steps) % names.length);

  @override
  Widget build(BuildContext context) {
    final angle = phase * math.pi / 4;
    final percent = (50 * (1 - math.cos(angle))).round();
    final separation = math.min(phase, 8 - phase) * 45;
    return Column(children: [
      const Text('View from Earth',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      const SizedBox(height: 8),
      Row(children: [
        IconButton(
            tooltip: 'Previous phase',
            onPressed: () => move(-1),
            icon: const Icon(Icons.chevron_left_rounded)),
        Expanded(
            child: Center(
                child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 216),
          child: AspectRatio(
              aspectRatio: 1,
              child: Image.asset(
                'assets/science/moon/$phase.webp',
                excludeFromSemantics: true,
              )),
        ))),
        IconButton(
            tooltip: 'Next phase',
            onPressed: () => move(1),
            icon: const Icon(Icons.chevron_right_rounded)),
      ]),
      Semantics(
          liveRegion: true,
          child: Text('${names[phase]} · $percent% lit',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: widget.accent,
                  fontSize: 17,
                  fontWeight: FontWeight.bold))),
      const Divider(height: 24),
      const Text('Orbit viewed from above the North Pole',
          textAlign: TextAlign.center),
      const SizedBox(height: 6),
      CustomPaint(
          size: const Size(192, 128), painter: _Orbit(angle, widget.accent)),
      Text('Sun–Earth–Moon angle: $separation°', textAlign: TextAlign.center),
      const SizedBox(height: 6),
      const Text(
          'Sunlight comes from the right. Half the Moon faces the Sun, but we see different amounts of that half as the Moon orbits Earth.',
          textAlign: TextAlign.center),
      const SizedBox(height: 6),
      const Text(
          'Illustrative surface, north up. Sizes and distances not to scale; eclipses omitted.',
          textAlign: TextAlign.center,
          style: TextStyle(color: NorieColors.textSecondary, fontSize: 13)),
    ]);
  }
}

class _Orbit extends CustomPainter {
  const _Orbit(this.angle, this.accent);
  final double angle;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final earth = size.center(Offset.zero);
    final radius = math.min(size.height * .4, size.width * .27);
    final moon = earth + Offset.fromDirection(-angle, radius);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = NorieColors.textSecondary;
    canvas.drawCircle(earth, radius, line);
    canvas.drawLine(earth, moon, line..color = accent);
    line.color = const Color(0xFFFFD37B);
    for (final offset in [-28.0, 0.0, 28.0]) {
      final tip = Offset(earth.dx + radius + 14, earth.dy + offset);
      canvas.drawLine(Offset(size.width, tip.dy), tip, line);
      canvas.drawLine(tip, tip + const Offset(5, -4), line);
      canvas.drawLine(tip, tip + const Offset(5, 4), line);
    }
    canvas.drawCircle(earth, 14, Paint()..color = const Color(0xFF265099));
    canvas.drawArc(Rect.fromCircle(center: earth, radius: 14), -math.pi / 2,
        math.pi, true, Paint()..color = NorieColors.cyan);
    canvas.drawCircle(moon, 9, Paint()..color = NorieColors.surfaceElevated);
    canvas.drawArc(Rect.fromCircle(center: moon, radius: 9), -math.pi / 2,
        math.pi, true, Paint()..color = Colors.white);
    canvas.drawCircle(moon, 9, line..color = accent);
  }

  @override
  bool shouldRepaint(_Orbit oldDelegate) =>
      angle != oldDelegate.angle || accent != oldDelegate.accent;
}
