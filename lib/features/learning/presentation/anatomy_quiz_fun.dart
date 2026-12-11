import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/assets/norie_assets.dart';
import '../../../core/theme/norie_theme.dart';
import '../domain/anatomy_system_clues.dart';

/// Playful building blocks for the anatomy atlas quiz.
class QuizFun {
  QuizFun._();
  static const sun = Color(0xFFFFC94D);
  static const mint = Color(0xFF34D399);
  static const coral = Color(0xFFFB7185);
  static const grape = Color(0xFF8B5CF6);
  static const sky = Color(0xFF38BDF8);
  static const ink = Color(0xFF0B1630);
  static const letters = ['A', 'B', 'C', 'D', 'E', 'F'];
  static const badgeColors = [sky, grape, coral, mint, sun, Color(0xFFF97316)];

  static bool calm(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}

/// A chunky progress track with a dot per item and a running score star.
class QuizBubbleProgress extends StatelessWidget {
  const QuizBubbleProgress(
      {super.key,
      required this.index,
      required this.total,
      required this.score});

  final int index;
  final int total;
  final int score;

  @override
  Widget build(BuildContext context) => Row(children: [
        Expanded(
          child: Container(
            height: 16,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .07),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: Colors.white.withValues(alpha: .12)),
            ),
            child: LayoutBuilder(builder: (context, c) {
              final fraction = total == 0 ? 0.0 : (index + 1) / total;
              return Align(
                alignment: Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: QuizFun.calm(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 450),
                  curve: Curves.easeOutBack,
                  width: math.max(10, c.maxWidth * fraction),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    gradient: const LinearGradient(
                        colors: [QuizFun.sky, QuizFun.grape, QuizFun.coral]),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: QuizFun.sun.withValues(alpha: .16),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: QuizFun.sun.withValues(alpha: .5)),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.star_rounded, color: QuizFun.sun, size: 18),
            const SizedBox(width: 4),
            Text('$score',
                style: const TextStyle(
                    fontWeight: FontWeight.w900, color: QuizFun.sun)),
          ]),
        ),
      ]);
}

/// Norie's speech bubble with the item's clue: a definition and a fun fact.
class QuizClueBubble extends StatelessWidget {
  const QuizClueBubble({super.key, required this.clue, required this.prompt});

  final AnatomySystemClue? clue;
  final String prompt;

  @override
  Widget build(BuildContext context) {
    final bubble = Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
          bottomLeft: Radius.circular(6),
        ),
        boxShadow: [
          BoxShadow(
              color: QuizFun.grape.withValues(alpha: .35),
              blurRadius: 0,
              offset: const Offset(0, 4)),
        ],
      ),
      child: DefaultTextStyle(
        style: const TextStyle(color: QuizFun.ink, fontSize: 13, height: 1.35),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(prompt,
              style:
                  const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
          if (clue != null) ...[
            const SizedBox(height: 8),
            _ClueLine(
                icon: Icons.menu_book_rounded,
                color: QuizFun.sky,
                label: 'What it is',
                text: clue!.definition),
            const SizedBox(height: 6),
            _ClueLine(
                icon: Icons.auto_awesome_rounded,
                color: QuizFun.coral,
                label: 'Fun fact',
                text: clue!.funFact),
          ],
        ]),
      ),
    );
    return KeyedSubtree(
      key: const ValueKey('atlas-quiz-clue'),
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        _Bobbing(
          child: Image.asset(NorieAssets.mascotStudying,
              width: 58, height: 70, fit: BoxFit.contain),
        ),
        const SizedBox(width: 6),
        Expanded(child: bubble),
      ]),
    );
  }
}

class _ClueLine extends StatelessWidget {
  const _ClueLine(
      {required this.icon,
      required this.color,
      required this.label,
      required this.text});

  final IconData icon;
  final Color color;
  final String label;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
                color: color.withValues(alpha: .18), shape: BoxShape.circle),
            child: Icon(icon, size: 13, color: color),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(TextSpan(children: [
              TextSpan(
                  text: '$label: ',
                  style: TextStyle(fontWeight: FontWeight.w800, color: color)),
              TextSpan(text: text),
            ])),
          ),
        ],
      );
}

