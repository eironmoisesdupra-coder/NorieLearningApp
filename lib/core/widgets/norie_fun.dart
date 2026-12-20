import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/norie_theme.dart';

/// Playful building blocks for Norie's cartoon look: chunky "toy" cards with
/// a solid ledge, springy presses, pop-in entrances and wiggling stickers.
///
/// Every animation is short and finite (nothing loops forever), so screens
/// stay calm, save battery, and settle in widget tests. All motion turns off
/// when the learner (or the OS) asks for reduced motion.
abstract final class NorieMotion {
  static bool reduced(BuildContext context) {
    final media = MediaQuery.maybeOf(context);
    return (media?.disableAnimations ?? false) ||
        (media?.accessibleNavigation ?? false);
  }

  /// A darker shade of [color] for ledges and outlines.
  static Color shade(Color color, [double amount = .5]) =>
      Color.lerp(color, Colors.black, amount)!;
}

/// Fades and pops a child in from slightly smaller, staggered by [index].
class NoriePopIn extends StatefulWidget {
  const NoriePopIn({super.key, required this.child, this.index = 0});

  final Widget child;

  /// Position in a list; each step delays the entrance a little.
  final int index;

  @override
  State<NoriePopIn> createState() => _NoriePopInState();
}

class _NoriePopInState extends State<NoriePopIn>
    with SingleTickerProviderStateMixin {
  static const _step = 70;
  static const _run = 460;
  late final int _delay = math.min(widget.index, 8) * _step;
  late final AnimationController _c = AnimationController(
      vsync: this, duration: Duration(milliseconds: _delay + _run));
  late final Animation<double> _t = CurvedAnimation(
      parent: _c,
      curve: Interval(_delay / (_delay + _run), 1, curve: Curves.easeOutBack));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (NorieMotion.reduced(context)) {
      _c.value = 1;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _t,
        child: widget.child,
        builder: (context, child) {
          final t = _t.value;
          // Scale about the centre (no sliding), so a tap aimed at the
          // middle of a card lands on it even mid-entrance.
          return Opacity(
            opacity: t.clamp(0.0, 1.0),
            child: Transform.scale(scale: .94 + .06 * t, child: child),
          );
        },
      );
}

/// Squishes its child while a finger is down and springs back on release.
/// It does not handle taps: put the tap target inside.
class NoriePressable extends StatefulWidget {
  const NoriePressable({super.key, required this.child, this.scale = .96});

  final Widget child;
  final double scale;

  @override
  State<NoriePressable> createState() => _NoriePressableState();
}

class _NoriePressableState extends State<NoriePressable> {
  bool _down = false;

  void _set(bool down) {
    if (_down != down && mounted) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) {
    if (NorieMotion.reduced(context)) return widget.child;
    return Listener(
      onPointerDown: (_) => _set(true),
      onPointerUp: (_) => _set(false),
      onPointerCancel: (_) => _set(false),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _down ? 1 : 0),
        duration: Duration(milliseconds: _down ? 85 : 280),
        curve: _down ? Curves.easeOut : Curves.easeOutBack,
        builder: (context, pressure, child) => Transform.translate(
          offset: Offset(0, 2 * pressure),
          child: Transform.scale(
            scale: 1 - (1 - widget.scale) * pressure,
            child: child,
          ),
        ),
        child: widget.child,
      ),
    );
  }
}

/// A cartoon "toy block" card: bright fill, thick outline and a solid ledge
/// underneath that the card sinks into when pressed.
class NorieChunkyCard extends StatefulWidget {
  const NorieChunkyCard({
    super.key,
    required this.accent,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.radius = 24,
    this.colors,
    this.ledge = 6,
    this.semanticLabel,
    this.emphasis = false,
  });

  final Color accent;

  /// The one card a screen wants the eye on: full neon border and a stronger
  /// tint. Every other card stays calm, so the main action stands out.
  final bool emphasis;
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double radius;

  /// Gradient fill; defaults to a tint of [accent] over the surface colour.
  final List<Color>? colors;
  final double ledge;
  final String? semanticLabel;

  @override
  State<NorieChunkyCard> createState() => _NorieChunkyCardState();
}

class _NorieChunkyCardState extends State<NorieChunkyCard> {
  bool _down = false;

