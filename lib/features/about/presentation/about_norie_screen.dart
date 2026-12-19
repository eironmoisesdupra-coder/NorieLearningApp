import 'package:flutter/material.dart';

import '../../../core/assets/norie_assets.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_ambient_backdrop.dart';
import '../../../core/widgets/norie_fun.dart';

/// What Norie is, what is inside, how progress works, and who to thank.
class AboutNorieScreen extends StatelessWidget {
  const AboutNorieScreen({super.key});

  /// Keep in step with `version:` in pubspec.yaml (checked by a test).
  static const version = '0.20.0';

  static const _inside = [
    (
      Icons.science_rounded,
      Color(0xFF4ADE80),
      'Science, four ways',
      'Physics, Chemistry, Biology, and Earth & Space, from Grade 11 and Grade 12 to College.'
    ),
    (
      Icons.menu_book_rounded,
      Color(0xFFC084FC),
      'Bite-sized lessons',
      'A quick guess, short learn cards, worked examples, a cheat sheet, then practice and a mastery check.'
    ),
    (
      Icons.accessibility_new_rounded,
      Color(0xFF22D3EE),
      '3D Anatomy Lab',
      'Spin and explore the human body in 3D, then test yourself with an identification quiz.'
    ),
    (
      Icons.emoji_events_rounded,
      Color(0xFFF59E0B),
      'Challenges',
      'Daily Challenge and Speed Quiz keep your skills sharp. Weekly Challenge mixes all four science fields every Monday.'
    ),
    (
      Icons.auto_awesome_rounded,
      Color(0xFFA855F7),
      'AI Study Lab',
      'Turn your own notes and files into practice sets.'
    ),
    (
      Icons.bar_chart_rounded,
      Color(0xFFEC4899),
      'Progress you can see',
      'XP, levels and ranks, streaks, mastery and weak topics, so you know what to review next.'
    ),
  ];

  static const _progress = [
    (
      Icons.star_rounded,
      Color(0xFF22D3EE),
      'XP',
      'You earn XP for right answers and finished activities. Daily Challenge and Speed Quiz give their main XP reward once a day.'
    ),
    (
      Icons.workspace_premium_rounded,
      Color(0xFFF59E0B),
      'Levels and ranks',
      'XP fills your level bar, up to Level 50. Ranks go Rookie, Explorer (Level 5), Scholar (15), Expert (30) and Professor (50).'
    ),
    (
      Icons.verified_rounded,
      Color(0xFF34D399),
      'Mastery',
      'A lesson is mastered when you score at least 80% on its mastery check.'
    ),
    (
      Icons.toll_rounded,
      Color(0xFFEC4899),
      'Norie Credits',
      'Credits are a separate balance from XP. You earn them the first time you finish a lesson, with a bonus for a perfect lesson.'
    ),
  ];

  static const _promises = [
    (
      Icons.wifi_off_rounded,
      'Offline first',
      'Core lessons work without internet, so you can study anywhere.'
    ),
    (
      Icons.lock_rounded,
      'Your progress stays yours',
      'Progress is saved on your device. Signing in is optional and lets you keep it across devices.'
    ),
    (
      Icons.fact_check_rounded,
      'Checked answers',
      'Every numeric answer and worked example in our Science lessons is recomputed by automated checks.'
    ),
    (
      Icons.accessibility_rounded,
      'Made for everyone',
      'Adjust text size, bolder text, reduced motion, reading focus and high contrast in Accessibility.'
    ),
  ];

