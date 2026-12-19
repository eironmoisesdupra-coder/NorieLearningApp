import 'dart:math' as math;

import 'package:flutter/material.dart';

part 'diagram_physics.dart';
part 'diagram_chemistry.dart';
part 'diagram_biology.dart';
part 'diagram_earth.dart';

/// A lesson-specific figure with a text equivalent below the drawing.
class ScienceDiagram extends StatelessWidget {
  const ScienceDiagram({super.key, required this.lessonId});

  final String lessonId;

  static String? titleFor(String lessonId) => _figures[lessonId]?.title;

  @override
  Widget build(BuildContext context) {
    final figure = _figures[lessonId];
    if (figure == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Semantics(
        container: true,
        image: true,
        label: '${figure.title}. ${figure.caption}',
        excludeSemantics: true,
        child: Container(
          decoration: BoxDecoration(
            color: _night,
            borderRadius: BorderRadius.circular(18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(figure.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: _mint, fontSize: 16, fontWeight: FontWeight.bold)),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: AspectRatio(
                aspectRatio: 288 / 190,
                child: CustomPaint(painter: _DiagramPainter(figure)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(figure.caption,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 14, height: 1.4)),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Figure {
  const _Figure(this.title, this.caption, this.draw);
  final String title;
  final String caption;
  final void Function(_Drawing) draw;
}

const _figures = {
  ..._physicsFigures,
  ..._chemistryFigures,
  ..._biologyFigures,
  ..._earthFigures,
};

const _night = Color(0xFF0D1838);
const _mint = Color(0xFF67E6CD);
const _gold = Color(0xFFFFD37B);
const _rose = Color(0xFFFF9CA8);
const _blue = Color(0xFF91C6FF);
const _grid = Color(0xFF7384A6);

class _DiagramPainter extends CustomPainter {
  const _DiagramPainter(this.figure);
  final _Figure figure;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 288);
    figure.draw(_Drawing(canvas));
    canvas.restore();
  }

  @override
  bool shouldRepaint(_DiagramPainter oldDelegate) =>
      figure != oldDelegate.figure;
}

class _Drawing {
  _Drawing(this.canvas);
  final Canvas canvas;

  Paint stroke(Color color, [double width = 2]) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  void line(double x, double y, double u, double v,
          [Color color = _grid, double width = 2]) =>
      canvas.drawLine(Offset(x, y), Offset(u, v), stroke(color, width));

  void arrow(double x, double y, double u, double v, Color color) {
    final tip = Offset(u, v);
    final direction = (tip - Offset(x, y)).direction;
    final paint = stroke(color, 2.5);
    canvas.drawLine(Offset(x, y), tip, paint);
    for (final angle in [-.52, .52]) {
      canvas.drawLine(
          tip, tip - Offset.fromDirection(direction + angle, 7), paint);
    }
  }

  void dot(double x, double y, Color color, [double radius = 4]) =>
      canvas.drawCircle(Offset(x, y), radius, Paint()..color = color);

  void label(String text, double x, double y,
      [Color color = Colors.white, double size = 15]) {
    final painter = TextPainter(
      text: TextSpan(
          text: text,
          style: TextStyle(
              color: color, fontWeight: FontWeight.w600, fontSize: size)),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
        canvas, Offset(x - painter.width / 2, y - painter.height / 2));
    painter.dispose();
  }
}
