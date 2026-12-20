import 'package:flutter/material.dart';

import '../../../core/theme/norie_theme.dart';

enum ScienceIdentity {
  chemistry(NorieColors.cyan, Icons.science_rounded),
  biology(Color(0xFF34D399), Icons.biotech_rounded),
  physics(Color(0xFFFBBF24), Icons.bolt_rounded),
  earth(Color(0xFF5EEAD4), Icons.public_rounded),
  astronomy(Color(0xFFC4A5FF), Icons.nightlight_round);

  const ScienceIdentity(this.accent, this.icon);

  final Color accent;
  final IconData icon;

  static ScienceIdentity? resolve(String category, String lessonId) =>
      switch (category) {
        'Chemistry' => chemistry,
        'Biology' => biology,
        'Physics' => physics,
        'Earth & Space' => lessonId.startsWith('earth4.') ? astronomy : earth,
        _ => null,
      };
}