/// A gentle one-shot bounce when a new item appears.
class _Bobbing extends StatelessWidget {
  const _Bobbing({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    if (QuizFun.calm(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.elasticOut,
      builder: (context, t, child) =>
          Transform.translate(offset: Offset(0, 14 * (1 - t)), child: child),
      child: child,
    );
  }
}

enum QuizOptionState { idle, chosen, correct, wrong, revealed }

/// A chunky answer button with a coloured letter badge.
class QuizOptionButton extends StatelessWidget {
  const QuizOptionButton({
    super.key,
    required this.index,
    required this.label,
    required this.state,
    required this.onPressed,
  });

  final int index;
  final String label;
  final QuizOptionState state;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final badge = QuizFun.badgeColors[index % QuizFun.badgeColors.length];
    final (Color fill, Color edge, IconData? trailing) = switch (state) {
      QuizOptionState.idle => (
          NorieColors.surface,
          Colors.white.withValues(alpha: .14),
          null
        ),
      QuizOptionState.chosen => (
          QuizFun.grape.withValues(alpha: .28),
          QuizFun.grape,
          Icons.radio_button_checked_rounded
        ),
      QuizOptionState.correct => (
          QuizFun.mint.withValues(alpha: .25),
          QuizFun.mint,
          Icons.check_circle_rounded
        ),
      QuizOptionState.wrong => (
          QuizFun.coral.withValues(alpha: .22),
          QuizFun.coral,
          Icons.cancel_rounded
        ),
      QuizOptionState.revealed => (
          QuizFun.sun.withValues(alpha: .22),
          QuizFun.sun,
          Icons.lightbulb_rounded
        ),
    };
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      enabled: onPressed != null,
      onTap: onPressed,
      selected: state == QuizOptionState.chosen,
      child: AnimatedScale(
        scale: state == QuizOptionState.chosen ? 1.02 : 1,
        duration: QuizFun.calm(context)
            ? Duration.zero
            : const Duration(milliseconds: 160),
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: fill,
            disabledBackgroundColor: fill,
            foregroundColor: NorieColors.textPrimary,
            disabledForegroundColor: NorieColors.textPrimary,
            side: BorderSide(color: edge, width: 2),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            padding: const EdgeInsets.fromLTRB(8, 10, 12, 10),
            minimumSize: const Size.fromHeight(52),
          ),
          child: Row(children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: badge,
                borderRadius: BorderRadius.circular(11),
                boxShadow: [
                  BoxShadow(
                      color: badge.withValues(alpha: .55),
                      offset: const Offset(0, 3))
                ],
              ),
              child: Text(QuizFun.letters[index % QuizFun.letters.length],
                  style: const TextStyle(
                      color: QuizFun.ink, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 14, height: 1.25)),
            ),
            if (trailing != null) Icon(trailing, color: edge, size: 22),
          ]),
        ),
      ),
    );
  }
}

/// The Hint pill: free for guests, 5 credits when signed in.
class QuizHintPill extends StatelessWidget {
  const QuizHintPill(
      {super.key,
      required this.signedIn,
      required this.cost,
      required this.onPressed});

  final bool signedIn;
  final int cost;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final label = signedIn ? 'Hint · $cost credits' : 'Hint · Free';
    return Semantics(
      button: true,
      enabled: onPressed != null,
      onTap: onPressed,
      label: signedIn
          ? 'Hint: reveal the answer for $cost Norie Credits'
          : 'Hint: reveal the answer, free in guest mode',
      excludeSemantics: true,
      child: Opacity(
        opacity: onPressed == null ? .45 : 1,
        child: Material(
          color: QuizFun.sun,
          borderRadius: BorderRadius.circular(99),
          child: InkWell(
            key: const ValueKey('atlas-quiz-hint-button'),
            borderRadius: BorderRadius.circular(99),
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.lightbulb_rounded,
                    color: QuizFun.ink, size: 18),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: QuizFun.ink, fontWeight: FontWeight.w900)),
                ),
                if (signedIn) ...[
                  const SizedBox(width: 6),
                  const SizedBox(
                      width: 16,
                      height: 16,
                      child: CustomPaint(painter: _Coin())),
                ],
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class _Coin extends CustomPainter {
  const _Coin();
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    canvas.drawCircle(c, r, Paint()..color = const Color(0xFFB7791F));
    canvas.drawCircle(c.translate(0, -r * .08), r * .86,
        Paint()..color = const Color(0xFFFFD166));
    canvas.drawCircle(
        c.translate(0, -r * .08),
        r * .55,
        Paint()
          ..color = const Color(0xFFB7791F)
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * .14);
    canvas.drawCircle(c.translate(-r * .35, -r * .45), r * .14,
        Paint()..color = Colors.white.withValues(alpha: .8));
  }

