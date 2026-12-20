import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../widgets/norie_fun.dart';

/// The flat, chibi 2D Norie, drawn in code.
///
/// Norie is one vector drawing whose parts (head, ears, arms, eyes, mouth)
/// are posed by numbers. Each frame is painted whole from a [Norie2DPose], so
/// nothing is cut out of a bitmap and nothing stretches. The poses for each
/// [Norie2DAction] come from [Norie2DMotion], as a pure function of time.

enum Norie2DEyes { open, happy, oops }

enum Norie2DMouth { smile, o, wobble }

/// What Norie is doing. One-shot actions play once and settle into a calm
/// version of themselves; the others loop.
enum Norie2DAction {
  idle,
  wave,
  point,
  talk,
  think,
  idea,
  cheer,
  celebrate,
  oops,
  determined,
  sleepy,
}

@immutable
class Norie2DPose {
  const Norie2DPose({
    this.dy = 0,
    this.sx = 1,
    this.sy = 1,
    this.rot = 0,
    this.head = 0,
    this.earL = -26,
    this.earR = 26,
    this.armL = 18,
    this.armR = -18,
    this.stride = 0,
    this.footLift = 0,
    this.eyes = Norie2DEyes.open,
    this.blink = 1,
    this.mouth = Norie2DMouth.smile,
    this.mouthScale = 1,
    this.sweat = 0,
    this.blush = 1,
    this.stars = 0,
    this.zzz = 0,
  });

  /// Vertical offset in model units (negative is up). The feet stand at 0.
  final double dy;
  final double sx;
  final double sy;

  /// Whole-body tilt, degrees.
  final double rot;

  /// Head tilt around the neck, degrees.
  final double head;

  /// Ear angles, degrees from upright (left negative, right positive).
  final double earL;
  final double earR;

  /// Arm angles from hanging straight down, degrees (clockwise positive).
  final double armL;
  final double armR;
  final double stride;
  final double footLift;
  final Norie2DEyes eyes;

  /// 1 is open, 0 is shut.
  final double blink;
  final Norie2DMouth mouth;
  final double mouthScale;
  final double sweat;
  final double blush;

  /// Progress of a star burst, 0 (none) to 1 (finished).
  final double stars;

  /// Sleepy "z" bubbles, 0 to 1.
  final double zzz;

  /// Blends two poses. Swaps (eyes, mouth) change at the midpoint, as a
  /// cartoon would cut them.
  static Norie2DPose lerp(Norie2DPose a, Norie2DPose b, double t) {
    double m(double x, double y) => x + (y - x) * t;
    return Norie2DPose(
      dy: m(a.dy, b.dy),
      sx: m(a.sx, b.sx),
      sy: m(a.sy, b.sy),
      rot: m(a.rot, b.rot),
      head: m(a.head, b.head),
      earL: m(a.earL, b.earL),
      earR: m(a.earR, b.earR),
      armL: m(a.armL, b.armL),
      armR: m(a.armR, b.armR),
      stride: m(a.stride, b.stride),
      footLift: m(a.footLift, b.footLift),
      eyes: t < .5 ? a.eyes : b.eyes,
      blink: m(a.blink, b.blink),
      mouth: t < .5 ? a.mouth : b.mouth,
      mouthScale: m(a.mouthScale, b.mouthScale),
      sweat: m(a.sweat, b.sweat),
      blush: m(a.blush, b.blush),
      stars: t < .5 ? a.stars : b.stars,
      zzz: m(a.zzz, b.zzz),
    );
  }
}

double _seg(double t, double a, double b) =>
    ((t - a) / (b - a)).clamp(0.0, 1.0).toDouble();
double _eio(double x) => x < .5 ? 2 * x * x : 1 - math.pow(-2 * x + 2, 2) / 2;
double _eo(double x) => 1 - (1 - x) * (1 - x);
double _eob(double x, [double s = 1.6]) {
  final c3 = s + 1;
  return 1 + c3 * math.pow(x - 1, 3) + s * math.pow(x - 1, 2);
}

double _lerp(double a, double b, double t) => a + (b - a) * t;

