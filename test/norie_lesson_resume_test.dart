import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/progression/norie_lesson_journey.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/presentation/science_lesson_player.dart';
import 'package:norie_learning/features/home/presentation/home_screen.dart';
import 'package:norie_learning/features/home/presentation/norie_welcome_card.dart';
import 'package:norie_learning/core/mascot/tutorial/norie_tutorial_overlay.dart';

void main() {
  final journey = NorieLessonJourney.instance;
  setUp(() async {
    // A completed singleton Future can retain the preceding test's frozen
    // FakeAsync zone. Recreate only its drained queues in this fixture's zone.
    NorieLessonJourney.instance.resetAsyncQueuesForTesting();
    NorieProgression.instance.resetAsyncQueuesForTesting();
    SharedPreferences.setMockInitialValues({});
    await journey.reset();
  });
  testWidgets('new learner chooses learning without fictional progress',
      (tester) async {
    int? selected;
    await tester.pumpWidget(MaterialApp(
        home: HomeScreen(
      embedded: true,
      onTabSelected: (value) => selected = value,
    )));
    await tester.pump();
    expect(
        tester
            .widget<NorieTutorialEntry>(find.byType(NorieTutorialEntry))
            .autoStart,
        isFalse);
    await tester.scrollUntilVisible(find.text('Browse lessons'), 250);
    // Built is not the same as on screen: bring the button fully into view.
    await tester.ensureVisible(find.text('Browse lessons'));
    await tester.pump();
    expect(find.text('72%'), findsNothing);
    await tester.tap(find.text('Browse lessons'));
    expect(selected, 1);
    await tester.pumpWidget(const SizedBox());
  });
  testWidgets('welcome is actionable and dismissal survives reconstruction',
      (tester) async {
    var opened = false;
    Widget app() => MaterialApp(
        home:
            Scaffold(body: NorieWelcomeCard(onLearnTap: () => opened = true)));
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.text('Start in three steps'), findsOneWidget);
    await tester.tap(find.text('Explore subjects'));
    expect(opened, isTrue);
    await tester.tap(find.byTooltip('Dismiss welcome'));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.text('Start in three steps'), findsNothing);
  });
  testWidgets('home resumes the latest Science lesson at its saved screen',
      (tester) async {
    const lesson = Chemistry1Measurement.density;
    final steps = 2 +
        lesson.cards.length +
        4 +
        lesson.practice.length +
        lesson.mastery.length +
        1;
    await tester.runAsync(() => journey.replaceState({
          ...NorieLessonJourney.emptyState,
          'science': {'lesson_id': lesson.id, 'step': 3, 'steps': steps},
          'science_newest': true,
        }));
    await tester
        .pumpWidget(const MaterialApp(home: HomeScreen(embedded: true)));
    // The Continue card and Norie's mentor both offer to resume it.
    final resume = find.text('Resume lesson').first;
    await tester.scrollUntilVisible(resume, 250);
    await tester.ensureVisible(resume);
    await tester.pump();
    expect(find.text(lesson.title), findsWidgets);
    expect(find.text('Resume lesson'), findsNWidgets(2));
    await tester.tap(resume);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    expect(
        tester
            .widget<ScienceLessonPlayer>(find.byType(ScienceLessonPlayer))
            .lesson
            .id,
        lesson.id);
    expect(find.text('LEARN 2/${lesson.cards.length}'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await _drainPersistence(tester, journey.flush());
  });
}

// Persistence can enqueue callbacks in the widget fake clock. Keep pumping that
// clock until completion instead of waiting in runAsync, which suspends it.
Future<void> _drainPersistence(
    WidgetTester tester, Future<dynamic> operation) async {
  var completed = false;
  Object? error;
  operation.then((_) => completed = true, onError: (Object value) {
    error = value;
    completed = true;
  });
  for (var i = 0; i < 100 && !completed; i++) {
    await tester.pump(const Duration(milliseconds: 10));
    // Queues initialized by setUp may also own real-zone callbacks.
    await tester
        .runAsync(() => Future<void>.delayed(const Duration(milliseconds: 1)));
  }
  expect(completed, isTrue,
      reason: 'Persistence must finish while the fake clock runs');
  if (error != null) throw error!;
}
