import 'dart:math';

import '../../../core/progression/norie_progression.dart';
import '../domain/science_activity.dart';
import '../domain/science_lesson.dart';
import 'chemistry_catalog.dart';
import 'science_extensions.dart';
import 'lesson_exam.dart';
import 'science_review.dart';

enum TutorMode {
  weekly('Weekly Challenge'),
  diagnostic('Starting check'),
  adaptive('Adaptive practice'),
  mock('Mock exam'),
  exam('Unit exam');

  const TutorMode(this.title);
  final String title;
}

class WeeklyScienceRound {
  static DateTime _monday(DateTime date) =>
      DateTime.utc(date.year, date.month, date.day - date.weekday + 1);
  static String keyFor(DateTime date) =>
      'dungeon:${_monday(date).toIso8601String().split('T').first}';

  WeeklyScienceRound(DateTime today) {
    final monday = _monday(today);
    final week = monday.difference(DateTime.utc(2024, 1, 1)).inDays ~/ 7;
    key = keyFor(today);
    final random = Random(week);
    final used = <String>{};
    final pool = ReviewCard.byId.values
        .where((card) => card.item is ChoiceItem)
        .toList();
    void pick(String source, String section,
        bool Function(ScienceLessonPlace) matches) {
      final options = pool
          .where((card) =>
              card.id.startsWith('${card.place.lesson.id}:$source:') &&
              !used.contains(card.place.lesson.id) &&
              matches(card.place))
          .toList();
      final card = options[random.nextInt(options.length)];
      used.add(card.place.lesson.id);
      cards.add(card);
      sections[card.id] = section;
    }

    for (final topic in ['bones', 'joints', 'muscles', 'levers']) {
      pick('mastery', 'Anatomy',
          (place) => place.lesson.id == 'bio1.movement.$topic');
    }
    const fields = ['Chemistry', 'Physics', 'Biology', 'Earth & Space'];
    for (final (index, field) in fields.indexed) {
      for (var slot = 0; slot < 3; slot++) {
        final grade = (week + index + slot).isEven ? 'Grade 11' : 'Grade 12';
        pick('daily', field,
            (place) => place.category == field && place.level == grade);
      }
      pick('exam', 'Mock exam',
          (place) => place.category == field && place.level == 'Grade 12');
    }
    cards.shuffle(random);
  }

  static const xp = 500;
  static const credits = 100;
  final sections = <String, String>{};
  late final String key;
  final cards = <ReviewCard>[];

  static const winningScore = 10;
  static String medal(int score) => switch (score) {
        20 => 'Gold',
        >= 15 => 'Silver',
        >= winningScore => 'Bronze',
        _ => 'Practice round',
      };
}

class ScienceWeek {
  ScienceWeek(Map<String, AnswerTotals> results)
      : lessons = results.length,
        attempts =
            results.values.fold<int>(0, (sum, item) => sum + item.attempts),
        correct =
            results.values.fold<int>(0, (sum, item) => sum + item.correct);

  final int lessons, attempts, correct;

  int? get accuracy =>
      attempts == 0 ? null : (100 * correct / attempts).round();

  int? changeFrom(ScienceWeek previous) {
    final current = accuracy;
    final before = previous.accuracy;
    return current == null || before == null ? null : current - before;
  }
}

class SciencePlan {
  SciencePlan(this.field, this.grade,
      {required this.completed,
      required this.weak,
      required this.review,
      DateTime? now}) {
    path = ScienceCatalog.places.values
        .where((p) => p.category == field && p.level == grade)
        .toList();
    if (path.isEmpty) throw ArgumentError('No science path for $field, $grade');
    final ids = path.map((p) => p.lesson.id).toSet();
    due = review
        .due(now: now)
        .where((c) => ids.contains(c.place.lesson.id))
        .toList();
    final misses = <String, int>{};
    final mistakes = review.due(mistakesOnly: true);
    for (final card in mistakes) {
      final id = card.place.lesson.id;
      misses[id] = (misses[id] ?? 0) + 1;
    }
    mission = review.dailyMission(ids, now: now);
    week = review.week(now: now)..removeWhere((id, _) => !ids.contains(id));
    previous = review.week(now: now, previous: true)
      ..removeWhere((id, _) => !ids.contains(id));
    final unresolved = [
      for (final p in path)
        if (misses.containsKey(p.lesson.id)) p,
    ]..sort((a, b) {
        final byCount = misses[b.lesson.id]!.compareTo(misses[a.lesson.id]!);
        if (byCount != 0) return byCount;
        return path.indexOf(a).compareTo(path.indexOf(b));
      });
    priorities = [
      ...unresolved,
      for (final p in path)
        if (!misses.containsKey(p.lesson.id) && weak(p)) p,
    ];
    final focusId = priorities.firstOrNull?.lesson.id;
    focusMistakes = mistakes
        .where((card) => card.place.lesson.id == focusId)
        .take(10)
        .toList();
  }

  final String field, grade;
  final bool Function(String) completed;
  final bool Function(ScienceLessonPlace) weak;
  final ScienceReview review;
  late final List<ScienceLessonPlace> path, priorities;
  late final List<ReviewCard> due, focusMistakes;
  late final Map<String, AnswerTotals> week, previous;
  late final ({int correct, int target}) mission;

  static const questGoal = 3;
  int get questProgress =>
      week.values.where((result) => result.correct > 0).take(questGoal).length;

  ScienceLessonPlace? get questLesson => questSchedule.firstOrNull;

