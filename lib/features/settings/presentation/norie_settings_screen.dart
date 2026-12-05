import 'package:flutter/material.dart';

import '../../../core/audio/norie_audio_settings_screen.dart';
import '../../../core/release/norie_app_progress_screen.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_ambient_backdrop.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../goals/presentation/norie_exam_goal_screen.dart';
import '../../about/presentation/about_norie_screen.dart';
import '../../accessibility/presentation/norie_accessibility_screen.dart';

/// One place for app settings: sound, accessibility, saved progress, about.
class NorieSettingsScreen extends StatelessWidget {
  const NorieSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final entries = [
      (
        Icons.flag_rounded,
        NorieColors.cyan,
        'Exam goal & reminder',
        'Countdown to your exam, daily pace and a study reminder',
        () => const NorieExamGoalScreen(),
      ),
      (
        Icons.volume_up_rounded,
        NorieColors.cyan,
        'Sound & music',
        'Music, sound effects and audio theme',
        () => const NorieAudioSettingsScreen(),
      ),
      (
        Icons.accessibility_new_rounded,
        NorieColors.green,
        'Accessibility',
        'Text size, bolder text, reduced motion, reading focus, high contrast',
        () => const NorieAccessibilityScreen(),
      ),
      (
        Icons.save_alt_rounded,
        NorieColors.violet,
        'App & progress',
        'Back up or restore your progress, check for updates',
        () => const NorieAppProgressScreen(),
      ),
      (
        Icons.info_outline_rounded,
        NorieColors.orange,
        'About Norie',
        'What Norie is, credits and licenses',
        () => const AboutNorieScreen(),
      ),
    ];
    return Scaffold(
      body: Stack(children: [
        const Positioned.fill(child: NorieAmbientBackdrop()),
        SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                children: [
                  Row(children: [
                    IconButton(
                      tooltip: 'Back',
                      onPressed: () => Navigator.of(context).maybePop(),
                      style: IconButton.styleFrom(
                        backgroundColor: NorieColors.surface,
                        side: const BorderSide(color: NorieColors.border),
                      ),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text('Settings',
                          style: TextStyle(
                              fontSize: 21, fontWeight: FontWeight.w900)),
                    ),
                  ]),
                  const SizedBox(height: 18),
                  for (var i = 0; i < entries.length; i++)
                    NoriePopIn(
                      index: i,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: NorieChunkyCard(
                          accent: entries[i].$2,
                          semanticLabel: entries[i].$3,
                          onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                  builder: (_) => entries[i].$5())),
                          child: Row(children: [
                            NorieSticker(
                                icon: entries[i].$1,
                                color: entries[i].$2,
                                size: 46,
                                wiggles: 0),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(entries[i].$3,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w900,
                                            fontSize: 16)),
                                    const SizedBox(height: 2),
                                    Text(entries[i].$4,
                                        style: const TextStyle(
                                            color: NorieColors.textSecondary,
                                            fontSize: 12)),
                                  ]),
                            ),
                            Icon(Icons.chevron_right_rounded,
                                color: entries[i].$2),
                          ]),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
