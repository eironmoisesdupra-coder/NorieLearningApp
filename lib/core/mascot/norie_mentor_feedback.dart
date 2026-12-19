import '../../features/science/data/chemistry_catalog.dart';
import '../progression/norie_lesson_journey.dart';
import '../progression/norie_progression.dart';

class NorieMentorMessage {
  const NorieMentorMessage({
    required this.title,
    required this.body,
    required this.actionLabel,
    required this.kind,
    this.place,
    this.resume,
  });

  final String title, body, actionLabel, kind;

  /// The Science lesson the action opens, if any.
  final ScienceLessonPlace? place;

  /// Where to resume [place], for an unfinished lesson.
  final ScienceLessonBookmark? resume;
}

/// Offline coaching from the current learner's own Science progress.
///
/// Order: a weak unit first, then an unfinished lesson, then the next lesson
/// in the course, then a first lesson for a new learner.
abstract final class NorieMentorFeedback {
  static NorieMentorMessage current(
      {NorieProgression? progression, NorieLessonJourney? journey}) {
    final p = progression ?? NorieProgression.instance;
    final j = journey ?? NorieLessonJourney.instance;
    final lessons = ScienceCatalog.allLessons.toList();

    for (final weak in p.weakTopics) {
      final inUnit = ScienceCatalog.places.values
          .where((place) =>
              place.category == weak.category &&
              (place.unit.title == weak.topic ||
                  place.lesson.title == weak.topic))
          .toList();
      if (inUnit.isEmpty) continue;
      final target = inUnit.firstWhere(
          (place) => !p.isTopicCompleted(place.lesson.id),
          orElse: () => inUnit.first);
      final percent = (weak.accuracy * 100).round();
      return NorieMentorMessage(
        title: 'One idea at a time',
        body:
            'Your practice in ${weak.topic} is at $percent% so far. Review ${target.lesson.title} and its cheat sheet, then try the practice again.',
        actionLabel: 'Review this lesson',
        kind: 'priority',
        place: target,
      );
    }

    final saved = j.scienceLesson;
    final savedPlace =
        saved == null ? null : ScienceCatalog.locate(saved.lessonId);
    if (saved != null &&
        savedPlace != null &&
        saved.step > 0 &&
        !saved.finished &&
        !p.isTopicCompleted(saved.lessonId)) {
      return NorieMentorMessage(
        title: 'Pick up where you left off',
        body:
            'You are partway through ${savedPlace.lesson.title}. A few more screens and you reach the practice.',
        actionLabel: 'Resume lesson',
        kind: 'resume',
        place: savedPlace,
        resume: saved,
      );
    }

    final done = lessons.where((l) => p.isTopicCompleted(l.id)).length;
    final next = savedPlace?.next != null &&
            !p.isTopicCompleted(savedPlace!.next!.lesson.id)
        ? savedPlace.next!.lesson
        : lessons.where((l) => !p.isTopicCompleted(l.id)).firstOrNull;
    if (next == null && lessons.isNotEmpty) {
      return const NorieMentorMessage(
        title: 'You finished every lesson so far',
        body:
            'Great work! Review your cheat sheets or take a challenge while new lessons are on the way.',
        actionLabel: '',
        kind: 'strength',
      );
    }
    if (next == null) {
      return const NorieMentorMessage(
        title: 'Lessons are on the way',
        body: 'New Science lessons will appear here as they are written.',
        actionLabel: '',
        kind: 'empty',
      );
    }
    final place = ScienceCatalog.locate(next.id)!;
    if (done > 0) {
      return NorieMentorMessage(
        title: 'Ready for the next one?',
        body:
            'You finished $done ${done == 1 ? 'lesson' : 'lessons'}. Next up: ${next.title}, about ${next.minutes} minutes.',
        actionLabel: 'Start next lesson',
        kind: 'next',
        place: place,
      );
    }
    return NorieMentorMessage(
      title: 'Start a small discovery',
      body:
          'Try ${next.title}: a quick guess, a few short cards and some practice. About ${next.minutes} minutes.',
      actionLabel: 'Start lesson',
      kind: 'start',
      place: place,
    );
  }
}
