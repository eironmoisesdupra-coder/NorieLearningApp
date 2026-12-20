import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/account/norie_account_service.dart';
import '../domain/science_lesson.dart';
import '../domain/science_activity.dart';
import 'chemistry_catalog.dart';
import 'lesson_exam.dart';
import 'science_extensions.dart';

class ReviewCard {
  const ReviewCard(this.id, this.place, this.item);
  final String id;
  final ScienceLessonPlace place;
  final PracticeItem item;

  static final byId = {
    for (final p in ScienceCatalog.places.values)
      for (final (pool, items) in [
        ('guided', [p.lesson.yourTurn.item]),
        ('practice', p.lesson.practice),
        ('mastery', p.lesson.mastery),
        ('daily', p.lesson.daily),
        ('speed', p.lesson.speed),
        (
          'exam',
          [for (final q in scienceExtensions[p.lesson.id]!.problems) q.item]
        ),
      ])
        for (final (i, item) in items.indexed)
          if (pool == 'exam')
            lessonExamId(p.lesson.id, i): ReviewCard(lessonExamId(p.lesson.id, i), p,
                lessonExamReplacements['${p.lesson.id}:exam:$i'] ?? item)
          else
            '${p.lesson.id}:$pool:$i': ReviewCard('${p.lesson.id}:$pool:$i', p, item),
  };
}

class ReviewTiming {
  const ReviewTiming(this.seen, this.stage);
  final DateTime seen;
  final int stage;
  static const days = [0, 1, 3, 7, 14, 30];
  DateTime get due => DateTime(seen.year, seen.month, seen.day + days[stage]);

  ReviewTiming answer(bool correct, DateTime now) {
    if (!correct) return ReviewTiming(now, 0);
    if (now.isBefore(due)) return this;
    return ReviewTiming(now, stage < days.length - 1 ? stage + 1 : stage);
  }
}

/// Only question references and review intervals live here. XP and mastery
/// remain owned by the lesson and challenge screens.
class ScienceReview extends ChangeNotifier {
  ScienceReview(this._owner);
  static final instance =
      ScienceReview(() => NorieAccountService.instance.user?.id);
  final String? Function() _owner;
  SharedPreferences? _prefs;
  String? _loaded;
  final _records = <String, ReviewTiming>{};
  final _activity = ScienceActivity();
  final _results = <String, AnswerTotals>{};

  AnswerTotals? latest(String assessment) {
    _selectOwner();
    return _results[assessment];
  }

  ({int correct, int target}) dailyMission(Set<String> lessons,
      {DateTime? now}) {
    _selectOwner();
    final today = now ?? DateTime.now();
    final yesterday = DateTime(today.year, today.month, today.day - 1);
    final previous = _activity.correctOn(yesterday, lessons);
    return (
      correct: _activity.correctOn(today, lessons),
      target: (previous + 1).clamp(2, 5).toInt()
    );
  }

  Map<String, AnswerTotals> week({DateTime? now, bool previous = false}) {
    _selectOwner();
    return _activity.week(now ?? DateTime.now(), previous: previous);
  }

  void initialize(SharedPreferences prefs) {
    _prefs = prefs;
    _loaded = null;
  }

  String _selectOwner() {
    final key = 'norie.science.review.v1:${jsonEncode(_owner())}';
    if (key == _loaded) return key;
    _loaded = key;
    _records.clear();
    _results.clear();
    for (final line
        in _prefs?.getStringList('$key.results') ?? const <String>[]) {
      final fields = line.split('|');
      final score = fields.length == 3 ? int.tryParse(fields[1]) : null;
      final count = int.tryParse(fields.last);
      if (score == null ||
          count == null ||
          count < 1 ||
          score < 0 ||
          score > count) {
        debugPrint('Skipping malformed science assessment result.');
        continue;
      }
      _results[fields.first] = (correct: score, attempts: count);
    }
    try {
      _activity.restore(_prefs?.getStringList('$key.activity') ?? const []);
    } on FormatException catch (error) {
      debugPrint('Invalid science activity history: $error');
      _activity.restore(const []);
    }
    for (final line in _prefs?.getStringList(key) ?? const <String>[]) {
      final parts = line.split('|');
      final seen = parts.length == 3 ? DateTime.tryParse(parts[1]) : null;
      final stage = int.tryParse(parts.last);
      if (seen == null ||
          stage == null ||
          stage < 0 ||
          stage >= ReviewTiming.days.length) {
        debugPrint('Skipping malformed science review entry.');
        continue;
      }
      if (ReviewCard.byId.containsKey(parts.first) || lessonExamReplacements.containsKey(parts.first)) {
        _records[parts.first] = ReviewTiming(seen.toLocal(), stage);
      }
    }
    return key;
  }

  List<ReviewCard> due({DateTime? now, bool mistakesOnly = false}) {
    _selectOwner();
    final at = now ?? DateTime.now();
    final entries = _records.entries
      .where((entry) => ReviewCard.byId.containsKey(entry.key))
        .where(
            (e) => mistakesOnly ? e.value.stage == 0 : !e.value.due.isAfter(at))
        .toList()
      ..sort((a, b) => a.value.due.compareTo(b.value.due));
    return [for (final entry in entries) ReviewCard.byId[entry.key]!];
  }

  Future<void> record(String id, bool correct, {DateTime? now}) =>
      recordBatch({id: correct}, now: now);

  Future<void> recordBatch(Map<String, bool> answers,
      {DateTime? now, String? assessment}) async {
    final key = _selectOwner();
    final at = now ?? DateTime.now();
    for (final e in answers.entries) {
      final card = ReviewCard.byId[e.key];
      if (card == null) {
        debugPrint('Cannot schedule unknown science question: ${e.key}');
        continue;
      }
      final previous = _records[e.key] ?? ReviewTiming(at, 0);
      _records[e.key] = previous.answer(e.value, at);
      _activity.add(card.place.lesson.id, e.value, at);
    }
    if (assessment != null && answers.isNotEmpty) {
      _results[assessment] = (
        correct: answers.values.where((v) => v).length,
        attempts: answers.length
      );
    }
    final prefs = _prefs;
    final saves = [
      if (prefs != null) ...[
        if (assessment != null)
          prefs.setStringList('$key.results', [
            for (final e in _results.entries)
              '${e.key}|${e.value.correct}|${e.value.attempts}',
          ]),
        prefs.setStringList('$key.activity', _activity.encode()),
        prefs.setStringList(key, [
          for (final e in _records.entries)
            '${e.key}|${e.value.seen.toUtc().toIso8601String()}|${e.value.stage}',
        ]),
      ],
    ];
    notifyListeners();
    if ((await Future.wait(saves)).contains(false)) {
      throw StateError('Science review could not be saved on this device.');
    }
  }
}