/// Poses for each action as a pure function of seconds since it began.
abstract final class Norie2DMotion {
  static Norie2DPose travel(double phase,
      {required double direction, required bool walking}) {
    final approach = _seg(phase, 0, .57);
    final cycle = approach * math.pi * (walking ? 2 : 4);
    final swing = math.sin(cycle);
    final weight = _seg(phase, 0, .08) * (1 - _seg(phase, .48, .61));
    final reach =
        _eio(_seg(phase, .44, .61)) * (1 - _eio(_seg(phase, .7, .98)));
    final pull = math.sin(math.pi * _seg(phase, .61, .96));
    final pump = swing * weight * (walking ? 15 : 28);
    return Norie2DPose(
      stride: direction * math.cos(cycle) * weight * (walking ? .32 : .54),
      footLift: swing * weight * (walking ? 14 : 25) + direction * pull * 30,
      dy: walking ? 0 : -14 * swing.abs() * weight,
      head: direction * (walking ? 3 : 6) * weight - 7 * reach,
      armL: 18 + 18 * weight + pump + 134 * reach,
      armR: -18 - 18 * weight + pump - 134 * reach + 34 * pull,
      earL: -26 - direction * 12 * weight + 9 * pull,
      earR: 26 - direction * 12 * weight - 9 * pull,
      mouth: reach > .5 ? Norie2DMouth.o : Norie2DMouth.smile,
    );
  }

  /// How long a one-shot action plays before settling. Loops return null.
  static double? oneShotSeconds(Norie2DAction action) => switch (action) {
        Norie2DAction.wave => 2.4,
        Norie2DAction.idea => 0.9,
        Norie2DAction.cheer => 0.8,
        Norie2DAction.celebrate => 2.4,
        Norie2DAction.oops => 2.2,
        _ => null,
      };

  static double _blink(double t, double period, double offset) {
    final local = (t + offset) % period;
    final elapsed = local - period + .21;
    return 1 - _eio(_seg(elapsed, 0, .065)) + _eo(_seg(elapsed, .085, .21));
  }

