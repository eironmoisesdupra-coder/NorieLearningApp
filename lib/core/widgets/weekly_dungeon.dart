import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../audio/norie_audio_manager.dart';

import 'norie_fun.dart';

part 'vesper_portrait.dart';
part 'vault_sequence.dart';

const dungeonViolet = Color(0xffbf99ff);
const dungeonGold = Color(0xffffcf63);

class DungeonWall extends StatelessWidget {
  const DungeonWall({super.key, required this.child, this.phase = 1});
  final Widget child;
  final double phase;

  @override
  Widget build(BuildContext context) => Stack(fit: StackFit.expand, children: [
        RepaintBoundary(
            child: CustomPaint(painter: _GatePainter(math.min(.7, phase)))),
        child,
      ]);
}

class _GatePainter extends CustomPainter {
  const _GatePainter(this.phase);
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xff0e0b1a);
    canvas.drawRect(Offset.zero & size, paint);
    final center = size.width / 2;
    final half = math.min(center - 22, 368.0);
    final door = Path()
      ..moveTo(center - half, size.height)
      ..lineTo(center - half, 165)
      ..quadraticBezierTo(center - half, 66, center, 14)
      ..quadraticBezierTo(center + half, 66, center + half, 165)
      ..lineTo(center + half, size.height);
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    canvas.translate(center, size.height * .4);
    canvas.scale(1 + .07 * _beat(phase, .125, .25));
    canvas.translate(-center, -size.height * .4);
    for (var row = 0; row * 32 < size.height; row++) {
      for (var column = -1; column * 68 < size.width; column++) {
        final left = column * 68.0 + (row.isOdd ? 34 : 0);
        if (row * 32 >= 165 && left >= center - half && left + 66 <= center + half) {
          continue;
        }
        paint.color = const [
          Color(0xff29223e),
          Color(0xff332947),
          Color(0xff201b36)
        ][(row + column) % 3];
        canvas.drawRRect(
            RRect.fromRectAndRadius(
                Rect.fromLTWH(left, row * 32.0, 66, 30),
                const Radius.circular(3)),
            paint);
      }
    }
    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..color = const Color(0xff54406f);
    canvas.drawPath(door, paint);
    paint.style = PaintingStyle.fill;
    canvas.save();
    canvas.clipPath(door);
    final opening = _beat(phase, .25, .375);
    final hub = Offset(center, size.height * .405);
    final radius = math.min(half * .74, size.height * .27);
    paint.shader = RadialGradient(colors: [
      Color.lerp(const Color(0xff090716), const Color(0xff854eca),
          _beat(phase, .5, .68))!,
      const Color(0xff100d22)
    ]).createShader(Rect.fromCircle(center: hub, radius: half * 1.4));
    canvas.drawRect(Offset.zero & size, paint);
    paint.shader = null;
    for (final side in [-1.0, 1.0]) {
      canvas.save();
      canvas.translate(hub.dx, hub.dy);
      canvas.scale(side, 1);
      canvas.drawPath(
          Path()
            ..moveTo(half * .38, -hub.dy)
            ..lineTo(half * .68, -hub.dy)
            ..lineTo(-half * .42, radius)
            ..lineTo(-half * .55, radius),
          paint..color = const Color(0x10e6dfff));
      if (opening < 1) {
        canvas.translate(opening * half, 0);
        final slab = Rect.fromLTWH(0, -hub.dy, half, size.height);
        canvas.clipRect(slab);
        paint
          ..color = Colors.white
          ..shader = const LinearGradient(colors: [
            Color(0xff54416a),
            Color(0xff201b32),
            Color(0xff393047)
          ]).createShader(slab);
        canvas.drawRect(slab, paint);
        paint
          ..shader = null
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..color = const Color(0xff120f23);
        for (var index = 1; index < 5; index++) {
          canvas.drawLine(Offset(index * half / 5, -hub.dy),
              Offset(index * half / 5, size.height), paint);
        }
        for (final ring in [.42, .52, .88, 1.0]) {
          canvas.drawCircle(
              Offset.zero,
              radius * ring,
              paint
                ..color = const Color(0xff181024)
                ..strokeWidth = 8);
          canvas.drawCircle(
              Offset.zero,
              radius * ring,
              paint
                ..color = const Color(0xffbc8442)
                ..strokeWidth = 2);
        }
        canvas.drawLine(Offset(1, -hub.dy), Offset(1, size.height),
            paint..color = dungeonGold);
        paint.style = PaintingStyle.fill;
        canvas.drawPath(
            Path()
              ..moveTo(0, -radius * .39)
              ..lineTo(radius * .24, 0)
              ..lineTo(0, radius * .39)
              ..close(),
            paint);
        for (var mark = 0; mark < 10; mark++) {
          final angle = (mark + .5) * math.pi / 10;
          canvas.drawCircle(
              Offset(math.sin(angle), math.cos(angle)) * radius * .69,
              3,
              paint..color = dungeonViolet);
        }
      }
      canvas.restore();
    }
    canvas.restore();
    for (final side in [-1, 1]) {
      final torch = Offset(
          center + side * (half - 9), math.min(182.0, size.height * .32));
      final ignition = _beat(phase, side < 0 ? .015 : .055, .125);
      final shaft = Rect.fromCenter(
          center: Offset(torch.dx, size.height / 2),
          width: 26,
          height: size.height);
      paint
        ..color = Colors.white
        ..shader = const LinearGradient(colors: [
          Color(0xff100c1f),
          Color(0xff574165),
          Color(0xff161024)
        ]).createShader(shaft);
      canvas.drawRect(shaft, paint);
      paint
        ..shader = null
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      for (var link = 0; link < 6; link++) {
        canvas.drawOval(
            Rect.fromCenter(
                center: Offset(torch.dx - side * link * 1.5, link * 9.0),
                width: link.isOdd ? 4 : 8,
                height: 13),
            paint..color = const Color(0xff92745d));
      }
      paint.style = PaintingStyle.fill;
      if (ignition == 0) continue;
      final glow = Rect.fromCircle(
          center: torch - const Offset(0, 28), radius: 90 * ignition);
      paint.shader =
          const RadialGradient(colors: [Color(0xccff9b37), Color(0x00ff6022)])
              .createShader(glow);
      canvas.drawOval(glow, paint);
      paint.shader = null;
      for (var spark = 0; spark < 9; spark++) {
        final age = (phase * 6 + spark * .37) % 1;
        canvas.drawCircle(
            torch + Offset(math.sin(spark + age * 7) * 12, -24 - age * 94),
            1.4 * (1 - age),
            paint..color = dungeonGold);
      }
      paint.color = const Color(0xff936343);
      canvas.drawRect(
          Rect.fromCenter(center: torch, width: 8, height: 38), paint);
      for (final inner in [false, true]) {
        final height =
            ((inner ? 21 : 35) + math.sin(phase * 128 + side) * 4) * ignition;
        final width = inner ? 6.0 : 12.0;
        final flame = Path()
          ..moveTo(0, -height)
          ..quadraticBezierTo(width * 2, 3, 0, 4)
          ..quadraticBezierTo(-width * 2, 2, 0, -height);
        paint.color = inner ? dungeonGold : const Color(0xffff682c);
        canvas.drawPath(flame.shift(torch - const Offset(0, 16)), paint);
      }
    }
    paint
      ..color = Colors.white
      ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x00100b1d), Color(0x3366598b), Color(0xee0b0a18)],
          stops: [.32, .46, .74]).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, paint);
    paint
      ..shader = null
      ..color =
          Color.lerp(Colors.black, Colors.transparent, _beat(phase, 0, .13))!;
    canvas.drawRect(Offset.zero & size, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_GatePainter oldDelegate) => phase != oldDelegate.phase;
}