  List<ScienceLessonPlace> get questSchedule {
    final remaining = questGoal - questProgress;
    if (remaining == 0) return const [];
    final seen = <String>{};
    return [
      ...priorities,
      ...due.map((card) => card.place),
      ...path.where((place) => !completed(place.lesson.id)),
      ...path,
    ]
        .where((place) {
          final id = place.lesson.id;
          return seen.add(id) && (week[id]?.correct ?? 0) == 0;
        })
        .take(remaining)
        .toList();
  }

  factory SciencePlan.current(String field, String grade) {
    final progress = NorieProgression.instance;
    return SciencePlan(field, grade,
        completed: progress.isTopicCompleted,
        weak: (p) =>
            progress
                .masteryFor(category: field, topic: p.lesson.title)
                ?.isWeak ??
            false,
        review: ScienceReview.instance);
  }

  ScienceLessonPlace? get focus =>
      priorities.firstOrNull ??
      due.firstOrNull?.place ??
      path.where((p) => !completed(p.lesson.id)).firstOrNull;

  ScienceLessonPlace? get foundation {
    final current = focus;
    if (current == null) return null;
    final id = lessonCase(current.lesson.id)?.prerequisite;
    if (id == null) return null;
    final prerequisite = ScienceCatalog.locate(id)!;
    return !completed(id) ||
            weak(prerequisite) ||
            priorities.contains(prerequisite)
        ? prerequisite
        : null;
  }

  String get diagnosticKey => 'diagnostic:$field:$grade';
  String get mockKey => 'mock:$field:$grade';

  List<ReviewCard> mockExam(Random random) {
    final cards = <ReviewCard>[];
    for (final place in path) {
      final id = place.lesson.id;
      final count = scienceExtensions[id]!.problems.length;
      cards.add(ReviewCard.byId[lessonExamId(id, random.nextInt(count))]!);
    }
    return cards..shuffle(random);
  }

  List<ReviewCard> diagnostic(Random random) {
    final questions = <ReviewCard>[];
    // Sample both courses, spreading the probes across the whole grade.
    for (final course in ScienceCatalog.forLevel(field, grade)) {
      final lessons = course.units.expand((unit) => unit.lessons).toList();
      final count = min(3, lessons.length);
      for (var i = 0; i < count; i++) {
        final start = i * lessons.length ~/ count;
        final end = (i + 1) * lessons.length ~/ count;
        final section = lessons.sublist(start, end);
        final priority = priorities
            .where((place) => section.contains(place.lesson))
            .firstOrNull;
        final l = priority?.lesson ?? section[random.nextInt(section.length)];
        questions.add(ReviewCard
            .byId['${l.id}:daily:${random.nextInt(l.daily.length)}']!);
      }
    }
    return questions;
  }
}

String unitExamKey(ScienceUnit unit) => 'exam:${unit.lessons.first.id}';

List<ReviewCard> unitExam(ScienceUnit unit, Random random) {
  if (!unit.available) throw ArgumentError('Planned units have no exam.');
  final items = [
    for (final lesson in unit.lessons)
      for (final (index, _) in scienceExtensions[lesson.id]!.problems.indexed)
        ReviewCard.byId[lessonExamId(lesson.id, index)]!,
  ];
  // Keep short units at five items without padding larger units.
  final extra = [
    for (final pool in ['daily', 'speed'])
      for (final l in unit.lessons)
        for (final (i, _) in (pool == 'daily' ? l.daily : l.speed).indexed)
          ReviewCard.byId['${l.id}:$pool:$i']!,
  ];
  items.addAll(extra.take(max(0, 5 - items.length)));
  return items..shuffle(random);
}

enum TutorLevel { recall, application, reasoning, challenge }

class AdaptivePractice {
  AdaptivePractice(SciencePlan plan, this.random)
      : level = plan.priorities.isEmpty
            ? TutorLevel.application
            : TutorLevel.recall,
        _order = {
          ...plan.priorities,
          for (final c in plan.due) c.place,
          if (plan.focus case final focus?) focus,
          ...plan.path.where((p) => plan.completed(p.lesson.id)),
          ...plan.path
        }.toList();

  final List<ScienceLessonPlace> _order;
  final Random random;
  final _used = <String>{};
  TutorLevel level;
  int _index = 0;

  ReviewCard next({bool? lastCorrect}) {
    if (lastCorrect != null) {
      final index = level.index + (lastCorrect ? 1 : -1);
      level = TutorLevel.values[index.clamp(0, TutorLevel.values.length - 1)];
      if (lastCorrect) _index = (_index + 1) % _order.length;
    }
    for (var offset = 0; offset < _order.length; offset++) {
      final at = (_index + offset) % _order.length;
      final l = _order[at].lesson;
      final (pool, size) = switch (level) {
        TutorLevel.recall => ('speed', l.speed.length),
        TutorLevel.application => ('practice', l.practice.length),
        TutorLevel.reasoning => ('daily', l.daily.length),
        TutorLevel.challenge => (
            'exam',
            scienceExtensions[l.id]!.problems.length
          ),
      };
      final choices = [
        for (var i = 0; i < size; i++)
          pool == 'exam' ? lessonExamId(l.id, i) : '${l.id}:$pool:$i',
      ]..removeWhere(_used.contains);
      if (choices.isEmpty) continue;
      _index = at;
      final id = choices[random.nextInt(choices.length)];
      _used.add(id);
      return ReviewCard.byId[id]!;
    }
    throw StateError('Adaptive practice has exhausted this grade.');
  }
}
