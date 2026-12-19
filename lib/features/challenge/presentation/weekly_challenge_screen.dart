import 'package:flutter/material.dart';

import '../../../core/account/curriculum_session_guard.dart';
import '../../science/data/science_review.dart';
import '../../science/data/science_tutor.dart';
import '../../science/presentation/science_assessment.dart';

class WeeklyChallengeScreen extends StatefulWidget {
  const WeeklyChallengeScreen({super.key});

  @override
  State<WeeklyChallengeScreen> createState() => _WeeklyChallengeScreenState();
}

class _WeeklyChallengeScreenState extends State<WeeklyChallengeScreen>
    with CurriculumSessionGuard {
  Future<void> _start(String grade) async {
    if (!curriculumSessionCurrent) return;
    final round = WeeklyScienceRound(grade, DateTime.now());
    await Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => ScienceAssessment.weekly(round)));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (!curriculumSessionCurrent) return changedCurriculumSession;
    final now = DateTime.now();
    return Scaffold(
      appBar: AppBar(title: const Text('Weekly Challenge')),
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(padding: const EdgeInsets.all(20), children: [
          Text('Four fields, eight questions',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          const Text(
              'Two each from Chemistry, Physics, Biology and Earth & Space. Everyone in the same grade gets the same round until Monday. Compare scores with a friend or beat your last score.'),
          const SizedBox(height: 16),
          const Text('Bronze: 4 correct · Silver: 6 · Gold: 8'),
          const Text(
              'Practice medals only. No XP, credits or Weekly Goal days.'),
          const Divider(height: 32),
          for (final grade in ['Grade 11', 'Grade 12'])
            Builder(builder: (context) {
              final round = WeeklyScienceRound(grade, now);
              final last = ScienceReview.instance.latest(round.key);
              return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(last == null
                      ? Icons.play_circle_outline
                      : Icons.military_tech_rounded),
                  title: Text(grade),
                  subtitle: Text(last == null
                      ? 'Start this week’s round'
                      : 'Last: ${last.correct}/8 · ${WeeklyScienceRound.medal(last.correct)}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _start(grade));
            }),
        ]),
      ))),
    );
  }
}