  @override
  bool shouldRepaint(covariant _Coin old) => false;
}

/// An empty coin purse with a few tumbling coins.
class _EmptyPurse extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final purse = RRect.fromRectAndRadius(
        Rect.fromLTWH(w * .18, h * .42, w * .64, h * .5),
        Radius.circular(w * .16));
    canvas.drawRRect(purse, Paint()..color = QuizFun.grape);
    canvas.drawRRect(
        purse.deflate(w * .04), Paint()..color = const Color(0xFF7C3AED));
    canvas.drawArc(
        Rect.fromCenter(
            center: Offset(w * .5, h * .44), width: w * .4, height: h * .3),
        math.pi,
        math.pi,
        false,
        Paint()
          ..color = QuizFun.grape
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .05
          ..strokeCap = StrokeCap.round);
    // Sad little face on the purse.
    final eye = Paint()..color = QuizFun.ink;
    canvas.drawCircle(Offset(w * .4, h * .62), w * .028, eye);
    canvas.drawCircle(Offset(w * .6, h * .62), w * .028, eye);
    canvas.drawArc(
        Rect.fromCenter(
            center: Offset(w * .5, h * .78), width: w * .16, height: h * .1),
        math.pi * 1.1,
        math.pi * .8,
        false,
        Paint()
          ..color = QuizFun.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .02
          ..strokeCap = StrokeCap.round);
    for (final (dx, dy, r) in [
      (.14, .2, .07),
      (.82, .14, .06),
      (.7, .32, .045)
    ]) {
      final size = w * r * 2;
      canvas.save();
      canvas.translate(w * dx - size / 2, h * dy - size / 2);
      const _Coin().paint(canvas, Size(size, size));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// A golden ticket for Norie Pass.
class _Ticket extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    canvas.save();
    canvas.translate(w / 2, h / 2);
    canvas.rotate(-.12);
    canvas.translate(-w / 2, -h / 2);
    final body = Path()
      ..addRRect(RRect.fromRectAndRadius(
          Rect.fromLTWH(w * .06, h * .22, w * .88, h * .56),
          Radius.circular(w * .06)));
    final bite = Path()
      ..addOval(
          Rect.fromCircle(center: Offset(w * .06, h * .5), radius: h * .1))
      ..addOval(
          Rect.fromCircle(center: Offset(w * .94, h * .5), radius: h * .1));
    final ticket = Path.combine(PathOperation.difference, body, bite);
    canvas.drawPath(ticket.shift(const Offset(0, 4)),
        Paint()..color = const Color(0xFFB7791F));
    canvas.drawPath(
        ticket,
        Paint()
          ..shader = const LinearGradient(
                  colors: [Color(0xFFFFE08A), QuizFun.sun, Color(0xFFF59E0B)])
              .createShader(Offset.zero & s));
    final dash = Paint()
      ..color = const Color(0xFFB7791F)
      ..strokeWidth = w * .012;
    for (var y = h * .27; y < h * .74; y += h * .07) {
      canvas.drawLine(Offset(w * .3, y), Offset(w * .3, y + h * .035), dash);
    }
    final star = Path();
    final c = Offset(w * .62, h * .5);
    for (var i = 0; i < 10; i++) {
      final a = i * math.pi / 5 - math.pi / 2;
      final r = i.isEven ? h * .17 : h * .075;
      final p = c + Offset(math.cos(a) * r, math.sin(a) * r);
      i == 0 ? star.moveTo(p.dx, p.dy) : star.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(star..close(), Paint()..color = Colors.white);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

Future<void> _funDialog(
  BuildContext context, {
  required Key key,
  required CustomPainter art,
  required String title,
  required String body,
  required String action,
  Color accent = QuizFun.grape,
}) =>
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        key: key,
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Container(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
            decoration: BoxDecoration(
              color: NorieColors.surfaceElevated,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: accent.withValues(alpha: .6), width: 2),
              boxShadow: [
                BoxShadow(
                    color: accent.withValues(alpha: .45),
                    offset: const Offset(0, 6)),
              ],
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              SizedBox(
                  height: 120,
                  child: Stack(alignment: Alignment.center, children: [
                    SizedBox(
                        width: 170,
                        height: 120,
                        child: CustomPaint(painter: art)),
                    Positioned(
                        right: 0,
                        bottom: 0,
                        child: Image.asset(NorieAssets.mascotBase,
                            width: 52, height: 64, fit: BoxFit.contain)),
                  ])),
              const SizedBox(height: 10),
              Text(title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w900)),
              const SizedBox(height: 6),
              Text(body,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: NorieColors.textSecondary, height: 1.4)),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: FilledButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text(action,
                      style: const TextStyle(fontWeight: FontWeight.w900)),
                ),
              ),
            ]),
          ),
        ),
      ),
    );

