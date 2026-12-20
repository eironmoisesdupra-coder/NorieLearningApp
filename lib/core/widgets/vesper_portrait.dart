part of 'weekly_dungeon.dart';

double _beat(double phase, double start, double end) => Curves.easeInOut
    .transform(((phase - start) / (end - start)).clamp(0.0, 1.0));

class _VesperPortrait extends CustomPainter {
  const _VesperPortrait(this.phase, {this.jaw = 0});
  final double jaw;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final awake = _beat(phase, .375, .46);
    if (awake == 0) return;
    final light = _beat(phase, .5, .61);
    final spread = _beat(phase, .53, .69);
    final breath = math.sin((phase - 1) * math.pi * 8);
    final ink = Paint()..isAntiAlias = true;
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(size.height / 100 * (.72 + .28 * _beat(phase, .48, .7)));
    void fill(Path path, int color) {
      ink.color = Color.lerp(const Color(0xff100b20), Color(color), light)!;
      canvas.drawPath(path, ink);
    }

    void facet(int color, List<double> points) {
      final path = Path()..moveTo(points.first, points[1]);
      for (var index = 2; index < points.length; index += 2) {
        path.lineTo(points[index], points[index + 1]);
      }
      fill(path..close(), color);
    }

    for (final side in [-1.0, 1.0]) {
      canvas.save();
      canvas.scale(side, 1);
      canvas.save();
      canvas.scale(.48 + .52 * spread, .84 + .16 * spread);
      canvas.translate(0, (1 - spread) * 13 - breath * 1.4);
      fill(
          Path()
            ..moveTo(4, 28)
            ..cubicTo(35, 17, 31, -33, 84, -39)
            ..quadraticBezierTo(72, -13, 89, 24)
            ..quadraticBezierTo(65, 9, 58, 36)
            ..quadraticBezierTo(40, 23, 27, 46)
            ..close(),
          0xff271442);
      fill(
          Path()
            ..moveTo(23, 24)
            ..quadraticBezierTo(44, -26, 79, -34)
            ..quadraticBezierTo(69, -18, 84, 18)
            ..quadraticBezierTo(65, 6, 57, 30)
            ..quadraticBezierTo(43, 20, 26, 38),
          0xff793288);
      facet(0xffbc548f, [52, -17, 76, -31, 71, -6, 69, 9]);
      facet(0xff4e236e, [51, -15, 68, 10, 58, 28]);
      facet(0xff39195b, [21, 27, 51, -19, 57, 31, 48, -7, 39, 25, 28, 39]);
      fill(
          Path()
            ..moveTo(23, 13)
            ..quadraticBezierTo(42, -34, 85, -40)
            ..lineTo(76, -32)
            ..quadraticBezierTo(45, -22, 23, 13),
          0xffbd87ff);
      facet(0xffffb96a, [70, -36, 86, -42, 78, -30, 79, -36]);
      canvas.restore();
      facet(0xff261741, [-.1, 0, 23, 8, 32, 36, 0, 49]);
      for (var row = 0; row < 3; row++) {
        final top = 31.0 + row * 5;
        facet(0xff9963cc, [-.1, top, 23, top - 6, 0, top + 6]);
        facet(0xff613e99, [-.1, top + 2, 18, top - 3, 0, top + 5]);
      }
      canvas.restore();
    }
    canvas.translate(0, 5 * (1 - light) + breath * 1.3);
    for (final side in [-1.0, 1.0]) {
      canvas.save();
      canvas.scale(side, 1);
      fill(
          Path()
            ..moveTo(9, -19)
            ..quadraticBezierTo(31, -28, 34, -48)
            ..cubicTo(39, -32, 34, -14, 21, -8)
            ..close(),
          0xffbc5625);
      fill(
          Path()
            ..moveTo(10, -19)
            ..quadraticBezierTo(31, -28, 34, -48)
            ..quadraticBezierTo(35, -24, 19, -12),
          0xffffbd47);
      facet(0xfffff2b0, [12, -19, 28, -32, 34, -48, 31, -31, 20, -18]);
      facet(0xff933e34, [22, -24, 33, -20, 26, -21]);
      facet(0xff933e34, [28, -30, 35, -27, 30, -28]);
      facet(0xff341951, [
        -.1,
        -33,
        16,
        -22,
        27,
        -11,
        43,
        -17,
        33,
        2,
        42,
        5,
        25,
        21,
        28,
        27,
        10,
        34,
        0,
        39
      ]);
      facet(0xff7942ba,
          [-.1, -30, 23, -10, 40, -14, 29, 4, 38, 6, 17, 20, 7, 33, 0, 34]);
      facet(0xffbb84ff, [0, -34, 20, -17, 12, -11, 0, 4]);
      facet(0xff562798, [0, -34, 7, -16, 0, 10]);
      for (var row = 0; row < 3; row++) {
        final top = 7.0 + row * 6;
        final edge = 36.0 - row * 5;
        facet(0xff492376,
            [12, top + 6, edge, top - 4, edge - 9, top + 7, 12, top + 9]);
        facet(0xffa263e4, [17, top + 5, edge, top - 5, edge - 6, top + 1]);
        facet(
            0xffffa06b, [edge - 7, top - 2, edge, top - 5, edge - 4, top - 1]);
      }
      fill(
          Path()
            ..moveTo(3, 1)
            ..lineTo(30, -7)
            ..quadraticBezierTo(22, 16, 7, 9)
            ..close(),
          0xff180c32);
      facet(0xffedbcff, [3, 1, 19, -10, 38, -13, 24, -8, 8, 1]);
      canvas.save();
      canvas.translate(15, 3);
      canvas.scale(
          1, awake * (1 - .96 * math.max(0, 1 - (phase - .734).abs() * 70)));
      canvas.drawCircle(
          Offset.zero,
          15,
          Paint()
            ..shader = const RadialGradient(
                    colors: [Color(0x99ff9313), Color(0x00ff9313)])
                .createShader(const Rect.fromLTRB(-15, -15, 15, 15)));
      canvas.drawPath(
          Path()
            ..moveTo(-8, 0)
            ..lineTo(10, -6)
            ..quadraticBezierTo(2, 10, -7, 4)
            ..close(),
          ink..color = dungeonGold);
      canvas.translate(-2 * (1 - _beat(phase, .45, .52)), 0);
      canvas.drawOval(const Rect.fromLTRB(-1.6, -3, 1.6, 5),
          ink..color = const Color(0xff210f30));
      canvas.drawCircle(const Offset(2, -1), 1.35, ink..color = Colors.white);
      canvas.restore();
      facet(0xff200f39, [-.1, 17, 20, 19, 13, 31 + 5 * jaw, 0, 36 + 7 * jaw]);
      if (jaw > 0) {
        facet(0xffcb4236,
            [-.1, 24, 13 * jaw, 24, 8 * jaw, 29 + 5 * jaw, 0, 31 + 7 * jaw]);
        facet(0xffffbf46, [0, 27, 7 * jaw, 31, 0, 30 + 6 * jaw]);
      }
      facet(0xffffebd5, [10, 24, 16, 22, 12, 31]);
      fill(
          Path()
            ..moveTo(-.1, 4)
            ..quadraticBezierTo(8, 6, 11, 12)
            ..cubicTo(24, 12, 21, 26, -.1, 26)
            ..close(),
          0xff9151cc);
      facet(0xffcc93fa, [0, 5, 9, 13, 17, 15, 0, 16]);
      facet(0xff35174d, [5, 18, 13, 16, 10, 21, 7, 21]);
      canvas.restore();
    }
    facet(0xff401c61, [0, -31, 9, -17, 0, -5, -9, -17]);
    facet(0xffffdc72, [0, -29, 7, -17, 0, -8, -7, -17]);
    facet(0xffff922f, [0, -8, 7, -17, 0, -18]);
    facet(0xfffffbd2, [0, -29, 0, -18, -7, -17]);
  }

  @override
  bool shouldRepaint(_VesperPortrait oldDelegate) =>
      phase != oldDelegate.phase || jaw != oldDelegate.jaw;
}