  static Norie2DPose pose(
    Norie2DAction action,
    double t, {
    bool reduceMotion = false,
  }) {
    if (reduceMotion) return _still(action);
    final bobW = 2 * math.pi * t / 1.2;
    final bob = -9 * math.sin(bobW);
    final breathe = 1 + .02 * math.sin(bobW + 1);
    final ear = 4 * math.sin(t * 2.4);
    final blinkTime = t % 7.8;
    final blink = _blink(blinkTime, blinkTime < 3 ? 3 : 7.8, 0);

    switch (action) {
      case Norie2DAction.wave:
        final up = _eob(_seg(t, .2, .6)), down = _eio(_seg(t, 1.9, 2.35));
        final raised = up * (1 - down);
        final wig = 22 *
            math.sin((t - .6) * 11) *
            _seg(t, .5, .75) *
            (1 - _seg(t, 1.7, 1.95));
        final happy = t > .42 && t < 1.84;
        final follow = math.sin((t - .71) * 11) * raised;
        return Norie2DPose(
          dy: bob - 10 * raised,
          sy: breathe,
          head: 7 * raised + wig * .07,
          earL: -26 + ear - 8 * raised + 4 * follow,
          earR: 26 - ear + 6 * raised + 2 * follow,
          blush: .68 * raised.clamp(0.0, 1.0),
          armL: _lerp(18, 152, up) - 134 * down + wig,
          armR: -18 - 6 * raised,
          eyes: happy ? Norie2DEyes.happy : Norie2DEyes.open,
          blink: happy ? 1 : blink,
          mouthScale: 1 + .3 * raised,
        );
      case Norie2DAction.point:
        final up = _eob(_seg(t, 0, .35));
        return Norie2DPose(
          dy: bob * .6,
          sy: breathe,
          head: -5 * up,
          earL: -26 + ear,
          earR: 26 - ear,
          armL: _lerp(18, 112, up) + 4 * math.sin(t * 3),
          blink: blink,
        );
      case Norie2DAction.talk:
        final phrase = t % 2.6;
        final emphasis =
            _eo(_seg(phrase, 0, .24)) * (1 - _eio(_seg(phrase, .35, .95)));
        final syllable = math.max(0.0, math.sin(phrase * 15 + emphasis)) *
            (1 - _seg(phrase, 1.8, 2.1));
        return Norie2DPose(
          sy: 1 + .009 * math.sin(t * 2),
          head: -6 * emphasis + 2 * math.sin(t * 1.8),
          earL: -26 + ear,
          earR: 26 - ear,
          armR: -18 - 48 * emphasis * _seg(phrase, .09, .34),
          blink: blink,
          mouth: syllable > .18 ? Norie2DMouth.o : Norie2DMouth.smile,
          mouthScale: .85 + .32 * syllable,
        );
      case Norie2DAction.think:
        return Norie2DPose(
          dy: bob * .5,
          sy: breathe,
          head: 9 + 2 * math.sin(t * 1.3),
          earL: -18 + ear,
          earR: 34 - ear,
          armR: -138,
          blink: _blink(t, 2.6, .8),
          mouth: Norie2DMouth.o,
          mouthScale: .8,
        );
      case Norie2DAction.idea:
        final pop = _eob(_seg(t, 0, .3), 1.8);
        return Norie2DPose(
          dy: bob - 14 * pop * (1 - _seg(t, .6, .9)),
          sy: breathe,
          earL: -26 - 10 * pop,
          earR: 26 + 10 * pop,
          armL: _lerp(18, 165, pop),
          eyes: Norie2DEyes.happy,
          mouthScale: 1.2,
        );
      case Norie2DAction.cheer:
        // A quick hop: crouch, spring, land. Fits the 0.7 s quiz reaction.
        final ant = _eio(_seg(t, 0, .12)) * (1 - _seg(t, .12, .18));
        final p = _seg(t, .15, .55);
        final h = 90 * 4 * p * (1 - p);
        final land = t > .55
            ? .12 * math.exp(-8 * (t - .55)) * math.cos(16 * (t - .55))
            : 0.0;
        final sq = .14 * ant + .8 * land;
        final raise = _eob(_seg(t, .1, .3), 1.5) * (1 - _eio(_seg(t, .51, .8)));
        return Norie2DPose(
          dy: -h,
          head: 5 * math.sin(math.pi * p) - 18 * land,
          blush: .6 * math.sin(math.pi * p),
          sx: 1 + sq * .75,
          sy: 1 - sq + (p > 0 && p < 1 ? .1 * (1 - p) : 0),
          earL: -26 - 16 * math.sin(math.pi * p),
          earR: 26 + 16 * math.sin(math.pi * p),
          armL: _lerp(18, 150, raise),
          armR: -_lerp(18, 150, raise),
          eyes: Norie2DEyes.happy,
          mouthScale: 1.35,
          stars: _seg(t, .25, .8),
        );
      case Norie2DAction.celebrate:
        final ant = _eio(_seg(t, .0, .24)) * (1 - _seg(t, .24, .32));
        final p1 = _seg(t, .27, .87), p2 = _seg(t, 1.37, 1.77);
        final air1 = p1 > 0 && p1 < 1, air2 = p2 > 0 && p2 < 1;
        final h = 180 * 4 * p1 * (1 - p1) + 64 * 4 * p2 * (1 - p2);
        double land(double t0, double a) => t > t0
            ? a * math.exp(-6 * (t - t0)) * math.cos(14 * (t - t0))
            : 0.0;
        final sq = .16 * ant + land(.87, .16) + land(1.77, .08);
        final stretch = air1 ? .12 * (1 - p1) : (air2 ? .06 * (1 - p2) : 0.0);
        final raise =
            _eob(_seg(t, .2, .44), 1.5) * (1 - _eio(_seg(t, 2.0, 2.4)));
        final pump = 10 *
            math.sin(t * 9) *
            _seg(t, .92, 1.12) *
            (1 - _seg(t, 1.92, 2.12));
        final flop = air1
            ? math.sin(math.pi * p1)
            : (air2 ? .5 * math.sin(math.pi * p2) : 0.0);
        return Norie2DPose(
          dy: -h,
          sx: 1 + sq * .75 - stretch * .5,
          sy: 1 - sq + stretch,
          head: 3 * math.sin(t * 5) * raise,
          earL: -26 - 22 * flop + 40 * land(.87, .3),
          earR: 26 + 22 * flop - 40 * land(.87, .3),
          armL: _lerp(18, 150, raise) + pump,
          armR: -_lerp(18, 150, raise) - pump,
          eyes: t > .12 && t < 2.3 ? Norie2DEyes.happy : Norie2DEyes.open,
          mouthScale: 1 + .4 * math.min(1, raise),
          stars: _seg(t, .42, 1.32),
        );
      case Norie2DAction.oops:
        final f = _eob(_seg(t, 0, .2)) * (1 - _eio(_seg(t, .9, 1.25)));
        final shake = 5 *
            math.sin((t - .05) * 18) *
            _seg(t, .05, .15) *
            (1 - _seg(t, .6, .85));
        final back =
            t > 1.0 ? math.exp(-5 * (t - 1.0)) * math.sin(12 * (t - 1.0)) : 0.0;
        final nod = 14 * math.sin(math.pi * _seg(t, 1.35, 1.7)) +
            9 * math.sin(math.pi * _seg(t, 1.7, 2.05));
        final wince = t > .03 && t < .68;
        return Norie2DPose(
          dy: 8 * f + nod,
          sx: 1 + .05 * f,
          sy: 1 - .07 * f,
          head: shake + .25 * nod,
          earL: -26 - 48 * f - 20 * back,
          earR: 26 + 48 * f + 20 * back,
          armL: _lerp(18, 136, f),
          armR: -_lerp(18, 136, f) - 2 * nod,
          eyes: wince ? Norie2DEyes.oops : Norie2DEyes.open,
          mouth: wince ? Norie2DMouth.wobble : Norie2DMouth.smile,
          mouthScale: _lerp(.75, 1, _eo(_seg(t, 1.1, 1.8))),
          sweat: _eo(_seg(t, .15, .35)) * (1 - _seg(t, .9, 1.2)),
          blush: 1 - f,
        );
      case Norie2DAction.determined:
        final pump = math.sin(t * 6);
        return Norie2DPose(
          dy: bob * .5,
          sy: breathe,
          earL: -14,
          earR: 14,
          armL: 40 + 10 * pump,
          armR: -40 - 10 * pump,
          blink: blink,
          mouthScale: .9,
        );
      case Norie2DAction.sleepy:
        final w = 2 * math.pi * t / 3.2;
        return Norie2DPose(
          dy: -4 * math.sin(w),
          sy: 1 + .03 * math.sin(w),
          head: 8 + 3 * math.sin(w),
          earL: -58,
          earR: 58,
          blink: .1,
          mouth: Norie2DMouth.o,
          mouthScale: .7 + .2 * math.sin(w),
          blush: .6,
          zzz: (t / 2.4) % 1,
        );
      case Norie2DAction.idle:
        final breath = 2 * math.pi * t / 3.6;
        return Norie2DPose(
          sy: 1 + .012 * math.sin(breath),
          head: 3 * math.sin(breath * .6),
          earL: -26 + 3 * math.sin(breath - .35),
          earR: 26 - 3 * math.sin(breath - .6),
          armR: -18 + 3 * math.sin(breath - .4),
          blink: blink,
        );
    }
  }

