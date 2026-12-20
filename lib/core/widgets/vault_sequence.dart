part of 'weekly_dungeon.dart';

enum VaultScene { fire, victory, defeat }

double _portraitHeight(Size size) =>
    math.min(300.0, math.min(size.width / 1.9, size.height * .42));
double _lunge(double phase) =>
    1 - .1 * _beat(phase, 0, .21) + .28 * _beat(phase, .21, .37);

class VaultSequence extends StatefulWidget {
  const VaultSequence({super.key, required this.scene, required this.child, this.awarded = false});
  final bool awarded;
  final VaultScene scene;
  final Widget child;

  @override
  State<VaultSequence> createState() => _VaultSequenceState();
}

class _VaultSequenceState extends State<VaultSequence>
    with SingleTickerProviderStateMixin {
  bool get fire => widget.scene == VaultScene.fire;
  bool get won => widget.scene == VaultScene.victory;
  bool finished = false;
  late final timeline = AnimationController(
      vsync: this, duration: Duration(milliseconds: fire ? 2600 : 4400));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (finished) return;
    final audio = NorieAudioManager.instance;
    if (MediaQuery.disableAnimationsOf(context)) {
      timeline.stop();
      finished = true;
      if (widget.awarded) audio.playVault(VaultCue.reward);
      return;
    }
    if (timeline.isAnimating) return;
    if (fire) {
      audio.playVault(VaultCue.inhale);
      timeline.addListener(_ignite);
    } else {
      audio.playVault(won ? VaultCue.victory : VaultCue.defeat);
    }
    timeline.forward().then((_) => finish());
  }

  void _ignite() {
    if (timeline.value < .25) return;
    timeline.removeListener(_ignite);
    if (timeline.value < .76) NorieAudioManager.instance.playVault(VaultCue.fire);
  }

  void finish() {
    if (!mounted || finished) return;
    timeline.stop();
    if (widget.awarded) NorieAudioManager.instance.playVault(VaultCue.reward);
    setState(() => finished = true);
  }

  @override
  void dispose() {
    timeline.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    return AnimatedBuilder(
        animation: timeline,
        child: widget.child,
        builder: (context, content) {
          final phase = timeline.value;
          final reveal = _beat(phase, .15, .72);
          final gate = fire
              ? 1.0
              : won
                  ? .25 + .15 * reveal
                  : .4 - .15 * _beat(phase, .46, .8);
          final pose = fire
              ? 1.0
              : won
                  ? .49 + .51 * reveal
                  : 1 - .64 * _beat(phase, .18, .63);
          final caption = won ? 'Vault unlocked' : 'Vesper holds the vault';
          return Stack(fit: StackFit.expand, children: [
            if (finished || (fire && phase >= .76))
              IgnorePointer(
                  ignoring: !finished,
                  child: ExcludeFocus(
                      excluding: !finished,
                      child: ExcludeSemantics(
                          excluding: !finished, child: content!))),
            if (!finished && (!fire || phase < .76))
              Scaffold(
                  body: DungeonWall(
                      phase: gate,
                      child: Stack(fit: StackFit.expand, children: [
                        if (won)
                          DecoratedBox(
                              decoration: BoxDecoration(
                                  gradient: RadialGradient(colors: [
                            dungeonGold.withValues(alpha: reveal),
                            Colors.transparent
                          ], radius: .8))),
                        Center(child: LayoutBuilder(builder: (context, bounds) {
                          final height = _portraitHeight(bounds.biggest);
                          return Transform.scale(
                              scale: fire ? _lunge(phase) : 1.0,
                              child: RepaintBoundary(
                                  child: CustomPaint(
                                      size: Size(height * 1.8, height),
                                      painter: _VesperPortrait(pose,
                                          jaw: fire
                                              ? _beat(phase, .08, .24)
                                              : 0))));
                        })),
                        if (!fire)
                          SafeArea(
                              child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: ColoredBox(
                                      color: const Color(0xf00e0b1a),
                                      child: Padding(
                                          padding: const EdgeInsets.all(18),
                                          child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(caption,
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: 24,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        color: won
                                                            ? dungeonGold
                                                            : dungeonViolet)),
                                                Text(
                                                    won
                                                        ? '“You broke my spell. The vault is yours!”'
                                                        : '“My spell holds this time. Study the missed questions and try again.”',
                                                    textAlign: TextAlign.center,
                                                    style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 17)),
                                              ]))))),
                      ]))),
            if (!finished && fire)
              IgnorePointer(
                  child: Semantics(
                      label: 'Vesper breathes fire',
                      child: CustomPaint(painter: _FireBreath(phase)))),
            if (!finished)
              SafeArea(
                  child: Align(
                      alignment: Alignment.topRight,
                      child: Material(
                          color: const Color(0xd9100b20),
                          child: TextButton.icon(
                              onPressed: () {
                                NorieAudioManager.instance.skipVaultScene();
                                finish();
                              },
                              icon: const Icon(Icons.skip_next_rounded),
                              label: Text(
                                  fire ? 'Skip fire' : 'Skip to results'))))),
          ]);
        });
  }
}

class _FireBreath extends CustomPainter {
  const _FireBreath(this.phase);
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final ignition = _beat(phase, .16, .32);
    if (ignition == 0) return;
    final height = _portraitHeight(size);
    final origin =
        size.center(Offset.zero) + Offset(0, height * .31 * _lunge(phase));
    final rush = _beat(phase, .28, .74);
    final fade = 1 - _beat(phase, .79, 1);
    final radius =
        height * .075 * ignition + size.longestSide * 1.35 * rush * rush;
    final ink = Paint();
    canvas.translate(origin.dx, origin.dy);
    for (final layer in [1.0, .76, .49]) {
      final outline = Path();
      for (var index = 0; index < 96; index++) {
        final angle = index * math.pi / 48;
        final ripple = .11 * math.sin(9 * angle + phase * 28 + layer * 7) +
            .06 * math.sin(17 * angle - phase * 45);
        final reach = radius * layer * (1 + ripple);
        final horizontal = math.cos(angle) * reach;
        final vertical = math.sin(angle) * reach;
        if (index == 0) {
          outline.moveTo(horizontal, vertical);
        } else {
          outline.lineTo(horizontal, vertical);
        }
      }
      final edge = layer == 1
          ? const Color(0xffbd3035)
          : layer > .5
              ? const Color(0xffff8122)
              : const Color(0xffffd45e);
      ink.shader = RadialGradient(colors: [
        const Color(0xfffff3b5).withValues(alpha: fade),
        edge.withValues(alpha: fade)
      ]).createShader(
          Rect.fromCircle(center: Offset.zero, radius: radius * layer));
      canvas.drawPath(outline..close(), ink);
    }
  }

  @override
  bool shouldRepaint(_FireBreath oldDelegate) => oldDelegate.phase != phase;
}