  void _set(bool down) {
    if (_down != down && mounted) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.accent;
    final r = BorderRadius.circular(widget.radius);
    final reduced = NorieMotion.reduced(context);
    final pressed = _down && widget.onTap != null && !reduced;
    final sink = pressed ? widget.ledge * .65 : 0.0;
    final strong = widget.emphasis;
    final fill = widget.colors ??
        [
          Color.alphaBlend(
              a.withValues(alpha: strong ? .24 : .12), NorieColors.surface),
          Color.alphaBlend(
              a.withValues(alpha: strong ? .08 : .04), NorieColors.surface),
        ];
    final card = AnimatedContainer(
      duration:
          reduced ? Duration.zero : Duration(milliseconds: pressed ? 80 : 180),
      curve: Curves.easeOutCubic,
      transformAlignment: Alignment.center,
      transform: Matrix4.translationValues(0, sink, 0)
        ..multiply(
            Matrix4.diagonal3Values(pressed ? .985 : 1, pressed ? .985 : 1, 1)),
      decoration: BoxDecoration(
        borderRadius: r,
        boxShadow: [
          BoxShadow(
            color:
                NorieMotion.shade(a, .55).withValues(alpha: strong ? 1 : .55),
            offset: Offset(0, widget.ledge - sink),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: r,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: fill,
            ),
            border: Border.all(
                color: a.withValues(alpha: strong ? .75 : .32),
                width: strong ? 2 : 1.5),
          ),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: r,
            splashColor: a.withValues(alpha: .18),
            highlightColor: a.withValues(alpha: .06),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: widget.onTap == null ? 0 : kMinInteractiveDimension,
              ),
              child: Padding(padding: widget.padding, child: widget.child),
            ),
          ),
        ),
      ),
    );
    final body = Padding(
      padding: EdgeInsets.only(bottom: widget.ledge),
      child: widget.onTap == null || NorieMotion.reduced(context)
          ? card
          : Listener(
              onPointerDown: (_) => _set(true),
              onPointerUp: (_) => _set(false),
              onPointerCancel: (_) => _set(false),
              child: card,
            ),
    );
    if (widget.semanticLabel == null) return body;
    return Semantics(
        button: widget.onTap != null, label: widget.semanticLabel, child: body);
  }
}

/// A round "sticker" icon with a light rim and a solid drop, which wiggles a
/// few times when it appears and again when tapped.
class NorieSticker extends StatefulWidget {
  const NorieSticker({
    super.key,
    required this.icon,
    required this.color,
    this.size = 56,
    this.wiggles = 3,
  });

  final IconData icon;
  final Color color;
  final double size;

  /// How many wiggle cycles to play on first appearance.
  final int wiggles;

  @override
  State<NorieSticker> createState() => _NorieStickerState();
}

class _NorieStickerState extends State<NorieSticker>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1100));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _play(widget.wiggles);
  }

  Future<void> _play(int times) async {
    if (!mounted || NorieMotion.reduced(context)) return;
    for (var i = 0; i < times && mounted; i++) {
      try {
        await _c.forward(from: 0).orCancel;
      } on TickerCanceled {
        return;
      }
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final c = widget.color;
    final face = Container(
      width: s,
      height: s,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-.35, -.4),
          colors: [Color.lerp(c, Colors.white, .35)!, c],
        ),
        border: Border.all(
            color: Colors.white.withValues(alpha: .85), width: s * .06),
        boxShadow: [
          BoxShadow(
              color: NorieMotion.shade(c, .6), offset: Offset(0, s * .08)),
        ],
      ),
      child: Icon(widget.icon, color: Colors.white, size: s * .52),
    );
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => _play(1),
      child: AnimatedBuilder(
        animation: _c,
        child: face,
        builder: (context, child) {
          final t = _c.value * math.pi * 2;
          return Transform.translate(
            offset: Offset(0, -math.sin(t).abs() * s * .1),
            child: Transform.rotate(angle: math.sin(t * 2) * .12, child: child),
          );
        },
      ),
    );
  }
}

/// Twinkly star decorations scattered over a hero card. Purely decorative.
class NorieSparkleField extends StatelessWidget {
  const NorieSparkleField(
      {super.key, this.color = Colors.white, this.seed = 7});

