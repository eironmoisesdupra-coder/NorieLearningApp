import 'package:flutter/material.dart';

import '../theme/norie_theme.dart';
import 'norie_fun.dart';
import '../../features/accessibility/presentation/norie_accessibility_scope.dart';

class NorieAmbientBackdrop extends StatelessWidget {
  const NorieAmbientBackdrop({
    super.key,
    this.primary = NorieColors.primary,
    this.secondary = NorieColors.violet,
  });

  final Color primary;
  final Color secondary;

  @override
  Widget build(BuildContext context) {
    if (NorieAccessibilityScope.readingFocusOf(context) ||
        MediaQuery.highContrastOf(context)) {
      return const IgnorePointer(
          child: ColoredBox(color: NorieColors.background));
    }
    Widget trails(double progress) =>
        CustomPaint(painter: _StarTrail(primary, secondary, progress));
    return IgnorePointer(
        child: RepaintBoundary(
            child: Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
            decoration: BoxDecoration(
                gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color.alphaBlend(
                primary.withValues(alpha: .14), NorieColors.background),
            NorieColors.background,
            Color.alphaBlend(
                secondary.withValues(alpha: .12), NorieColors.background)
          ],
        ))),
        if (NorieMotion.reduced(context))
          trails(1)
        else
          TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 1600),
              curve: Curves.easeOutCubic,
              builder: (context, progress, child) => trails(progress)),
      ],
    )));
  }
}

class _StarTrail extends CustomPainter {
  const _StarTrail(this.primary, this.secondary, this.progress);
  final Color primary, secondary;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const route = [
      Offset(0, 0),
      Offset(54, 32),
      Offset(88, 14),
      Offset(112, 69),
      Offset(166, 88),
      Offset(190, 150)
    ];
    for (final reverse in [false, true]) {
      canvas.save();
      canvas.translate(
          reverse ? 0 : size.width, reverse ? size.height * .76 : 76);
      if (!reverse) canvas.scale(-1, 1);
      final color = reverse ? secondary : primary;
      final line = Paint()..color = color.withValues(alpha: .21);
      final star = Paint()..color = Colors.white.withValues(alpha: .44);
      for (var index = 1; index < route.length; index++) {
        final fraction =
            (progress * (route.length - 1) - index + 1).clamp(0.0, 1.0);
        if (fraction == 0) break;
        final point = Offset.lerp(route[index - 1], route[index], fraction)!;
        canvas.drawLine(route[index - 1], point, line);
        canvas.drawCircle(point, index.isEven ? 2.2 : 1.4, star);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_StarTrail oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.primary != primary ||
      oldDelegate.secondary != secondary;
}
