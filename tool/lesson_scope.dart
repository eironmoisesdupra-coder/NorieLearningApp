import 'dart:convert';
import 'dart:io';

import 'package:norie_learning/features/science/data/chemistry_catalog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/features/science/data/science_extensions.dart';
import 'package:norie_learning/features/science/data/science_review.dart';
import 'package:norie_learning/features/science/domain/science_lesson.dart';

void main() {
  test('Export the active lesson and assessment worksheet', exportWorksheet);
}

void exportWorksheet() {
  final rows = [
    for (final place in ScienceCatalog.places.values) review(place.lesson)
  ];
  File('build/lesson-scope.json').writeAsStringSync(jsonEncode(rows));
  expect(rows, isNotEmpty);
}

Map<String, Object> review(ScienceLesson lesson) {
  final extension = lessonCase(lesson.id);
  final taught = [
    lesson.title,
    ...lesson.goals,
    lesson.hook,
    lesson.guess?.reveal,
    for (final card in lesson.cards) ...[
      card.title,
      card.body,
      ...card.diagram,
      card.figure?.caption,
      card.quickCheck?.answer
    ],
    lesson.worked.problem,
    ...lesson.worked.steps,
    lesson.worked.answer,
    ...lesson.yourTurn.hints,
    for (final mistake in lesson.mistakes) mistake.right,
    lesson.recap,
    ...?lesson.cheatSheet?.formulas,
    ...?lesson.cheatSheet?.tips,
  ].whereType<Object>().join(' ');
  final pools = {
    'guided': [lesson.yourTurn.item],
    'practice': lesson.practice,
    'mastery': lesson.mastery,
    'daily': lesson.daily,
    'speed': lesson.speed,
    'exam': [
      for (final card in ReviewCard.byId.values)
        if (card.id.startsWith('${lesson.id}:exam:')) card.item,
    ]
  };
  final questions = [
    for (final pool in pools.entries)
      for (final item in pool.value)
        {
          'pool': pool.key,
          'prompt': item.prompt,
          'answer': item is ChoiceItem ? item.options[item.correct] : '',
          'why': item.explanation
        }
  ];
  return {
    'id': lesson.id,
    'title': lesson.title,
    'goals': lesson.goals,
    'cards': [for (final card in lesson.cards) card.title],
    'taught': taught,
    'questions': questions,
    'case': extension?.title ?? '',
    'separateTopic': independentCaseTopics[lesson.id] ?? '',
    'reason': extension?.reasoning ?? '',
    'fact': lesson.cheatSheet?.funFact ?? ''
  };
}
