import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/product/norie_product_focus.dart';
import 'package:norie_learning/core/progression/norie_lesson_journey.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/content/data/norie_foundation_curriculum.dart';
import 'package:norie_learning/features/learning/presentation/learn_continue_card.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/data/chemistry_catalog.dart';
import 'package:norie_learning/features/science/domain/science_lesson.dart';
import 'package:norie_learning/features/science/presentation/science_lesson_player.dart';

int stepsOf(ScienceLesson l) =>
    2 + l.cards.length + 4 + l.practice.length + l.mastery.length + 1;

int firstPractice(ScienceLesson l) => 2 + l.cards.length + 4;

Future<void> seed(WidgetTester tester, Map<String, dynamic> state) =>
    tester.runAsync(() async {
      NorieLessonJourney.instance.resetAsyncQueuesForTesting();
      await NorieLessonJourney.instance
          .replaceState({...NorieLessonJourney.emptyState, ...state});
    });

/// Lets writes queued inside the fake clock run. The next test's [seed]
/// resets the write queue, so nothing waits on this zone afterwards.
Future<void> drain(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump();
  }
}

Future<void> showCard(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(
      theme: NorieTheme.dark,
      home: Scaffold(
          body: SingleChildScrollView(
              child: LearnContinueCard(onChooseSubject: () {})))));
  await tester.pump();
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    NorieProgression.instance.resetAsyncQueuesForTesting();
    await NorieProgression.instance.load();
  });

  final density = Chemistry1Measurement.lessons.first;
  final second = Chemistry1Measurement.lessons[1];

  group('journey Science bookmark', () {
    test('round-trips through export and validation', () {
      final state = NorieLessonJourney.validateState({
        ...NorieLessonJourney.emptyState,
        'science': {'lesson_id': density.id, 'step': 3, 'steps': 20},
        'science_newest': true,
      });
      expect(
          state['science'], {'lesson_id': density.id, 'step': 3, 'steps': 20});
      expect(state['science_newest'], isTrue);
      // Old backups without the field still validate and export unchanged.
      expect(
          NorieLessonJourney.validateState(NorieLessonJourney.emptyState)
              .containsKey('science'),
          isFalse);
    });

    test('rejects malformed bookmarks', () {
      for (final bad in [
        {'lesson_id': '', 'step': 0, 'steps': 5},
        {'lesson_id': 'x', 'step': 5, 'steps': 5},
        {'lesson_id': 'x', 'step': -1, 'steps': 5},
        {'lesson_id': 'x', 'step': 0, 'steps': 5, 'extra': 1},
        'x',
      ]) {
        expect(
            () => NorieLessonJourney.validateState(
                {...NorieLessonJourney.emptyState, 'science': bad}),
            throwsFormatException,
            reason: '$bad');
      }
    });

    test('opening a reading lesson afterwards makes it the newest', () async {
      final journey = NorieLessonJourney.instance;
      journey.resetAsyncQueuesForTesting();
      await journey.reset();
      journey.openScienceLesson(density.id, step: 2, steps: 20);
      expect(journey.scienceIsNewest, isTrue);
      final topic = NorieFoundationCurriculum.topicsFor('Science', 'g1').first;
      journey.openTopic(topic.id);
      expect(journey.scienceIsNewest, isFalse);
      expect(journey.scienceLesson?.step, 2);
      await journey.flush();
      await journey.load();
      expect(journey.scienceLesson?.lessonId, density.id);
      expect(journey.scienceIsNewest, isFalse);
    });
  });

  testWidgets('player bookmarks the lesson on open and on each Continue',
      (tester) async {
    await seed(tester, {});
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: ScienceLessonPlayer(
            lesson: density,
            unitTitle: Chemistry1Measurement.unitTitle,
            accent: Colors.purple)));
    await tester.pump();
    final journey = NorieLessonJourney.instance;
    expect(journey.scienceLesson?.lessonId, density.id);
    expect(journey.scienceLesson?.step, 0);
    expect(journey.scienceLesson?.steps, stepsOf(density));
    await tester.tap(find.text(density.guess!.options.first));
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(journey.scienceLesson?.step, 1);
    await tester.pumpWidget(const SizedBox.shrink());
    await drain(tester);
  });

  testWidgets('card resumes the latest Science lesson at the saved screen',
      (tester) async {
    await seed(tester, {
      'science': {
        'lesson_id': density.id,
        'step': 3,
        'steps': stepsOf(density)
      },
      'science_newest': true,
    });
    await showCard(tester);
    expect(find.text(density.title), findsOneWidget);
    expect(find.text('Chemistry 1 · Scientific Measurement'), findsOneWidget);
    final resume = find.widgetWithText(FilledButton, 'Resume lesson');
    expect(resume, findsOneWidget);
    await tester.tap(resume);
    await tester.pumpAndSettle();
    expect(find.byType(ScienceLessonPlayer), findsOneWidget);
    expect(find.text('LEARN 2/${density.cards.length}'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await drain(tester);
  });

  testWidgets('a bookmark inside practice restarts practice from item 1',
      (tester) async {
    await seed(tester, {
      'science': {
        'lesson_id': density.id,
        'step': firstPractice(density) + 2,
        'steps': stepsOf(density),
      },
      'science_newest': true,
    });
    await showCard(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Resume lesson'));
    await tester.pumpAndSettle();
    expect(find.text('PRACTICE 1/${density.practice.length}'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await drain(tester);
  });

  testWidgets('a finished lesson points to the next lesson', (tester) async {
    await seed(tester, {
      'science': {
        'lesson_id': density.id,
        'step': stepsOf(density) - 1,
        'steps': stepsOf(density),
      },
      'science_newest': true,
    });
    await showCard(tester);
    expect(find.text('Up next'), findsOneWidget);
    expect(find.text(second.title), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Start next lesson'));
    await tester.pumpAndSettle();
    expect(
        tester
            .widget<ScienceLessonPlayer>(find.byType(ScienceLessonPlayer))
            .lesson
            .id,
        second.id);
    await tester.pumpWidget(const SizedBox.shrink());
    await drain(tester);
  });

  testWidgets('a removed lesson id falls back without crashing',
      (tester) async {
    await seed(tester, {
      'science': {'lesson_id': 'chem1.gone', 'step': 1, 'steps': 5},
      'science_newest': true,
    });
    await showCard(tester);
    expect(find.text('Your first lesson awaits'), findsOneWidget);
  });

  test('catalog locate finds neighbours', () {
    final place = ChemistryCatalog.locate(density.id)!;
    expect(place.course.title, 'Chemistry 1');
    expect(place.next?.lesson.id, second.id);
    expect(ChemistryCatalog.locate('nope'), isNull);
    final last = ChemistryCatalog.allLessons.last;
    expect(ChemistryCatalog.locate(last.id)!.next, isNull);
  });

  testWidgets('store build hides the old reading bookmark', (tester) async {
    final topic = NorieFoundationCurriculum.topicsFor('Science', 'g1').first;
    await seed(tester, {'last_topic_id': topic.id});
    await showCard(tester);
    expect(find.text(topic.title), findsNothing);
    expect(find.text('Your first lesson awaits'), findsOneWidget);
    expect(
        find.text('Start with ${density.title} · Chemistry 1'), findsOneWidget);
  }, skip: !NorieProductFocus.scienceOnly);

  testWidgets('full build shows whichever lesson was opened last',
      (tester) async {
    final topic = NorieFoundationCurriculum.topicsFor('Science', 'g1').first;
    await seed(tester, {
      'last_topic_id': topic.id,
      'science': {
        'lesson_id': density.id,
        'step': 2,
        'steps': stepsOf(density)
      },
      'science_newest': false,
    });
    await showCard(tester);
    expect(find.text(topic.title), findsOneWidget);
    await tester.runAsync(() {
      NorieLessonJourney.instance
          .openScienceLesson(density.id, step: 2, steps: stepsOf(density));
      return NorieLessonJourney.instance.flush();
    });
    await tester.pump();
    expect(find.text(density.title), findsOneWidget);
    await drain(tester);
  }, skip: NorieProductFocus.scienceOnly);
}
