import 'package:flutter/material.dart';

import 'norie2d/norie_2d.dart';
import 'norie_mascot_controller.dart';
import 'norie_mascot_state.dart';

/// Shows Norie for a [NorieMascotController]: the 2D Norie, drawn whole each
/// frame and posed for the controller's state.
class NorieMascotView extends StatelessWidget {
  const NorieMascotView({
    required this.controller,
    this.size = 144,
    this.reduceMotion,
    super.key,
  });

  final NorieMascotController controller;
  final double size;
  final bool? reduceMotion;

  /// Which 2D action plays for each mascot state.
  static Norie2DAction actionFor(NorieMascotState state) => switch (state) {
        NorieMascotState.pointing => Norie2DAction.point,
        NorieMascotState.guiding ||
        NorieMascotState.speaking =>
          Norie2DAction.talk,
        NorieMascotState.thinking ||
        NorieMascotState.searching =>
          Norie2DAction.think,
        NorieMascotState.idea => Norie2DAction.idea,
        NorieMascotState.correct => Norie2DAction.cheer,
        NorieMascotState.celebrating => Norie2DAction.celebrate,
        NorieMascotState.nervous ||
        NorieMascotState.scared =>
          Norie2DAction.oops,
        NorieMascotState.challenge => Norie2DAction.determined,
        NorieMascotState.hidden ||
        NorieMascotState.entering ||
        NorieMascotState.idle ||
        NorieMascotState.exiting =>
          Norie2DAction.idle,
      };

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final state = controller.state;
        if (state == NorieMascotState.hidden) {
          return SizedBox.square(dimension: size);
        }
        return AnimatedOpacity(
          opacity: state == NorieMascotState.exiting ? 0 : 1,
          duration: const Duration(milliseconds: 420),
          child: SizedBox.square(
            dimension: size,
            child: Norie2D(
              key: const ValueKey('norie-mascot-2d'),
              action: actionFor(state),
              cue: (state, controller.speech, controller.targetId),
              size: size,
              reduceMotion: reduceMotion,
            ),
          ),
        );
      },
    );
  }
}
