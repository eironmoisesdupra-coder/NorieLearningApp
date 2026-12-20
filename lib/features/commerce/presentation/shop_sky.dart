import 'dart:math' as math;
import 'package:flutter/material.dart';

class ShopSky extends CustomPainter {
  const ShopSky();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xff26367d),
          Color(0xff101637),
          Color(0xff090d24),
          Color(0xff322059)
        ],
      ).createShader(bounds);
    canvas.drawRect(bounds, paint);
    final random = math.Random(32);
    paint.shader = null;
    for (var index = 0; index < size.width * size.height / 2100; index++) {
      final point = Offset(
          random.nextDouble() * size.width, random.nextDouble() * size.height);
      paint.color =
          Colors.white.withValues(alpha: .18 + random.nextDouble() * .62);
      canvas.drawCircle(point, .4 + random.nextDouble(), paint);
      if (index % 17 == 0) {
        canvas.drawLine(
            point - const Offset(0, 4), point + const Offset(0, 4), paint);
        canvas.drawLine(
            point - const Offset(3, 0), point + const Offset(3, 0), paint);
      }
    }
    final radius = (size.width * .11).clamp(46.0, 122.0);
    canvas.save();
    canvas.translate(size.width - radius * .37, 108);
    canvas.rotate(-.32);
    final planet = Rect.fromCircle(center: Offset.zero, radius: radius);
    final ring = Rect.fromCenter(
        center: Offset.zero, width: radius * 3.7, height: radius * .64);
    final rim = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * .065
      ..color = const Color(0xff9076cd);
    canvas.drawOval(ring, rim);
    paint.shader = const RadialGradient(
        center: Alignment(-.63, -.7),
        radius: .87,
        colors: [
          Color(0xffffc493),
          Color(0xffd46aad),
          Color(0xff534294),
          Color(0xff181c49)
        ]).createShader(planet);
    canvas.drawOval(planet, paint);
    canvas.save();
    canvas.clipPath(Path()..addOval(planet));
    for (final band in [-.65, -.49, -.28, .44]) {
      canvas.drawArc(ring.shift(Offset(0, radius * band)), 0, math.pi, false,
          rim..color = Colors.white12);
    }
    canvas.restore();
    canvas.drawArc(
        ring, 0, math.pi, false, rim..color = const Color(0xffe8aff1));
    canvas.drawArc(
        ring.inflate(radius * .09), 0, math.pi, false, rim..strokeWidth = 1.3);
    canvas.restore();
    final horizon = Rect.fromCenter(
        center: Offset(size.width * .18, size.height + 155),
        width: size.width * 1.85,
        height: 450);
    paint.shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xff5379bd), Color(0xff253878), Color(0xff111939)],
        stops: [0, .035, .16]).createShader(horizon);
    canvas.drawOval(horizon, paint);
  }

  @override
  bool shouldRepaint(ShopSky oldDelegate) => false;
}

class ShopShelf extends StatelessWidget {
  const ShopShelf(
      {super.key,
      required this.items,
      required this.minimumWidth,
      required this.maxColumns});
  final List<Widget> items;
  final double minimumWidth;
  final int maxColumns;

  @override
  Widget build(BuildContext context) =>
      LayoutBuilder(builder: (context, bounds) {
        final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
        final columns =
            ((bounds.maxWidth + 12) / (minimumWidth * math.max(1, scale) + 12))
                .floor()
                .clamp(1, maxColumns);
        return Column(spacing: 16, children: [
          for (var start = 0; start < items.length; start += columns)
            IntrinsicHeight(
                child: Row(
                    spacing: 12,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                  for (var index = start; index < start + columns; index++)
                    Expanded(
                        child: index < items.length
                            ? items[index]
                            : const SizedBox.shrink()),
                ])),
        ]);
      });
}