  /// One clear, still pose per action for reduced motion.
  static Norie2DPose _still(Norie2DAction action) => switch (action) {
        Norie2DAction.wave =>
          const Norie2DPose(armL: 150, head: 6, eyes: Norie2DEyes.happy),
        Norie2DAction.point => const Norie2DPose(armL: 112, head: -5),
        Norie2DAction.talk => const Norie2DPose(mouth: Norie2DMouth.o),
        Norie2DAction.think => const Norie2DPose(
            head: 9, armR: -138, mouth: Norie2DMouth.o, mouthScale: .8),
        Norie2DAction.idea =>
          const Norie2DPose(armL: 165, eyes: Norie2DEyes.happy),
        Norie2DAction.cheer || Norie2DAction.celebrate => const Norie2DPose(
            armL: 150, armR: -150, eyes: Norie2DEyes.happy, mouthScale: 1.3),
        Norie2DAction.oops => const Norie2DPose(
            earL: -70,
            earR: 70,
            armL: 136,
            armR: -136,
            eyes: Norie2DEyes.oops,
            mouth: Norie2DMouth.wobble,
            sweat: 1,
            blush: 0),
        Norie2DAction.determined =>
          const Norie2DPose(earL: -14, earR: 14, armL: 40, armR: -40),
        Norie2DAction.sleepy => const Norie2DPose(
            earL: -58, earR: 58, head: 8, blink: .1, mouth: Norie2DMouth.o),
        Norie2DAction.idle => const Norie2DPose(),
      };
}

/// Paints Norie. The model is about 330 units wide and 500 tall with the feet
/// at (0, 0); it is scaled to fit the canvas, feet near the bottom.
class Norie2DPainter extends CustomPainter {
  const Norie2DPainter(this.pose, {this.portrait = false});

  final Norie2DPose pose;

  /// Frames the head and ears to fill the canvas, for profile pictures.
  final bool portrait;

  static const ink = Color(0xFF10204A);
  static const white = Color(0xFFF4F8FF);
  static const shade = Color(0xFFC3D3F0);
  static const visor = Color(0xFF0A1433);
  static const cyan = Color(0xFF3FE6FF);
  static const pink = Color(0xFFFF6FB5);
  static const blue = Color(0xFF3D6BFF);

  static const double modelHeight = 560;