Future<void> showNotEnoughCredits(BuildContext context,
        {required int balance, required int cost, required bool syncIssue}) =>
    _funDialog(
      context,
      key: const ValueKey('atlas-quiz-no-credits'),
      art: _EmptyPurse(),
      title: syncIssue ? 'Credits need a quick sync' : 'Out of Norie Credits!',
      body: syncIssue
          ? 'Connect to the internet so Norie can confirm your credits, then try the hint again.'
          : 'A hint costs $cost credits and you have $balance. Finish quizzes and lessons to earn more. You can still guess!',
      action: 'Keep guessing',
    );

Future<void> showPassLocked(BuildContext context, {required int count}) =>
    _funDialog(
      context,
      key: const ValueKey('atlas-quiz-pass-locked'),
      art: _Ticket(),
      title: 'Norie Pass',
      body:
          '$count-item quizzes are part of Norie Pass. It isn’t available yet, so stay tuned. 20-item quizzes are always free.',
      action: 'Got it',
      accent: const Color(0xFFD97706),
    );

/// A big round count bubble for the setup screen.
class QuizCountBubble extends StatelessWidget {
  const QuizCountBubble({
    super.key,
    required this.count,
    required this.selected,
    required this.locked,
    required this.onTap,
  });

  final int count;
  final bool selected;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = switch (count) {
      20 => QuizFun.sky,
      30 => QuizFun.grape,
      _ => QuizFun.coral,
    };
    final ink = selected ? QuizFun.ink : Colors.white;
    return Semantics(
      button: true,
      selected: selected,
      label: locked ? '$count items, Norie Pass' : '$count items',
      excludeSemantics: true,
      enabled: true,
      onTap: onTap,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: AnimatedContainer(
            duration: QuizFun.calm(context)
                ? Duration.zero
                : const Duration(milliseconds: 200),
            constraints: const BoxConstraints(minHeight: 96),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
            decoration: BoxDecoration(
              color: selected ? color : color.withValues(alpha: .14),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: color, width: 2),
              boxShadow: [
                BoxShadow(
                    color: color.withValues(alpha: selected ? .6 : .25),
                    offset: const Offset(0, 5)),
              ],
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text('$count',
                      style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          height: 1,
                          color: ink)),
                  Text('items',
                      style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: ink.withValues(alpha: .85))),
                  if (locked) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                          color: QuizFun.sun,
                          borderRadius: BorderRadius.circular(99)),
                      child:
                          const Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.lock_rounded, size: 11, color: QuizFun.ink),
                        SizedBox(width: 3),
                        Text('Pass',
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                color: QuizFun.ink)),
                      ]),
                    ),
                  ],
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
