import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/norie_theme.dart';
import '../widgets/norie_fun.dart';

class NorieReactionFrame extends StatefulWidget {
  const NorieReactionFrame(
      {super.key, required this.size, required this.child, this.replayLabel});

  final double size;
  final Widget child;
  final String? replayLabel;

  @override
  State<NorieReactionFrame> createState() => _NorieReactionFrameState();
}

class _NorieReactionFrameState extends State<NorieReactionFrame> {
  bool _active = false;
  int _visit = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final active = TickerMode.valuesOf(context).enabled;
    if (active && !_active) _visit++;
    _active = active;
  }

  @override
  Widget build(BuildContext context) {
    final still = NorieMotion.reduced(context);
    final frame = Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xff163658),
        border: Border.all(color: NorieColors.cyan, width: 1.5),
      ),
      child: TweenAnimationBuilder<double>(
        key: ValueKey(_visit),
        tween: Tween(begin: still ? 1 : 0, end: 1),
        duration: still ? Duration.zero : const Duration(milliseconds: 650),
        child: widget.child,
        builder: (context, phase, child) {
          final lift = still ? 0.0 : math.sin(math.pi * phase);
          return Transform.translate(
            offset: Offset(0, -widget.size * .085 * lift),
            child: Transform.rotate(
              angle: .11 * lift * math.sin(phase * math.pi * 2),
              child: Transform.scale(scale: 1.08 + .08 * lift, child: child),
            ),
          );
        },
      ),
    );
    if (widget.replayLabel == null) return frame;
    return Semantics(
      button: true,
      label: widget.replayLabel,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => setState(() => _visit++),
        child: frame,
      ),
    );
  }
}