  @override
  void paint(Canvas canvas, Size size) {
    final p = pose;
    final scale = portrait
        ? math.min(size.width / 330, size.height / 380)
        : math.min(size.width / 360, size.height / modelHeight);
    canvas.save();
    if (portrait) {
      // Head and ears (model y -470 to -90) centered in the canvas.
      canvas.translate(size.width / 2, size.height / 2 + 262 * scale);
    } else {
      canvas.translate(size.width / 2, size.height - 24 * scale);
    }
    canvas.scale(scale);

    // Contact shadow: smaller as Norie leaves the ground.
    final lift = (-p.dy).clamp(0.0, 400.0);
    if (!portrait) {
      canvas.drawOval(
        Rect.fromCenter(
            center: const Offset(0, 4),
            width: 220 * (1 - lift / 420),
            height: 36 * (1 - lift / 420)),
        Paint()..color = const Color(0x55000000),
      );
    }

    canvas.translate(0, p.dy);
    canvas.rotate(p.rot * math.pi / 180);
    canvas.scale(p.sx, p.sy);

    // A soft glow behind the head keeps the app's neon feel.
    canvas.drawCircle(
      const Offset(0, -220),
      200,
      Paint()
        ..shader = RadialGradient(colors: [
          cyan.withValues(alpha: .22),
          cyan.withValues(alpha: 0),
        ]).createShader(
            Rect.fromCircle(center: const Offset(0, -220), radius: 200)),
    );

    _legs(canvas, p.stride);
    _body(canvas);
    canvas.save();
    canvas.translate(0, -116);
    canvas.rotate(p.head * math.pi / 180);
    _head(canvas);
    canvas.restore();
    _arm(canvas, const Offset(-50, -108), p.armL);
    _arm(canvas, const Offset(50, -108), p.armR);
    canvas.restore();

    if (portrait) return;
    if (p.stars > 0 && p.stars < 1) _stars(canvas, size, scale);
    if (p.zzz > 0) _zzz(canvas, size, scale);
  }

  void _capsule(Canvas c, Offset a, Offset b, double w) {
    c.drawLine(
        a,
        b,
        Paint()
          ..color = ink
          ..strokeWidth = w + 12
          ..strokeCap = StrokeCap.round);
    c.drawLine(
        a,
        b,
        Paint()
          ..color = white
          ..strokeWidth = w
          ..strokeCap = StrokeCap.round);
  }

  void _legs(Canvas c, double stride) {
    for (final x in const [-26.0, 26.0]) {
      final step = stride * x.sign;
      final foot = Offset(step * 28, -math.max(0.0, pose.footLift * x.sign));
      _capsule(c, Offset(x * .9, -54), Offset(x, -24) + foot, 32);
      c.save();
      c.translate(foot.dx, foot.dy);
      c.drawOval(Rect.fromCenter(center: Offset(x, -14), width: 60, height: 38),
          Paint()..color = ink);
      c.drawOval(Rect.fromCenter(center: Offset(x, -14), width: 46, height: 24),
          Paint()..color = blue);
      c.drawOval(
          Rect.fromCenter(center: Offset(x - 8, -18), width: 16, height: 8),
          Paint()..color = Colors.white.withValues(alpha: .5));
      c.restore();
    }
  }

