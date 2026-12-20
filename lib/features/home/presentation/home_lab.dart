import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_fun.dart';

class HomeLab extends StatelessWidget {
  const HomeLab({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(alignment: Alignment.center, children: [
          const Positioned.fill(
              child:
                  RepaintBoundary(child: CustomPaint(painter: _Observatory()))),
          Positioned(
              left: 14,
              bottom: 4,
              child: RepaintBoundary(
                  child: TweenAnimationBuilder<double>(
                tween:
                    Tween(begin: NorieMotion.reduced(context) ? 1 : 0, end: 1),
                duration: NorieMotion.reduced(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 3200),
                curve: Curves.easeInOut,
                builder: (_, phase, __) => CustomPaint(
                    size: const Size(58, 46), painter: _Projection(phase)),
              ))),
          Padding(
              padding: const EdgeInsets.fromLTRB(12, 20, 12, 22), child: child),
        ]),
      );
}

class _Observatory extends CustomPainter {
  const _Observatory();

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final deck = size.height - 32;
    final sky = Offset.zero & size;
    final paint = Paint();
    canvas.drawRect(
        sky,
        paint
          ..shader = const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xff151a48),
                Color(0xff3851a0),
                Color(0xff61cde3)
              ]).createShader(sky));
    paint.shader = null;
    final random = math.Random(74);
    for (var star = 0; star < width / 5; star++) {
      final center =
          Offset(random.nextDouble() * width, random.nextDouble() * deck);
      canvas.drawCircle(center, .5 + random.nextDouble(),
          paint..color = const Color(0xffc2edff));
      if (star % 13 == 0) {
        canvas.drawLine(
            center - const Offset(0, 4), center + const Offset(0, 4), paint);
        canvas.drawLine(
            center - const Offset(3, 0), center + const Offset(3, 0), paint);
      }
    }
    canvas.save();
    canvas.translate(
        width < 500 ? width - 22 : width * .85, width < 500 ? 21 : deck * .32);
    canvas.rotate(-.34);
    final radius = width < 500 ? 12.0 : math.min(width * .083, 42.0);
    final planet = Rect.fromCircle(center: Offset.zero, radius: radius);
    final ring = Rect.fromCenter(
        center: Offset.zero, width: radius * 3.6, height: radius * .72);
    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..color = const Color(0xffffcc92);
    canvas.drawOval(ring, paint);
    canvas.drawOval(
        planet,
        paint
          ..style = PaintingStyle.fill
          ..shader = const RadialGradient(
              center: Alignment(-.45, -.6),
              radius: .85,
              colors: [
                Color(0xffffe18c),
                Color(0xfff58066),
                Color(0xff983b75)
              ]).createShader(planet));
    canvas.drawArc(
        ring,
        0,
        math.pi,
        false,
        paint
          ..shader = null
          ..style = PaintingStyle.stroke);
    canvas.restore();
    final horizon =
        Rect.fromLTWH(-width * .22, deck * .72, width * 1.44, deck * 1.3);
    canvas.drawOval(
        horizon,
        paint
          ..strokeWidth = 7
          ..color = const Color(0xff88eaff));
    canvas.drawOval(
        horizon,
        paint
          ..style = PaintingStyle.fill
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff459bc4), Color(0xff143661)],
          ).createShader(Rect.fromLTRB(0, horizon.top, width, deck)));
    paint.shader = null;
    for (final side in [0.0, width]) {
      final support = Path()
        ..moveTo(side, deck)
        ..quadraticBezierTo(side, 0, width * .5, -9);
      canvas.drawPath(
          support,
          paint
            ..style = PaintingStyle.stroke
            ..strokeWidth = 16
            ..color = const Color(0xff23345d));
      canvas.drawPath(
          support,
          paint
            ..strokeWidth = 2
            ..color = const Color(0xff7397c6));
    }
    paint.style = PaintingStyle.fill;
    canvas.drawRect(Rect.fromLTWH(0, deck, width, 32),
        paint..color = const Color(0xff101d39));
    final bench = Rect.fromLTWH(0, deck, width, 15);
    canvas.drawRect(
        bench,
        paint
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff638eb2), Color(0xff263e68)],
          ).createShader(bench));
    paint.shader = null;
    for (double tick = 82; tick < width - 8; tick += 6) {
      canvas.drawLine(
          Offset(tick, deck + 14),
          Offset(tick, deck + (tick % 30 == 22 ? 8 : 11)),
          paint
            ..strokeWidth = 1
            ..color = const Color(0x669deaff));
    }
    if (width >= 440) {
      canvas.drawOval(Rect.fromLTWH(78, deck - 2, 58, 8),
          paint..color = const Color(0x77071328));
      for (var tube = 0; tube < 3; tube++) {
        final left = 86.0 + tube * 15;
        final glass = RRect.fromRectAndRadius(
            Rect.fromLTWH(left, deck - 34, 10, 34), const Radius.circular(5));
        canvas.drawRRect(glass, paint..color = const Color(0x55e5f9ff));
        canvas.drawRRect(
            RRect.fromRectAndRadius(
                Rect.fromLTRB(
                    left + 1, deck - 20 + tube * 5, left + 9, deck - 1),
                const Radius.circular(4)),
            paint
              ..color = const [
                NorieColors.cyan,
                NorieColors.orange,
                NorieColors.green
              ][tube]);
        canvas.drawLine(Offset(left + 3, deck - 29), Offset(left + 3, deck - 8),
            paint..color = const Color(0xaaffffff));
      }
      canvas.drawRect(Rect.fromLTWH(81, deck - 9, 50, 5),
          paint..color = NorieColors.surfaceElevated);
    }
    canvas.drawRect(Rect.fromLTWH(0, deck, width, 2),
        paint..color = const Color(0xff93effc));
    for (var panel = 0; panel < 6; panel++) {
      canvas.drawRect(
          Rect.fromLTWH(width - 20 - panel * 12, deck + 21, 7, 3),
          paint
            ..color = panel < 2 ? NorieColors.cyan : const Color(0xff41527a));
    }
  }

  @override
  bool shouldRepaint(_Observatory oldDelegate) => false;
}

