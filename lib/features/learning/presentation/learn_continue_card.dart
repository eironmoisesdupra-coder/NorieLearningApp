import 'package:flutter/material.dart';

import '../../../core/account/norie_account_service.dart';
import '../../../core/product/norie_product_focus.dart';
import '../../../core/progression/norie_lesson_journey.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../content/data/norie_foundation_curriculum.dart';
import '../../content/presentation/norie_lesson_screen.dart';
import '../../science/data/chemistry_catalog.dart';
import '../../science/presentation/science_lesson_player.dart';
import 'science_tracks.dart';

/// Shows the lesson the learner opened most recently.
///
/// Science lessons come first: the store build only offers the new Science
/// lessons, so an old reading bookmark is not shown there. Reading bookmarks
/// stay separate from mastery and assessment completion.
class LearnContinueCard extends StatelessWidget {
  const LearnContinueCard({super.key, required this.onChooseSubject});

  final VoidCallback onChooseSubject;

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
              saved == null ? null : ChemistryCatalog.locate(saved.lessonId);
          final legacyAllowed = !NorieProductFocus.scienceOnly;
          if (place != null &&
              (journey.scienceIsNewest ||
                  !legacyAllowed ||
                  journey.lastTopic == null)) {
            return _ScienceContinue(bookmark: saved!, place: place);
          }
          if (legacyAllowed && journey.lastTopic != null) {
            return const _ReadingContinue();
          }
          return _FirstLesson(onChooseSubject: onChooseSubject);
        },
      );
}

class _FirstLesson extends StatelessWidget {
  const _FirstLesson({required this.onChooseSubject});

  final VoidCallback onChooseSubject;

  @override
  Widget build(BuildContext context) {
    final first = NorieProductFocus.scienceOnly
        ? ChemistryCatalog.allLessons.firstOrNull
        : null;
    final place = first == null ? null : ChemistryCatalog.locate(first.id);
    return _Shell(
      accent: NorieColors.cyan,
      title: 'Your first lesson awaits',
      subtitle: place == null
          ? 'Choose a subject and grade to start learning offline.'
          : 'Start with ${place.lesson.title} · ${place.course.title}',
      primaryLabel: place == null ? 'Choose a lesson' : 'Start lesson',
      onPrimary: place == null
          ? onChooseSubject
          : () => _openScience(context, place, null),
      secondaryLabel: place == null ? null : 'Browse lessons',
      onSecondary: place == null ? null : onChooseSubject,
    );
  }
}

class _ScienceContinue extends StatelessWidget {
  const _ScienceContinue({required this.bookmark, required this.place});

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
    final accent = ScienceTrack.chemistry.accent;

    if (completed && bookmark.finished) {
      return _Shell(
        accent: accent,
        eyebrow: 'Up next',
        title: next?.lesson.title ?? lesson.title,
        subtitle: next == null
            ? 'You finished every lesson so far in $where. Review anytime.'
            : 'Finished: ${lesson.title}. Next in ${next.unit.title}.',
        badge: 'Completed',
        primaryLabel: next == null ? 'Review lesson' : 'Start next lesson',
        onPrimary: () => next == null
            ? _openScience(context, place, null)
            : _openScience(context, next, null),
        secondaryLabel: next == null ? null : 'Review ${lesson.title}',
        onSecondary:
            next == null ? null : () => _openScience(context, place, null),
      );
    }
    return _Shell(
      accent: accent,
      title: lesson.title,
      subtitle: where,
      badge: completed ? 'Completed' : null,
      progress: percent,
      progressLabel: bookmark.step == 0
          ? 'Just opened · ${lesson.minutes} min lesson'
          : '${(percent * 100).round()}% through',
      primaryLabel: bookmark.step == 0 ? 'Start lesson' : 'Resume lesson',
      onPrimary: () => _openScience(context, place, bookmark),
    );
  }
}

void _openScience(BuildContext context, ScienceLessonPlace place,
    ScienceLessonBookmark? resume) {
  final guard = NorieAccountService.instance.captureLearnerGuard();
  if (!guard()) return;
  Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => ScienceLessonPlayer(
          lesson: place.lesson,
          unitTitle: place.unit.title,
          accent: ScienceTrack.chemistry.accent,
          category: 'Chemistry',
          resume: resume)));
}

class _ReadingContinue extends StatelessWidget {
  const _ReadingContinue();

  @override
  Widget build(BuildContext context) {
    final journey = NorieLessonJourney.instance;
    final topic = journey.lastTopic!;
    final owner = journey.ownershipRevision;
    final guard = NorieAccountService.instance.captureLearnerGuard();
    final completed = NorieProgression.instance.isTopicCompleted(topic.id);
    final grade = NorieFoundationCurriculum.gradeLevels
        .where((g) => g.id == topic.gradeLevel)
        .firstOrNull;
    return _Shell(
      accent: NorieColors.cyan,
      title: topic.title,
      subtitle:
          '${topic.subject} / ${grade?.label ?? topic.category}\n${completed ? 'Lesson completed. Review anytime.' : 'Reading saved. Complete the lesson practice to record completion.'}',
      primaryLabel: completed ? 'Review Lesson' : 'Resume Lesson',
      onPrimary: () {
        if (!guard() || owner != journey.ownershipRevision) return;
        Navigator.of(context).push(MaterialPageRoute<void>(
            builder: (_) => NorieLessonScreen(topic: topic)));
      },
    );
  }
}

class _Shell extends StatelessWidget {
  const _Shell({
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
  Widget build(BuildContext context) => NorieChunkyCard(
        accent: accent,
        radius: 26,
        padding: const EdgeInsets.all(20),
        colors: [
          Color.alphaBlend(accent.withValues(alpha: .30), NorieColors.surface),
          Color.alphaBlend(
              NorieColors.primary.withValues(alpha: .22), NorieColors.surface),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              NorieSticker(
                  icon: progress == null
                      ? Icons.rocket_launch_rounded
                      : Icons.play_arrow_rounded,
                  color: accent,
                  size: 38,
                  wiggles: 1),
              const SizedBox(width: 10),
              Flexible(
                child: Text(eyebrow.toUpperCase(),
                    style: TextStyle(
                        color: accent,
                        letterSpacing: 1.2,
                        fontSize: 12,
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
            const SizedBox(height: 12),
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
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: .7))),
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
                  textStyle: const TextStyle(
                      fontWeight: FontWeight.w900, fontSize: 15),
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
        ),
      );
}