  void _body(Canvas c) {
    final r = RRect.fromRectAndRadius(
        const Rect.fromLTWH(-52, -130, 104, 98), const Radius.circular(46));
    c.drawRRect(r.inflate(6), Paint()..color = ink);
    c.save();
    c.clipRRect(r);
    c.drawRRect(r, Paint()..color = white);
    c.drawOval(
        Rect.fromCenter(center: const Offset(34, -40), width: 128, height: 76),
        Paint()..color = shade);
    c.restore();
    final n = Path()
      ..moveTo(-20, -50)
      ..lineTo(-20, -94)
      ..lineTo(20, -60)
      ..lineTo(20, -104);
    c.drawPath(
        n,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = ink
          ..strokeWidth = 20
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round);
    c.drawPath(
        n,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 11
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF3FD8FF), Color(0xFF4D6BFF), Color(0xFFC45CFF)],
          ).createShader(const Rect.fromLTWH(-24, -108, 48, 62)));
  }

  static final Path _petal = Path()
    ..moveTo(0, 0)
    ..cubicTo(-36, -24, -62, -78, -30, -112)
    ..cubicTo(0, -140, 55, -120, 44, -74)
    ..cubicTo(34, -40, 14, -14, 0, 0)
    ..close();

  void _ear(Canvas c, Offset base, double angle, bool mirror, List<Color> g) {
    c.save();
    c.translate(base.dx, base.dy);
    c.rotate(angle * math.pi / 180);
    if (mirror) c.scale(-1, 1);
    c.drawPath(
        _petal,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: g,
          ).createShader(const Rect.fromLTWH(-64, -140, 112, 140)));
    c.drawPath(
        _petal,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = ink
          ..strokeWidth = 7
          ..strokeJoin = StrokeJoin.round);
    final shine = Path()
      ..moveTo(-14, -70)
      ..quadraticBezierTo(-12, -94, 2, -102);
    c.drawPath(
        shine,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = Colors.white.withValues(alpha: .5)
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round);
    c.restore();
  }

  void _head(Canvas c) {
    final p = pose;
    _ear(c, const Offset(-46, -186), p.earL, false,
        const [Color(0xFF2F8BFF), Color(0xFF5FF4FF)]);
    _ear(c, const Offset(46, -186), p.earR, true,
        const [Color(0xFF7B5CFF), Color(0xFFFF8AD8)]);
    final head = RRect.fromRectAndRadius(
        const Rect.fromLTWH(-124, -196, 248, 196), const Radius.circular(96));
    c.drawRRect(head.inflate(6), Paint()..color = ink);
    c.save();
    c.clipRRect(head);
    c.drawRRect(
        head,
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(-.42, -.68),
            radius: 1.16,
            colors: [Colors.white, white, Color(0xFF94B8EC)],
            stops: [0, .58, 1],
          ).createShader(head.outerRect));
    c.drawOval(
        Rect.fromCenter(center: const Offset(50, 6), width: 340, height: 124),
        Paint()..color = shade);
    c.restore();
    for (final x in const [-126.0, 126.0]) {
      c.drawCircle(Offset(x, -96), 23, Paint()..color = ink);
      c.drawCircle(Offset(x, -96), 15, Paint()..color = blue);
      c.drawCircle(Offset(x - 2, -99), 8, Paint()..color = cyan);
    }
    final glass = RRect.fromRectAndRadius(
        const Rect.fromLTWH(-98, -168, 196, 136), const Radius.circular(64));
    c.drawRRect(glass.inflate(4), Paint()..color = const Color(0xFF628AC9));
    c.drawRRect(
        glass,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF355687),
              visor,
              Color(0xFF060F27),
              Color(0xFF264976)
            ],
            stops: [0, .38, .72, 1],
          ).createShader(glass.outerRect));
    c.save();
    c.clipRRect(glass);
    c.translate(-p.head * .55, 0);
    final glint = Path()
      ..moveTo(-70, -144)
      ..quadraticBezierTo(-44, -164, -4, -162);
    c.drawPath(
        glint,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = Colors.white.withValues(alpha: .28)
          ..strokeWidth = 8
          ..strokeCap = StrokeCap.round);
    c.restore();
    if (p.blush > 0) {
      final blush = Paint()..color = pink.withValues(alpha: .45 * p.blush);
      for (final x in const [-70.0, 70.0]) {
        c.drawOval(
            Rect.fromCenter(center: Offset(x, -70), width: 30, height: 16),
            blush);
      }
    }
    _eyes(c);
    _mouth(c);
    if (p.sweat > 0) {
      c.save();
      c.translate(0, 8 * (1 - p.sweat));
      final drop = Path()
        ..moveTo(104, -186)
        ..quadraticBezierTo(120, -164, 104, -154)
        ..quadraticBezierTo(88, -164, 104, -186)
        ..close();
      c.drawPath(drop,
          Paint()..color = const Color(0xFF7FE7FF).withValues(alpha: p.sweat));
      c.drawPath(
          drop,
          Paint()
            ..style = PaintingStyle.stroke
            ..color = ink.withValues(alpha: p.sweat)
            ..strokeWidth = 5);
      c.restore();
    }
  }

  void _eyes(Canvas c) {
    final p = pose;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..color = cyan
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    switch (p.eyes) {
      case Norie2DEyes.open:
        final h = 42 * math.max(.08, p.blink).toDouble();
        for (final x in const [-44.0, 44.0]) {
          c.drawRRect(
              RRect.fromRectAndRadius(
                  Rect.fromCenter(
                      center: Offset(x, -101), width: 28, height: h),
                  const Radius.circular(14)),
              Paint()..color = cyan);
          if (p.blink > .5) {
            c.drawCircle(Offset(x + 6, -112 + (1 - p.blink) * 10), 5,
                Paint()..color = Colors.white);
          }
        }
      case Norie2DEyes.happy:
        stroke.strokeWidth = 12;
        for (final x in const [-68.0, 20.0]) {
          c.drawPath(
              Path()
                ..moveTo(x, -94)
                ..quadraticBezierTo(x + 24, -122, x + 48, -94),
              stroke);
        }
      case Norie2DEyes.oops:
        stroke.strokeWidth = 11;
        c.drawPath(
            Path()
              ..moveTo(-66, -118)
              ..relativeLineTo(30, 18)
              ..relativeLineTo(-30, 18)
              ..moveTo(66, -118)
              ..relativeLineTo(-30, 18)
              ..relativeLineTo(30, 18),
            stroke);
    }
  }

  void _mouth(Canvas c) {
    final p = pose;
    switch (p.mouth) {
      case Norie2DMouth.smile:
        c.save();
        c.translate(0, -64);
        c.scale(p.mouthScale);
        final smile = Path()
          ..moveTo(-18, -2)
          ..quadraticBezierTo(0, 18, 18, -2)
          ..close();
        c.drawPath(smile, Paint()..color = pink);
        c.drawPath(
            smile,
            Paint()
              ..style = PaintingStyle.stroke
              ..color = pink
              ..strokeWidth = 5
              ..strokeJoin = StrokeJoin.round);
        c.restore();
      case Norie2DMouth.o:
        c.drawOval(
            Rect.fromCenter(
                center: const Offset(0, -60),
                width: 20 * p.mouthScale,
                height: 24 * p.mouthScale),
            Paint()..color = pink);
      case Norie2DMouth.wobble:
        c.drawPath(
            Path()
              ..moveTo(-20, -58)
              ..quadraticBezierTo(-10, -68, 0, -58)
              ..quadraticBezierTo(10, -48, 20, -58),
            Paint()
              ..style = PaintingStyle.stroke
              ..color = pink
              ..strokeWidth = 7
              ..strokeCap = StrokeCap.round);
    }
  }

  void _arm(Canvas c, Offset shoulder, double angle) {
    c.save();
    c.translate(shoulder.dx, shoulder.dy);
    c.rotate(angle * math.pi / 180);
    _capsule(c, Offset.zero, const Offset(0, 40), 28);
    c.drawCircle(const Offset(0, 50), 24, Paint()..color = ink);
    c.drawCircle(const Offset(0, 50), 17, Paint()..color = blue);
    c.drawCircle(const Offset(-6, 43), 5,
        Paint()..color = Colors.white.withValues(alpha: .55));
    c.restore();
  }

  void _stars(Canvas c, Size size, double scale) {
    final b = pose.stars;
    final center = Offset(
        size.width / 2, size.height - 24 * scale + (pose.dy - 330) * scale);
    final star = Path()
      ..moveTo(0, -1)
      ..lineTo(.28, -.28)
      ..lineTo(1, 0)
      ..lineTo(.28, .28)
      ..lineTo(0, 1)
      ..lineTo(-.28, .28)
      ..lineTo(-1, 0)
      ..lineTo(-.28, -.28)
      ..close();
    for (var i = 0; i < 10; i++) {
      final a = i / 10 * math.pi * 2 + (i * 37 % 10) / 25;
      final d = (170 + (i * 53 % 110)) * _eo(b) * scale;
      final s = (14 + (i * 7 % 12)) *
          (b < .25 ? _eob(b / .25, 1.8) : 1 - _seg(b, .55, 1)) *
          scale;
      if (s <= 0) continue;
      c.save();
      c.translate(
          center.dx + math.cos(a) * d, center.dy + math.sin(a) * d * .8);
      c.rotate(b * math.pi / 2);
      c.scale(s);
      c.drawPath(star, Paint()..color = i.isOdd ? pink : cyan);
      c.restore();
    }
  }

  void _zzz(Canvas c, Size size, double scale) {
    final q = pose.zzz;
    final base = Offset(
        size.width / 2 + 120 * scale, size.height - 24 * scale - 400 * scale);
    for (var i = 0; i < 3; i++) {
      final k = (q + i / 3) % 1;
      final o = Offset(base.dx + 40 * k * scale, base.dy - 90 * k * scale);
      final w = (14 + 10 * k) * scale;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..color = Colors.white.withValues(alpha: (1 - k) * .8)
        ..strokeWidth = 4 * scale
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      c.drawPath(
          Path()
            ..moveTo(o.dx - w / 2, o.dy - w / 2)
            ..lineTo(o.dx + w / 2, o.dy - w / 2)
            ..lineTo(o.dx - w / 2, o.dy + w / 2)
            ..lineTo(o.dx + w / 2, o.dy + w / 2),
          paint);
    }
  }

  @override
  bool shouldRepaint(Norie2DPainter oldDelegate) =>
      oldDelegate.pose != pose || oldDelegate.portrait != portrait;
}

