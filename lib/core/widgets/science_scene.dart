import 'dart:math';

import 'package:flutter/material.dart';

import '../theme/norie_theme.dart';
import 'norie_fun.dart';
import '../../features/accessibility/presentation/norie_accessibility_scope.dart';

enum ScienceSky {
  discovery(0xff123958, 0xff241e49, [0, 1, 2, 3]),
  biology(0xff10463e, 0xff132d47, [0, 5, 0, 3]),
  chemistry(0xff103d55, 0xff342553, [4, 1, 4, 3]),
  physics(0xff32264d, 0xff113750, [6, 1, 6, 3]),
  space(0xff192d54, 0xff41224b, [2, 3, 2, 3]);

  const ScienceSky(this.start, this.end, this.motifs);
  final int start, end;
  final List<int> motifs;

  static ScienceSky forField(String field) => switch (field) {
        'Biology' => biology,
        'Chemistry' => chemistry,
        'Physics' => physics,
        'Earth & Space' => space,
        _ => discovery,
      };
}

class ScienceScene extends StatefulWidget {
  const ScienceScene(
      {super.key,
      required this.child,
      this.sky = ScienceSky.discovery,
      this.subtle = false});
  final Widget child;
  final ScienceSky sky;
  final bool subtle;

  @override
  State<ScienceScene> createState() => _ScienceSceneState();
}

class _ScienceSceneState extends State<ScienceScene> {
  final seed = Random().nextInt(100000);

  @override
  Widget build(BuildContext context) {
    final quiet = MediaQuery.highContrastOf(context) ||
        NorieAccessibilityScope.readingFocusOf(context);
    final still = NorieMotion.reduced(context);
    return Stack(fit: StackFit.expand, children: [
      if (!quiet)
        IgnorePointer(
          child: RepaintBoundary(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(widget.sky.start),
                    NorieColors.background,
                    Color(widget.sky.end)
                  ],
                ),
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: still ? 1 : 0, end: 1),
                duration: still ? Duration.zero : const Duration(seconds: 12),
                builder: (_, phase, __) => CustomPaint(
                    painter: _LabArt(
                        seed, still ? 1 : phase, widget.sky, widget.subtle)),
              ),
            ),
          ),
        ),
      widget.child,
    ]);
  }
}

