import 'package:flutter/material.dart';
import '../account/norie_account_service.dart';
import '../assets/norie_assets.dart';
import '../mascot/norie_mentor_feedback.dart';
import '../progression/norie_progression.dart';
import '../theme/norie_theme.dart';
import 'norie_fun.dart';
import '../../features/learning/presentation/science_tracks.dart';
import '../../features/science/presentation/science_lesson_player.dart';
import '../progression/norie_lesson_journey.dart';

class NorieMentorCard extends StatefulWidget {
  const NorieMentorCard({super.key});
  @override
  State<NorieMentorCard> createState() => _NorieMentorCardState();
}

class _NorieMentorCardState extends State<NorieMentorCard>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) setState(() {});
  }

  void _open(NorieMentorMessage message, int owner, bool Function() guard) {
    final place = message.place;
    if (place == null ||
        !guard() ||
        owner != NorieLessonJourney.instance.ownershipRevision) {
      return;
    }
    Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => ScienceLessonPlayer(
              lesson: place.lesson,
              unitTitle: place.unit.title,
              accent: ScienceTrack.forCategory(place.category).accent,
              category: place.category,
              resume: message.resume,
            )));
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
      animation: Listenable.merge([
        NorieProgression.instance,
        NorieLessonJourney.instance,
        NorieAccountService.instance
      ]),
      builder: (context, _) {
        final message = NorieMentorFeedback.current();
        final owner = NorieLessonJourney.instance.ownershipRevision;
        final guard = NorieAccountService.instance.captureLearnerGuard();
        return NorieChunkyCard(
            accent: NorieColors.cyan,
            padding: const EdgeInsets.all(18),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                NorieBob(
                    cycles: 2,
                    height: 5,
                    child: Image.asset(
                        message.kind == 'strength' || message.kind == 'next'
                            ? NorieAssets.mascotCelebrating
                            : NorieAssets.mascotStudying,
                        width: 54,
                        height: 64,
                        fit: BoxFit.contain,
                        excludeFromSemantics: true)),
                const SizedBox(width: 12),
                const Expanded(
                    child: Text('Norie mentor',
                        style: TextStyle(
                            color: NorieColors.cyan,
                            fontWeight: FontWeight.w900))),
                IconButton(
                    tooltip: 'Refresh mentor advice',
                    onPressed: () => setState(() {}),
                    icon: const Icon(Icons.refresh_rounded)),
              ]),
              const SizedBox(height: 10),
              Text(message.title,
                  style: const TextStyle(
                      fontSize: 21, fontWeight: FontWeight.w900)),
              if (message.place case final place?)
                Text('${place.course.title} · ${place.unit.title}',
                    style: const TextStyle(color: NorieColors.textSecondary)),
              const SizedBox(height: 8),
              Text(message.body, style: const TextStyle(height: 1.5)),
              if (message.place != null) ...[
                const SizedBox(height: 16),
                Wrap(spacing: 10, runSpacing: 8, children: [
                  NorieLedge(
                    color: NorieColors.cyan,
                    radius: 20,
                    child: FilledButton(
                        key: const ValueKey('mentor-primary'),
                        onPressed: () => _open(message, owner, guard),
                        style: FilledButton.styleFrom(
                            backgroundColor: NorieColors.cyan,
                            foregroundColor: NorieColors.background,
                            textStyle:
                                const TextStyle(fontWeight: FontWeight.w900)),
                        child: Text(message.actionLabel)),
                  ),
                ]),
              ],
            ]));
      });
}