class _Projection extends CustomPainter {
  const _Projection(this.phase);
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = NorieColors.cyan;
    final beam = Rect.fromCircle(center: const Offset(29, 29), radius: 29);
    canvas.drawOval(
        beam,
        paint
          ..shader = const RadialGradient(
                  colors: [Color(0x9922d3ee), Color(0x0022d3ee)])
              .createShader(beam));
    paint.shader = null;
    canvas.drawOval(const Rect.fromLTWH(2, 32, 54, 10),
        paint..color = NorieColors.background);
    paint.color = NorieColors.cyan;
    canvas.drawOval(const Rect.fromLTWH(4, 30, 50, 9), paint);
    canvas.drawOval(
        const Rect.fromLTWH(7, 30, 44, 6), paint..color = NorieColors.surface);
    canvas.translate(29, 16 + 2 * math.sin(phase * math.pi * 4));
    canvas.rotate(.22 * math.sin(phase * math.pi * 2));
    void atom(Offset center, double radius, Color color, Color shade) {
      final sphere = Rect.fromCircle(center: center, radius: radius);
      canvas.drawOval(
          sphere,
          paint
            ..shader = RadialGradient(
              center: const Alignment(-.4, -.45),
              radius: .82,
              colors: [Colors.white, color, shade],
              stops: const [0, .35, 1],
            ).createShader(sphere));
      paint.shader = null;
    }

    for (final direction in [-1, 1]) {
      final hydrogen = Offset(direction * 12, 9.3);
      canvas.drawLine(
          Offset.zero,
          hydrogen,
          paint
            ..strokeWidth = 3
            ..color = NorieColors.cyan);
      atom(hydrogen, 4.5, Colors.white, const Color(0xff65b8da));
    }
    atom(Offset.zero, 7.5, const Color(0xffff7269), const Color(0xffa41c49));
  }

  @override
  bool shouldRepaint(_Projection oldDelegate) => phase != oldDelegate.phase;
}