class _LabArt extends CustomPainter {
  const _LabArt(this.seed, this.phase, this.sky, this.subtle);
  final ScienceSky sky;
  final bool subtle;
  final int seed;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(seed);
    final ink = Paint()..color = const Color(0xff09203b);
    final highlight = Paint()..color = const Color(0xffe1fffc);
    for (var index = 0; index < 16; index++) {
      final angle = random.nextDouble() * pi * 2;
      final drift =
          Offset.fromDirection(angle, 18 * sin(phase * pi * 2 + angle));
      final column = index % 4;
      final row = index ~/ 4;
      final center = Offset([.045, .955, .28, .73][column] * size.width,
          (row + [.15, .66, .8, .32][column]) * size.height / 4);
      canvas.save();
      canvas.translate(center.dx + drift.dx, center.dy + drift.dy);
      canvas.rotate(.32 * sin(angle + phase * pi * 2));
      canvas.scale(column < 2 ? 1 : .58);
      final fill = Paint();
      switch (sky.motifs[(row + column) % 4]) {
        case 4:
          for (final side in [-1.0, 1.0]) {
            final atom = Offset(side * 16, 8);
            canvas.drawLine(Offset.zero, atom, highlight..strokeWidth = 4);
            canvas.drawCircle(atom, 6, highlight);
          }
          canvas.drawCircle(
              Offset.zero, 11, fill..color = const Color(0xffff7979));
          canvas.drawCircle(const Offset(-3, -4), 2, highlight);
        case 5:
          for (var step = -3; step <= 3; step++) {
            final delta = Offset(12 * sin(step * .9 + phase * 2 * pi), 0);
            final mid = Offset(0, step * 6);
            canvas.drawLine(
                mid - delta, mid + delta, highlight..strokeWidth = 1.5);
            canvas.drawCircle(
                mid - delta, 3, fill..color = const Color(0xff57e7b8));
            canvas.drawCircle(
                mid + delta, 3, fill..color = const Color(0xffffad76));
          }
        case 6:
          final wave = Path();
          for (var sample = -24; sample <= 24; sample++) {
            final height = 10 * sin(sample * pi / 16 + phase * 2 * pi);
            if (sample == -24) {
              wave.moveTo(sample.toDouble(), height);
            } else {
              wave.lineTo(sample.toDouble(), height);
            }
          }
          canvas.drawPath(
              wave,
              fill
                ..color = const Color(0xffffce61)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 3
                ..strokeCap = StrokeCap.round);
        case 0:
          fill.color = const Color(0xff57e7b8);
          for (var ray = 0; ray < 10; ray++) {
            final direction = Offset.fromDirection(ray * pi / 5);
            final tip = Offset(direction.dx * 21, direction.dy * 15);
            canvas.drawLine(Offset.zero, tip, fill..strokeWidth = 2);
            canvas.drawCircle(tip, 2, fill);
          }
          canvas.drawOval(const Rect.fromLTRB(-17, -11, 17, 11), fill);
          for (final eye in [-5.0, 5.0]) {
            canvas.drawCircle(Offset(eye, -2), 2, ink);
          }
          canvas.drawArc(
              const Rect.fromLTRB(-4, 0, 4, 6),
              0,
              pi,
              false,
              Paint()
                ..color = ink.color
                ..style = PaintingStyle.stroke
                ..strokeWidth = 1.8);
        case 1:
          fill
            ..color = const Color(0xff69dbff)
            ..strokeWidth = 2
            ..style = PaintingStyle.stroke;
          for (var orbit = 0; orbit < 3; orbit++) {
            canvas.rotate(pi / 3);
            canvas.drawOval(const Rect.fromLTRB(-22, -8, 22, 8), fill);
            canvas.drawCircle(const Offset(22, 0), 3, highlight);
          }
          canvas.drawCircle(
              Offset.zero, 5, Paint()..color = const Color(0xffffbc62));
        case 2:
          canvas.rotate(-.4);
          canvas.drawCircle(
              Offset.zero, 15, fill..color = const Color(0xffb396ff));
          canvas.drawCircle(const Offset(-5, -7), 3, highlight);
          canvas.drawArc(
              const Rect.fromLTRB(-24, -6, 24, 6),
              -.45,
              pi + .9,
              false,
              fill
                ..color = const Color(0xffffac80)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 4);
        case 3:
          final star = Path();
          for (var point = 0; point < 10; point++) {
            final tip = Offset.fromDirection(
                point * pi / 5 - pi / 2, point.isEven ? 17 : 8);
            if (point == 0) {
              star.moveTo(tip.dx, tip.dy);
            } else {
              star.lineTo(tip.dx, tip.dy);
            }
          }
          canvas.drawPath(star..close(), fill..color = const Color(0xffffce61));
          canvas.drawCircle(const Offset(-3, -4), 2, highlight);
      }
      canvas.restore();
    }
    if (subtle) {
      canvas.drawColor(
          NorieColors.background
              .withValues(alpha: size.width < 850 ? .82 : .63),
          BlendMode.srcOver);
    }
  }

  @override
  bool shouldRepaint(_LabArt oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.seed != seed ||
      oldDelegate.sky != sky ||
      oldDelegate.subtle != subtle;
}

class ScienceBanner extends StatelessWidget {
  const ScienceBanner({super.key, required this.child, required this.accent});
  final Widget child;
  final Color accent;

  @override
  Widget build(BuildContext context) => Material(
        color: Color.alphaBlend(
            accent.withValues(alpha: .09), NorieColors.background),
        shape: RoundedRectangleBorder(
          side: BorderSide(
              color: MediaQuery.highContrastOf(context)
                  ? Colors.white
                  : accent.withValues(alpha: .58)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: child),
      );
}

class ScienceFrame extends StatelessWidget {
  const ScienceFrame(
      {super.key, required this.children, this.accent = NorieColors.cyan});
  final List<Widget> children;
  final Color accent;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Color.alphaBlend(
              accent.withValues(alpha: .065), NorieColors.background),
          border: Border.all(color: accent.withValues(alpha: .65)),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
                color: accent.withValues(alpha: .25),
                offset: const Offset(0, 4))
          ],
        ),
        child: Material(
            type: MaterialType.transparency,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children)),
      );
}
