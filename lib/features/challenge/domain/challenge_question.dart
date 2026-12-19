import 'dart:math';

import '../../../core/progression/norie_progression.dart';
import '../../science/data/chemistry_catalog.dart';

class ChallengeQuestion {
  const ChallengeQuestion({
    required this.id,
    required this.place,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.starter,
  });

  final String id;
  final ScienceLessonPlace place;
  String get category => place.category;
  String get topic => place.lesson.title;
  String get lessonId => place.lesson.id;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final bool starter;
}

abstract final class NorieChallengeBank {
  static List<ChallengeQuestion> forTopic(String category, String topic) {
    final random = Random();
    return [
      for (final mode in NorieChallengeMode.values)
        for (final place in ScienceCatalog.places.values)
          if (place.category == category &&
              (place.lesson.title == topic || place.unit.title == topic))
            ..._items(place, mode, random, starter: false),
    ];
  }

  static List<ChallengeQuestion> _items(
      ScienceLessonPlace place, NorieChallengeMode mode, Random random,
      {required bool starter}) {
    final lesson = place.lesson;
    final items =
        mode == NorieChallengeMode.speed ? lesson.speed : lesson.daily;
    return items.indexed.map((entry) {
      final (index, item) = entry;
      final order = List.generate(item.options.length, (i) => i)
        ..shuffle(random);
      return ChallengeQuestion(
        id: '${lesson.id}:${mode.name}:$index',
        place: place,
        prompt: item.prompt,
        options: [for (final i in order) item.options[i]],
        correctIndex: order.indexOf(item.correct),
        explanation: item.explanation,
        starter: starter,
      );
    }).toList()
      ..shuffle(random);
  }

  static List<ChallengeQuestion> round(
    NorieChallengeMode mode, {
    String? category,
    String? level,
    required bool Function(String) completed,
    required bool Function(ScienceLessonPlace) needsReview,
    Iterable<String> dueIds = const [],
    Random? random,
  }) {
    final rng = random ?? Random();
    final count = mode == NorieChallengeMode.speed
        ? NorieChallengeRules.speedQuestionCount
        : NorieChallengeRules.dailyQuestionCount;
    final studied = <ScienceLessonPlace>[];
    final starter = <String, List<ScienceLessonPlace>>{};
    for (final place in ScienceCatalog.places.values) {
      if (category != null && place.category != category) continue;
      if (level != null && place.level != level) continue;
      if (completed(place.lesson.id)) {
        studied.add(place);
      } else {
        (starter[place.category] ??= []).add(place);
      }
    }
    studied.shuffle(rng);
    final due = <String, int>{};
    for (final id in dueIds) {
      if (id.contains(':${mode.name}:')) due[id] = due.length;
    }
    final result = <ChallengeQuestion>[];
    // Draw one item per lesson per pass; exhaust studied material before
    // offering a labelled preview from the start of each available branch.
    void draw(Iterable<ScienceLessonPlace> places, {required bool preview}) {
      final pools = [
        for (final p in places) _items(p, mode, rng, starter: preview),
      ];
      if (!preview && due.isNotEmpty) {
        final scheduled = pools
            .expand((pool) => pool)
            .where((q) => due.containsKey(q.id))
            .toList()
          ..sort((a, b) => due[a.id]!.compareTo(due[b.id]!));
        result.addAll(scheduled.take(count));
        for (final pool in pools) {
          pool.removeWhere((q) => due.containsKey(q.id));
        }
      }
      while (result.length < count && pools.isNotEmpty) {
        pools.removeWhere((pool) => pool.isEmpty);
        for (final pool in pools) {
          result.add(pool.removeLast());
          if (result.length == count) return;
        }
      }
    }

    draw([
      ...studied.where(needsReview),
      ...studied.where((p) => !needsReview(p)),
    ], preview: false);
    if (result.length < count) {
      final paths = starter.values.toList()..shuffle(rng);
      final introductions = <ScienceLessonPlace>[];
      var available = result.length;
      for (var depth = 0; paths.any((path) => path.length > depth); depth++) {
        for (final path in paths) {
          if (depth >= path.length) continue;
          final place = path[depth];
          introductions.add(place);
          available += mode == NorieChallengeMode.speed
              ? place.lesson.speed.length
              : place.lesson.daily.length;
        }
        if (available >= count) break;
      }
      draw(introductions, preview: true);
    }
    if (result.length != count) {
      throw StateError(
          'Not enough ${mode.name} questions for ${category ?? 'mixed science'}');
    }
    return result;
  }
}
