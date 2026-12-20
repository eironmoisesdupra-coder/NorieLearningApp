import 'package:flutter/material.dart';

import '../../../core/account/norie_account_service.dart';
import '../../../core/progression/norie_lesson_journey.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../science/data/chemistry_catalog.dart';
import '../../science/presentation/science_lesson_player.dart';
import 'science_tracks.dart';
import '../../science/presentation/science_identity.dart';

/// Shows the Science lesson the learner opened most recently, or the first
/// lesson for a new learner.
class LearnContinueCard extends StatelessWidget {
  const LearnContinueCard(
      {super.key, required this.onChooseSubject, this.inline = false});

  final VoidCallback onChooseSubject;
  final bool inline;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: Listenable.merge([
          NorieLessonJourney.instance,
          NorieProgression.instance,
          NorieAccountService.instance,
        ]),
        builder: (context, _) {
          final journey = NorieLessonJourney.instance;
          final saved = journey.scienceLesson;
          final place =
              saved == null ? null : ScienceCatalog.locate(saved.lessonId);
          if (place != null) {
            return _ScienceContinue(
                bookmark: saved!, place: place, inline: inline);
          }
          return _FirstLesson(onChooseSubject: onChooseSubject, inline: inline);
        },
      );
}

class _FirstLesson extends StatelessWidget {
  const _FirstLesson({required this.onChooseSubject, required this.inline});

  final VoidCallback onChooseSubject;
  final bool inline;

  @override
  Widget build(BuildContext context) {
    final place = ScienceCatalog.places.values.firstOrNull;
    return _Shell(
      inline: inline,
      accent: NorieColors.cyan,
      eyebrow: inline ? 'First lesson' : 'Continue Learning',
      title: inline && place != null
          ? place.lesson.title
          : 'Your first lesson awaits',
      subtitle: place == null
          ? 'Open Science to choose a lesson. Lessons work offline.'
          : inline
              ? place.course.title
              : 'Start with ${place.lesson.title} · ${place.course.title}',
      primaryLabel: place == null ? 'Choose a lesson' : 'Start lesson',
      onPrimary: place == null
          ? onChooseSubject
          : () => openScienceLesson(context, place),
      secondaryLabel: place == null ? null : 'Browse lessons',
      onSecondary: place == null ? null : onChooseSubject,
    );
  }
}

class _ScienceContinue extends StatelessWidget {
  const _ScienceContinue(
      {required this.bookmark, required this.place, required this.inline});

  final bool inline;
  final ScienceLessonBookmark bookmark;
  final ScienceLessonPlace place;

  @override
  Widget build(BuildContext context) {
    final lesson = place.lesson;
    final completed = NorieProgression.instance.isTopicCompleted(lesson.id) ||
        bookmark.finished;
    final next = place.next;
    final where = '${place.course.title} · ${place.unit.title}';
    final percent = bookmark.steps <= 1
        ? 0.0
        : (bookmark.step / (bookmark.steps - 1)).clamp(0.0, 1.0);
    final destination = completed && bookmark.finished ? next ?? place : place;
    final accent =
        ScienceIdentity.resolve(destination.category, destination.lesson.id)
                ?.accent ??
            ScienceTrack.forCategory(destination.category).accent;

    if (completed && bookmark.finished) {
      return _Shell(
        inline: inline,
        accent: accent,
        eyebrow: 'Up next',
        title: next?.lesson.title ?? lesson.title,
        subtitle: next == null
            ? 'Finished: ${lesson.title}. End of the current ${place.category} path.'
            : 'Finished: ${lesson.title}. Next in ${next.unit.title}.',
        badge: 'Completed',
        primaryLabel: next == null ? 'Review lesson' : 'Start next lesson',
        onPrimary: () => next == null
            ? openScienceLesson(context, place)
            : openScienceLesson(context, next),
        secondaryLabel: next == null ? null : 'Review ${lesson.title}',
        onSecondary:
            next == null ? null : () => openScienceLesson(context, place),
      );
    }
    return _Shell(
      inline: inline,
      accent: accent,
      title: lesson.title,
      subtitle: where,
      badge: completed ? 'Completed' : null,
      progress: percent,
      progressLabel: bookmark.step == 0
          ? 'Just opened · ${lesson.minutes} min lesson'
          : '${(percent * 100).round()}% through',
      primaryLabel: bookmark.step == 0 ? 'Start lesson' : 'Resume lesson',
      onPrimary: () => openScienceLesson(context, place, bookmark),
    );
  }
}