  static const _credits = [
    '3D anatomy: BodyParts3D © The Database Center for Life Science (CC BY 4.0 and CC BY-SA 2.1 JP), Open3Dmodel / Open Anatomy (CC BY-SA 4.0), Z-Anatomy (CC BY-SA 4.0), and the Human Reference Atlas female reference organs, NIH (CC BY 4.0).',
    'Fonts: Noto Emoji, Noto Sans and Noto Sans Math (SIL Open Font License 1.1).',
    'Music and sound effects: original Norie compositions (CC0 1.0).',
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Stack(children: [
          const Positioned.fill(
            child: NorieAmbientBackdrop(
                primary: NorieColors.cyan, secondary: NorieColors.violet),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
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
                        child: Text('About Norie',
                            style: TextStyle(
                                fontSize: 21, fontWeight: FontWeight.w900)),
                      ),
                    ]),
                    const SizedBox(height: 18),
                    const NoriePopIn(child: _Hero()),
                    const SizedBox(height: 22),
                    const _Heading('What is Norie?', index: 1),
                    const NoriePopIn(
                      index: 2,
                      child: _Paragraph(
                        'Norie Learning is a science learning app for Filipino learners, from Grade 11 STEM to college and PRC board exam review. '
                        'It turns hard topics into short, game-like lessons with practice that checks your real working, not just your guesses.',
                      ),
                    ),
                    const SizedBox(height: 10),
                    const NoriePopIn(
                      index: 3,
                      child: _MeetNorie(),
                    ),
                    const SizedBox(height: 22),
                    const _Heading('What’s inside', index: 4),
                    for (var i = 0; i < _inside.length; i++)
                      NoriePopIn(
                        index: 5 + i,
                        child: _Row(
                            icon: _inside[i].$1,
                            color: _inside[i].$2,
                            title: _inside[i].$3,
                            body: _inside[i].$4),
                      ),
                    const SizedBox(height: 18),
                    const _Heading('How progress works', index: 6),
                    for (var i = 0; i < _progress.length; i++)
                      NoriePopIn(
                        index: 7 + i,
                        child: _Row(
                            icon: _progress[i].$1,
                            color: _progress[i].$2,
                            title: _progress[i].$3,
                            body: _progress[i].$4),
                      ),
                    const SizedBox(height: 18),
                    const _Heading('Our promises', index: 8),
                    for (var i = 0; i < _promises.length; i++)
                      NoriePopIn(
                        index: 8 + i,
                        child: _Row(
                            icon: _promises[i].$1,
                            color: NorieColors.cyan,
                            title: _promises[i].$2,
                            body: _promises[i].$3),
                      ),
                    const SizedBox(height: 18),
                    const _Heading('Credits & thanks', index: 8),
                    NoriePopIn(
                      index: 8,
                      child: NorieChunkyCard(
                        accent: NorieColors.violet,
                        ledge: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final line in _credits)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Text(line,
                                    style: const TextStyle(
                                        color: NorieColors.textSecondary,
                                        fontSize: 12,
                                        height: 1.45)),
                              ),
                            const Text(
                                'Norie does not claim ownership of these source materials; adaptations keep their original licenses.',
                                style: TextStyle(
                                    color: NorieColors.textSecondary,
                                    fontSize: 12,
                                    height: 1.45)),
                            const SizedBox(height: 10),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: OutlinedButton.icon(
                                onPressed: () => showLicensePage(
                                  context: context,
                                  applicationName: 'Norie Learning',
                                  applicationVersion: version,
                                ),
                                icon: const Icon(Icons.description_rounded),
                                label: const Text('Open-source licenses'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Center(
                      child: Text(
                        'Norie Learning · Version $version\nMade in the Philippines for Filipino learners.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: NorieColors.textSecondary,
                            fontSize: 12,
                            height: 1.5),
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

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) => NorieChunkyCard(
        accent: NorieColors.cyan,
        radius: 30,
        ledge: 7,
        padding: EdgeInsets.zero,
        colors: const [Color(0xFF123A73), Color(0xFF26307A), Color(0xFF4A2177)],
        child: Stack(children: [
          const Positioned.fill(
              child: NorieSparkleField(color: Color(0xFF9BF6FF), seed: 5)),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 12, 20),
            child: Row(children: [
              const Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NorieBadge('PLAY · LEARN · GROW FURTHER',
                          color: Color(0xFF9BF6FF)),
                      SizedBox(height: 10),
                      Text('Norie Learning',
                          style: TextStyle(
                              fontSize: 28,
                              height: 1.05,
                              fontWeight: FontWeight.w900)),
                      SizedBox(height: 8),
                      Text(
                          'Science that feels like play, built to get you exam-ready.',
                          style:
                              TextStyle(color: Color(0xFFD8E6FF), height: 1.4)),
                    ]),
              ),
              NorieBob(
                child: SizedBox(
                  width: 110,
                  height: 140,
                  child: Image.asset(NorieAssets.mascotCelebrating,
                      fit: BoxFit.contain,
                      semanticLabel: 'Norie, the Norie Learning mascot'),
                ),
              ),
            ]),
          ),
        ]),
      );
}

class _MeetNorie extends StatelessWidget {
  const _MeetNorie();

  @override
  Widget build(BuildContext context) => NorieChunkyCard(
        accent: NorieColors.magenta,
        ledge: 4,
        child: Row(children: [
          SizedBox(
            width: 64,
            height: 64,
            child: Image.asset(NorieAssets.mascotStudying,
                fit: BoxFit.contain, excludeFromSemantics: true),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Meet Norie',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              SizedBox(height: 3),
              Text(
                  'Norie is your study buddy. Norie cheers you on, suggests what to learn next, and gives guided tours. Tap the ? button on a screen whenever you need help.',
                  style: TextStyle(
                      color: NorieColors.textSecondary,
                      fontSize: 12.5,
                      height: 1.4)),
            ]),
          ),
        ]),
      );
}

class _Heading extends StatelessWidget {
  const _Heading(this.text, {required this.index});
  final String text;
  final int index;

  @override
  Widget build(BuildContext context) => NoriePopIn(
        index: index,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(text,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        ),
      );
}

class _Paragraph extends StatelessWidget {
  const _Paragraph(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          color: Color(0xFFD8E6FF), fontSize: 14.5, height: 1.5));
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: NorieChunkyCard(
          accent: color,
          ledge: 4,
          padding: const EdgeInsets.all(14),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            NorieSticker(icon: icon, color: color, size: 40, wiggles: 0),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 2),
                    Text(body,
                        style: const TextStyle(
                            color: NorieColors.textSecondary,
                            fontSize: 12.5,
                            height: 1.4)),
                  ]),
            ),
          ]),
        ),
      );
}