/// Animated Norie. Changing [action] blends from the current pose into the
/// new action over a short moment, so reactions never snap.
class Norie2D extends StatefulWidget {
  const Norie2D({
    super.key,
    this.action = Norie2DAction.idle,
    this.size = 160,
    this.settleTo = Norie2DAction.idle,
    this.reduceMotion,
    this.semanticLabel,
    this.cue,
    this.liveSeconds = 8,
  });

  final Norie2DAction action;
  final double size;

  /// How long Norie keeps moving after an action (and its one-shot) before
  /// easing into a still pose and stopping, so the app stays calm and idle
  /// animation never runs forever. A new action starts Norie again.
  final double liveSeconds;

  /// What a one-shot action settles into once it has played.
  final Norie2DAction settleTo;
  final bool? reduceMotion;
  final String? semanticLabel;
  final Object? cue;

  @override
  State<Norie2D> createState() => Norie2DState();
}

class _LiveNoriePainter extends CustomPainter {
  _LiveNoriePainter(this.frame) : super(repaint: frame);

  final ValueNotifier<Norie2DPose> frame;

  @override
  void paint(Canvas canvas, Size size) =>
      Norie2DPainter(frame.value).paint(canvas, size);

  @override
  bool shouldRepaint(_LiveNoriePainter oldDelegate) =>
      frame != oldDelegate.frame;
}