void openScienceLesson(BuildContext context, ScienceLessonPlace place,
    [ScienceLessonBookmark? resume]) {
  final guard = NorieAccountService.instance.captureLearnerGuard();
  if (!guard()) return;
  Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => ScienceLessonPlayer(
          lesson: place.lesson,
          unitTitle: place.unit.title,
          accent: ScienceTrack.forCategory(place.category).accent,
          category: place.category,
          resume: resume)));
}

class _Shell extends StatelessWidget {
  const _Shell({
    required this.inline,
    required this.accent,
    required this.title,
    required this.subtitle,
    required this.primaryLabel,
    required this.onPrimary,
    this.eyebrow = 'Continue Learning',
    this.badge,
    this.progress,
    this.progressLabel,
    this.secondaryLabel,
    this.onSecondary,
  });

  final bool inline;
  final Color accent;
  final String eyebrow;
  final String title;
  final String subtitle;
  final String? badge;
  final double? progress;
  final String? progressLabel;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    if (inline) return _content();
    return NorieChunkyCard(
        emphasis: true,
        accent: accent,
        radius: 26,
        padding: const EdgeInsets.all(20),
        colors: [
          Color.alphaBlend(accent.withValues(alpha: .30), NorieColors.surface),
          Color.alphaBlend(
              NorieColors.primary.withValues(alpha: .22), NorieColors.surface),
        ],
        child: _content());
  }

  Widget _content() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            if (!inline) ...[
              NorieSticker(
                  icon: progress == null
                      ? Icons.rocket_launch_rounded
                      : Icons.play_arrow_rounded,
                  color: accent,
                  size: 38,
                  wiggles: 1),
              const SizedBox(width: 10),
            ],
            Flexible(
              child: Text(eyebrow,
                  style: TextStyle(
                      color: accent,
                      letterSpacing: .4,
                      fontSize: 13,
                      fontWeight: FontWeight.w900)),
            ),
            if (badge != null) ...[
              const SizedBox(width: 8),
              Flexible(
                  child: NorieBadge(badge!,
                      color: const Color(0xFF34D399),
                      icon: Icons.check_rounded)),
            ],
          ]),
          SizedBox(height: inline ? 4 : 12),
          Text(title,
              style: const TextStyle(
                  fontSize: 24, height: 1.1, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text(subtitle,
              style: const TextStyle(color: Color(0xFFD8E6FF), height: 1.4)),
          if (progress != null) ...[
            const SizedBox(height: 14),
            Container(
              height: 14,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: .3),
                borderRadius: BorderRadius.circular(99),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  color: accent,
                  backgroundColor: Colors.transparent,
                ),
              ),
            ),
            if (progressLabel != null) ...[
              const SizedBox(height: 6),
              Text(progressLabel!,
                  style: TextStyle(
                      fontSize: 12, color: Colors.white.withValues(alpha: .7))),
            ],
          ],
          const SizedBox(height: 16),
          NorieLedge(
            color: accent,
            radius: 16,
            child: FilledButton.icon(
              onPressed: onPrimary,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(primaryLabel),
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: NorieColors.background,
                minimumSize: const Size.fromHeight(50),
                textStyle:
                    const TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
          if (secondaryLabel != null) ...[
            const SizedBox(height: 4),
            TextButton(onPressed: onSecondary, child: Text(secondaryLabel!)),
          ],
        ],
      );
}