class DungeonDragon extends StatelessWidget {
  const DungeonDragon(
      {super.key, required this.size, this.phase = 1, this.wings = false});
  final double size, phase;
  final bool wings;

  @override
  Widget build(BuildContext context) => CustomPaint(
      size: Size(wings ? size * 1.8 : size, size),
      painter: wings ? _VesperPortrait(phase) : const _DragonPainter());
}

class _DragonPainter extends CustomPainter {
  const _DragonPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(size.height / 100);
    final paint = Paint();
    void facet(Color color, List<double> points) {
      final shape = Path()..moveTo(points[0], points[1]);
      for (var index = 2; index < points.length; index += 2) {
        shape.lineTo(points[index], points[index + 1]);
      }
      canvas.drawPath(shape..close(), paint..color = color);
    }

    const ink = Color(0xff190f30);
    for (final side in [-1.0, 1.0]) {
      canvas.save();
      canvas.scale(side, 1);
      facet(dungeonGold, [12, -17, 38, -47, 34, -17, 18, -4]);
      facet(const Color(0xffde782d), [28, -15, 38, -47, 34, -14, 18, -4]);
      facet(dungeonViolet,
          [0, -41, 19, -21, 47, -19, 34, 0, 44, 6, 21, 22, 16, 39, 0, 48]);
      facet(const Color(0xff7743cc),
          [0, -29, 18, -13, 40, -15, 28, 1, 35, 7, 16, 21, 13, 36, 0, 43]);
      facet(ink, [4, 5, 33, -9, 21, 12, 9, 14]);
      facet(dungeonGold, [9, 6, 26, 0, 18, 9, 11, 10]);
      facet(ink, [15, 4, 18, 3, 16, 10]);
      facet(const Color(0xff45227e), [0, 6, 17, 21, 14, 34, 0, 37]);
      facet(dungeonViolet, [0, 9, 16, 21, 0, 25]);
      facet(ink, [4, 27, 12, 24, 10, 30, 6, 31]);
      facet(Colors.white, [8, 36, 15, 33, 12, 44]);
      canvas.restore();
    }
    facet(dungeonGold, [0, -31, 6, -18, 0, -8, -6, -18]);
  }

  @override
  bool shouldRepaint(_DragonPainter oldDelegate) => false;
}

class VaultSeals extends StatelessWidget {
  const VaultSeals({super.key, required this.value, required this.total});
  final double value;
  final int total;

  @override
  Widget build(BuildContext context) => Row(children: [
        for (var index = 0; index < total; index++)
          Expanded(
              child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Icon(
                      value >= index + 1
                          ? Icons.diamond_rounded
                          : Icons.diamond_outlined,
                      size: 18,
                      color: Color.lerp(dungeonViolet, dungeonGold,
                          (value - index).clamp(0.0, 1.0)))))
      ]);
}

class DungeonProgress extends StatelessWidget {
  const DungeonProgress(
      {super.key,
      required this.completed,
      required this.total,
      required this.section});
  final int completed, total;
  final String section;

  @override
  Widget build(BuildContext context) => Row(children: [
        const RepaintBoundary(child: DungeonDragon(size: 54, wings: true)),
        const SizedBox(width: 10),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(section,
              style: const TextStyle(
                  color: dungeonGold, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Semantics(
              label: '$completed of $total seals opened',
              child: TweenAnimationBuilder<double>(
                tween: Tween(
                    begin: completed.toDouble(), end: completed.toDouble()),
                duration: NorieMotion.reduced(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 360),
                builder: (context, value, _) =>
                    VaultSeals(value: value, total: total),
              )),
        ])),
      ]);
}