class Norie2DState extends State<Norie2D> with SingleTickerProviderStateMixin {
  static const _blend = .18;

  late final Ticker _ticker = createTicker(_tick);
  Duration _now = Duration.zero;
  Duration _actionStart = Duration.zero;
  Norie2DPose _from = const Norie2DPose();
  final _frame = ValueNotifier(const Norie2DPose());
  late final _painter = _LiveNoriePainter(_frame);

  /// Seconds since the current action began; exposed for tests.
  double get actionSeconds =>
      (_now - _actionStart).inMicroseconds / Duration.microsecondsPerSecond;
  Norie2DPose get pose => _frame.value;

  bool get _reduceMotion => widget.reduceMotion ?? NorieMotion.reduced(context);

  static const _rest = .3;

  double get _activeSeconds =>
      (Norie2DMotion.oneShotSeconds(widget.action) ?? 0) + widget.liveSeconds;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncTicker();
  }

  @override
  void didUpdateWidget(covariant Norie2D oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.action != widget.action || oldWidget.cue != widget.cue) {
      _from = pose;
      if (_ticker.isActive) {
        _actionStart = _now;
      } else {
        // A stopped ticker restarts its clock from zero.
        _now = Duration.zero;
        _actionStart = Duration.zero;
      }
      _finished = false;
    }
    _syncTicker();
  }

  void _syncTicker() {
    if (_reduceMotion) {
      if (_ticker.isActive) _ticker.stop();
      _now = _actionStart = Duration.zero;
      _frame.value = Norie2DMotion.pose(widget.action, 0, reduceMotion: true);
      _from = pose;
    } else if (!_ticker.isActive && !_finished) {
      _ticker.start();
    }
  }

  bool _finished = false;

  void _tick(Duration elapsed) {
    _now = elapsed;
    _frame.value = _computePose();
    if (actionSeconds >= _activeSeconds + _rest) {
      _ticker.stop();
      _finished = true;
    }
  }

  Norie2DPose _computePose() {
    var t = actionSeconds;
    var action = widget.action;
    final shot = Norie2DMotion.oneShotSeconds(action);
    Norie2DPose? endPose;
    if (shot != null && t > shot) {
      if (t - shot < _blend) endPose = Norie2DMotion.pose(action, shot);
      action = widget.settleTo;
      t -= shot;
    }
    var target = Norie2DMotion.pose(action, t);
    if (endPose != null) {
      target = Norie2DPose.lerp(endPose, target, _eio(_seg(t, 0, _blend)));
    }
    final blend = actionSeconds / _blend;
    if (blend < 1) {
      return Norie2DPose.lerp(_from, target, Curves.easeOut.transform(blend));
    }
    final rest = (actionSeconds - _activeSeconds) / _rest;
    if (rest > 0) {
      final still = Norie2DMotion.pose(action, 0, reduceMotion: true);
      if (rest >= 1) return still;
      return Norie2DPose.lerp(
          target, still, Curves.easeInOut.transform(rest.clamp(0.0, 1.0)));
    }
    return target;
  }

  @override
  void dispose() {
    _ticker.dispose();
    _frame.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final label = widget.semanticLabel;
    final paint = RepaintBoundary(
      child: CustomPaint(
        key: ValueKey('norie-2d-${widget.action.name}'),
        size: Size.square(widget.size),
        painter: _painter,
      ),
    );
    return label == null
        ? ExcludeSemantics(child: paint)
        : Semantics(label: label, image: true, child: paint);
  }
}

/// Still portraits of Norie for profile pictures, by picture id.
abstract final class Norie2DPortraits {
  static const ids = {'norie', 'norie-study', 'norie-cheer'};

  static Norie2DPose poseFor(String id) => switch (id) {
        'norie-study' => const Norie2DPose(
            head: 9,
            earL: -18,
            earR: 34,
            mouth: Norie2DMouth.o,
            mouthScale: .8),
        'norie-cheer' => const Norie2DPose(
            earL: -36, earR: 36, eyes: Norie2DEyes.happy, mouthScale: 1.35),
        _ => const Norie2DPose(),
      };

  static Widget picture(String id) => CustomPaint(
        key: ValueKey('norie-2d-portrait-$id'),
        painter: Norie2DPainter(poseFor(id), portrait: true),
        size: Size.infinite,
      );
}
