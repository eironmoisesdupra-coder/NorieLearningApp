import 'package:flutter/material.dart';

import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_ambient_backdrop.dart';
import '../../../core/widgets/norie_fun.dart';

/// Placeholder for the Weekly Challenge. It has no questions yet: it unlocks
/// once the Science lessons it draws from are written.
class WeeklyChallengeScreen extends StatelessWidget {
  const WeeklyChallengeScreen({super.key});

  static const _fields = [
    ('Chemistry', Icons.science_rounded, Color(0xFFC084FC)),
    ('Physics', Icons.bolt_rounded, Color(0xFF38BDF8)),
    ('Biology', Icons.eco_rounded, Color(0xFF4ADE80)),
    ('Earth & Space', Icons.public_rounded, Color(0xFFFBBF24)),
  ];

  static const _expect = [
    (
      Icons.calendar_month_rounded,
      'A fresh challenge every week',
      'One bigger run that refreshes each week.'
    ),
    (
      Icons.shuffle_rounded,
      'Mixed from all four fields',
      'Questions come from the Science lessons you study.'
    ),
    (
      Icons.redeem_rounded,
      'Earn credits and XP',
      'Finish the run to collect your weekly reward.'
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Stack(children: [
          const Positioned.fill(
            child: NorieAmbientBackdrop(
                primary: NorieColors.violet, secondary: NorieColors.magenta),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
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
                        child: Text('Weekly Challenge',
                            style: TextStyle(
                                fontSize: 21, fontWeight: FontWeight.w900)),
                      ),
                    ]),
                    const SizedBox(height: 20),
                    NoriePopIn(
                      child: NorieChunkyCard(
                        accent: NorieColors.violet,
                        radius: 30,
                        ledge: 7,
                        padding: EdgeInsets.zero,
                        colors: const [
                          Color(0xFF4B1D86),
                          Color(0xFF2B2B80),
                          Color(0xFF5A1C6E),
                        ],
                        child: Stack(children: [
                          const Positioned.fill(
                            child: NorieSparkleField(
                                color: Color(0xFFFFE08A), seed: 23),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                            child: Column(children: [
                              const NorieSticker(
                                icon: Icons.military_tech_rounded,
                                color: NorieColors.violet,
                                size: 96,
                                wiggles: 4,
                              ),
                              const SizedBox(height: 16),
                              const NorieBadge('COMING SOON',
                                  color: Color(0xFFFFE08A),
                                  icon: Icons.lock_clock_rounded),
                              const SizedBox(height: 12),
                              const Text(
                                'The boss level of the week',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 24,
                                    height: 1.1,
                                    fontWeight: FontWeight.w900),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Weekly Challenge unlocks once the Science lessons it draws from are ready. Keep learning: every lesson you finish now is practice for it.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Color(0xFFDCD3FF), height: 1.45),
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  for (final (name, icon, color) in _fields)
                                    NorieBadge(name, color: color, icon: icon),
                                ],
                              ),
                            ]),
                          ),
                        ]),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const NoriePopIn(
                      index: 1,
                      child: Text('What to expect',
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w900)),
                    ),
                    const SizedBox(height: 10),
                    for (var i = 0; i < _expect.length; i++)
                      NoriePopIn(
                        index: i + 2,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: NorieChunkyCard(
                            accent: NorieColors.violet,
                            ledge: 4,
                            padding: const EdgeInsets.all(14),
                            child: Row(children: [
                              NorieSticker(
                                  icon: _expect[i].$1,
                                  color: NorieColors.violet,
                                  size: 42,
                                  wiggles: 0),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(_expect[i].$2,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w900)),
                                      const SizedBox(height: 2),
                                      Text(_expect[i].$3,
                                          style: const TextStyle(
                                              color: NorieColors.textSecondary,
                                              fontSize: 12,
                                              height: 1.35)),
                                    ]),
                              ),
                            ]),
                          ),
                        ),
                      ),
                    const SizedBox(height: 14),
                    NoriePopIn(
                      index: 6,
                      child: NorieLedge(
                        color: NorieColors.violet,
                        child: FilledButton.icon(
                          onPressed: () => Navigator.of(context).maybePop(),
                          icon: const Icon(Icons.arrow_back_rounded),
                          label: const Text('Back to challenges'),
                          style: FilledButton.styleFrom(
                            backgroundColor: NorieColors.violet,
                            foregroundColor: Colors.white,
                            minimumSize: const Size.fromHeight(52),
                            textStyle: const TextStyle(
                                fontWeight: FontWeight.w900, fontSize: 15),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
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
