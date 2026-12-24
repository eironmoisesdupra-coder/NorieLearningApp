import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/features/study/domain/norie_study_models.dart';
import 'package:norie_learning/features/study/domain/offline_science.dart';

void main() {
  test('matches whole English requests and rejects unsupported contexts', () {
    const requests = {
      'How do I calculate DENSITY?': 'density',
      'Why does ICE float on water?': 'ice',
      'Explain diffusion in simple terms.': 'diffusion',
      'How does osmosis work?': 'osmosis',
      'How do plants make their own food?': 'photosynthesis',
      'What is mitosis?': 'mitosis',
      'Why do puddles dry up?': 'evaporation',
      'Can you explain average-speed?': 'speed',
    };
    requests.forEach((question, id) {
      expect(findScienceLesson(question)?.id, id, reason: question);
    });
    for (final question in [
      '',
      'population density',
      'speed of light',
      'ice cream',
      'diffusion models',
      'osmosis versus diffusion',
      'photosynthesis2'
    ]) {
      expect(findScienceLesson(question), isNull, reason: question);
      expect(scienceQuestions(flashcards: false, seed: 0, topic: question),
          isEmpty);
    }
  });

  test('topic practice shares stable concepts with full decks across modes',
      () {
    final quiz = scienceQuestions(flashcards: false, seed: 7);
    expect(quiz.map((q) => q.id).toSet(), hasLength(quiz.length));
    for (final lesson in scienceLessons) {
      expect(findScienceLesson(lesson.title), same(lesson));
      final cards =
          scienceQuestions(flashcards: true, seed: 19, topic: lesson.id);
      expect(
          cards.map((q) => q.prompt).toSet().length, greaterThanOrEqualTo(2));
      expect(cards.map((q) => q.id),
          quiz.where((q) => q.topicTag == lesson.id).map((q) => q.id));
      for (final (index, card) in cards.indexed) {
        expect(card.position, index);
        expect(card.kind, NorieStudyQuestionKind.flashcard);
        expect(card.options, isEmpty);
        expect(card.correctValues.single, isNotEmpty);
      }
    }
    for (final (index, question) in quiz.indexed) {
      expect(question.position, index);
      expect(question.kind, NorieStudyQuestionKind.singleSelect);
      expect(question.options.toSet(), hasLength(question.options.length));
      expect(question.options, contains(question.correctValues.single));
      expect(question.explanation, isNotEmpty);
      expect(question.sourceExcerpt, isNotEmpty);
    }
  });

  test('seeded calculations vary, replay exactly and grade the correct ratio',
      () {
    for (final topic in ['density', 'speed']) {
      final prompts = <String>{};
      final slots = <int>{};
      for (var seed = 0; seed < 32; seed++) {
        final quiz =
            scienceQuestions(flashcards: false, seed: seed, topic: topic);
        final q = quiz.first;
        expect(
            scienceQuestions(flashcards: false, seed: seed, topic: topic)
                .first
                .toMap(),
            q.toMap());
        final numbers = RegExp(r'\d+')
            .allMatches(q.prompt)
            .map((m) => int.parse(m[0]!))
            .toList();
        final unit = topic == 'density' ? 'g/cm³' : 'm/s';
        expect(q.correctValues.single, '${numbers[0] ~/ numbers[1]} $unit');
        prompts.add(q.prompt);
        slots.add(q.options.indexOf(q.correctValues.single));
      }
      expect(prompts.length, greaterThan(1));
      expect(slots.length, greaterThan(1));
    }
  });
}
