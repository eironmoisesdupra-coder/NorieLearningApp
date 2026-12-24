import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fsrs/fsrs.dart' as fsrs;
import 'package:norie_learning/features/study/data/norie_study_offline_store.dart';
import 'package:norie_learning/features/study/data/quiz_generation/native_quiz_repository.dart';
import 'package:norie_learning/features/study/domain/norie_study_models.dart';
import 'package:norie_learning/features/study/domain/quiz_generation/quiz_generation.dart';
import 'package:norie_learning/features/study/presentation/offline_study_screen.dart';
import 'package:norie_learning/features/study/presentation/study_set_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  final store = NorieStudyOfflineStore('alice');
  final repo = NativeQuizRepository(store: store, stillCurrent: () => true);

  test('science quiz schedules mistakes earlier, stays local and pays once',
      () async {
    final set = await repo.science(flashcards: false, topic: 'density');
    final reopened =
        await repo.science(flashcards: false, topic: 'What is density?');
    expect(reopened.toMap(), set.toMap());
    expect(reopened.isOfflineScience, isTrue);
    final a = set.questions.first, b = set.questions.last;
    final answers = [
      NorieStudyAnswer(
          question: a,
          response: a.options.firstWhere((o) => !a.correctValues.contains(o)),
          correct: false),
      NorieStudyAnswer(
          question: b, response: b.correctValues.single, correct: true),
    ];
    await expectLater(
        store.recordAttempt(
            studySet: reopened, answers: [answers.first, answers.first]),
        throwsStateError);
    expect(await store.reviewCards(set.id), isEmpty);
    final first =
        await store.recordAttempt(studySet: reopened, answers: answers);
    expect(first.xpAwarded, 25);
    final cards = await NorieStudyOfflineStore('alice').reviewCards(set.id);
    expect(cards[a.id]!.due.isBefore(cards[b.id]!.due), isTrue);
    expect(await NorieStudyOfflineStore('bob').reviewCards(set.id), isEmpty);
    expect(await NorieStudyOfflineStore('bob').getSet(set.id), isNull);
    final due = await store.reviewCard(set.id, a.id, fsrs.Rating.good);
    expect((await store.reviewCards(set.id))[a.id]!.due, due);
    expect(
        (await store.recordAttempt(studySet: set, answers: answers)).xpAwarded,
        0);
    expect(await store.pendingAttempts(), isEmpty);
    await store.removeSet(set.id);
    expect(await store.reviewCards(set.id), isEmpty);
  });

  test('stale learner and unknown topic cannot create a deck', () async {
    var current = true;
    final pending =
        NativeQuizRepository(store: store, stillCurrent: () => current)
            .science(flashcards: true);
    current = false;
    await expectLater(pending, throwsStateError);
    await expectLater(repo.science(flashcards: false, topic: 'games'),
        throwsA(isA<QuizGenerationFailure>()));
    expect(await store.listSets(), isEmpty);
  });

  test('flashcards save separately without automatic scoring', () async {
    final deck = await repo.science(flashcards: true);
    expect(deck.id, isNot((await repo.science(flashcards: false)).id));
    expect((await store.getSet(deck.id))!.questions, hasLength(16));
    final result = await store.recordAttempt(studySet: deck, answers: [
      NorieStudyAnswer(
          question: deck.questions.first, response: '', correct: true)
    ]);
    expect(result.xpAwarded, 0);
    expect(await store.reviewCards(deck.id), isEmpty);
  });

  testWidgets('narrow screen finds a lesson, opens its deck and quotes notes',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(
        home: MediaQuery(
            data: MediaQueryData(
                disableAnimations: true, textScaler: TextScaler.linear(1.3)),
            child: OfflineStudyScreen())));
    Future<void> tap(String label) async {
      final target = find.text(label);
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tester.enterText(find.byType(TextField), 'What is density?');
    await tap('Find lesson');
    expect(find.text('Common mix-up'), findsOneWidget);
    await tap('Open quiz');
    expect(find.byType(StudySetScreen), findsOneWidget);
    expect(find.textContaining('Exact arithmetic'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tap('My notes');
    await tester.enterText(
        find.byType(TextField).first, 'Plants absorb sunlight.');
    await tester.enterText(
        find.byType(TextField).last, 'What do plants absorb?');
    await tap('Find passage');
    expect(find.byType(SelectableText), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