  final Color color;
  final int seed;

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: ExcludeSemantics(
          child: LayoutBuilder(builder: (context, c) {
            final rnd = math.Random(seed);
            return Stack(children: [
              for (var i = 0; i < 7; i++)
                Positioned(
                  left: rnd.nextDouble() * (c.maxWidth - 16),
                  top: rnd.nextDouble() * (c.maxHeight - 16),
                  child: NoriePopIn(
                    index: i + 2,
                    child: Icon(
                      i.isEven ? Icons.auto_awesome : Icons.star_rounded,
                      size: 8 + rnd.nextDouble() * 10,
                      color:
                          color.withValues(alpha: .25 + rnd.nextDouble() * .4),
                    ),
                  ),
                ),
            ]);
          }),
        ),
      );
}

/// A small, bold, rounded label like "+100 XP" or "SOON".
class NorieBadge extends StatelessWidget {
  const NorieBadge(this.text,
      {super.key, required this.color, this.icon, this.wrap = false});

  final String text;
  final Color color;
  final IconData? icon;
  final bool wrap;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .18),
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: color.withValues(alpha: .7), width: 1.5),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(text,
                overflow: wrap ? TextOverflow.clip : TextOverflow.ellipsis,
                softWrap: wrap,
                style: TextStyle(
                    color: color,
                    fontSize: 11,
                    letterSpacing: .4,
                    fontWeight: FontWeight.w900)),
          ),
        ]),
      );
}

/// Gives any button a solid cartoon ledge underneath and a springy press.
class NorieLedge extends StatelessWidget {
  const NorieLedge({
    super.key,
    required this.color,
    required this.child,
    this.radius = 16,
    this.depth = 4,
  });

  final Color color;
  final Widget child;
  final double radius;
  final double depth;

  @override
  Widget build(BuildContext context) => NoriePressable(
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            boxShadow: [
              BoxShadow(
                  color: NorieMotion.shade(color, .5),
                  offset: Offset(0, depth)),
            ],
          ),
          child: child,
        ),
      );
}

/// Floats its child up and down a few times, like a happy mascot, then rests.
class NorieBob extends StatefulWidget {
  const NorieBob(
      {super.key, required this.child, this.cycles = 4, this.height = 8});

  final Widget child;
  final int cycles;
  final double height;

  @override
  State<NorieBob> createState() => _NorieBobState();
}

class _NorieBobState extends State<NorieBob>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1600));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _play();
  }

  Future<void> _play() async {
    if (NorieMotion.reduced(context)) return;
    for (var i = 0; i < widget.cycles && mounted; i++) {
      try {
        await _c.forward(from: 0).orCancel;
      } on TickerCanceled {
        return;
      }
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        child: widget.child,
        builder: (context, child) => Transform.translate(
          offset: Offset(
              0, -math.sin(_c.value * math.pi * 2).abs() * widget.height),
          child: Transform.rotate(
              angle: math.sin(_c.value * math.pi * 2) * .03, child: child),
        ),
      );
}

/// A thick, rounded progress bar that fills with a springy animation.
class NorieChunkyBar extends StatelessWidget {
  const NorieChunkyBar(
      {super.key, required this.value, required this.color, this.height = 16});

  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) => Container(
        height: height,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: .3),
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: Colors.white.withValues(alpha: .08)),
        ),
        child: LayoutBuilder(
          builder: (context, c) => Align(
            alignment: Alignment.centerLeft,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: value.clamp(0, 1)),
              duration: NorieMotion.reduced(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 900),
              curve: Curves.easeOutBack,
              builder: (context, v, _) => Container(
                width: math.max(0, c.maxWidth * v.clamp(0, 1)),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(99),
                  gradient: LinearGradient(
                      colors: [Color.lerp(color, Colors.white, .3)!, color]),
                ),
              ),
            ),
          ),
        ),
      );
}

/// A sideways-scrolling row whose edges fade out.
class NorieFadeCarousel extends StatelessWidget {
  const NorieFadeCarousel({
    super.key,
    required this.height,
    required this.itemCount,
    required this.itemBuilder,
    this.storageKey,
    this.spacing = 10,
  });

  final double height;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final String? storageKey;
  final double spacing;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: height,
        child: ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (rect) => const LinearGradient(
            colors: [
              Colors.transparent,
              Colors.white,
              Colors.white,
              Colors.transparent
            ],
            stops: [0, .07, .93, 1],
          ).createShader(rect),
          child: ListView.separated(
            key: storageKey == null ? null : PageStorageKey(storageKey),
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 4),
            itemCount: itemCount,
            separatorBuilder: (_, __) => SizedBox(width: spacing),
            itemBuilder: itemBuilder,
          ),
        ),
      );
}
