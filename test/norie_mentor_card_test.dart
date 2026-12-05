import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/progression/norie_lesson_journey.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/widgets/norie_mentor_card.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/presentation/science_lesson_player.dart';

void main() {
  testWidgets(
      'mentor opens the suggested Science lesson and ignores stale learners',
      (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await tester.runAsync(() async {
      // Queues must be created in the real zone that awaits them.
      NorieProgression.instance.resetAsyncQueuesForTesting();
      NorieLessonJourney.instance.resetAsyncQueuesForTesting();
      await NorieProgression.instance.load();
      await NorieLessonJourney.instance.reset();
    });
    const lesson = Chemistry1Measurement.density;
    final before = NorieProgression.instance.exportCloudState();
    await tester.pumpWidget(MaterialApp(
        builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.6)),
            child: child!),
        home: const Scaffold(
            body: SingleChildScrollView(child: NorieMentorCard()))));
    await tester.pump();
    expect(find.text('Start a small discovery'), findsOneWidget);
    expect(find.textContaining(lesson.title), findsWidgets);
    final stale = tester
        .widget<FilledButton>(find.byKey(const ValueKey('mentor-primary')))
        .onPressed!;

    // Another learner's state replaces the journey: the old button is stale.
    await tester.runAsync(() {
      NorieLessonJourney.instance.resetAsyncQueuesForTesting();
      return NorieLessonJourney.instance.reset();
    });
    await tester.pump();
    stale();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(ScienceLessonPlayer), findsNothing);

    // The current button opens the suggested lesson without awarding XP.
    await tester.ensureVisible(find.text('Start lesson'));
    await tester.pump();
    await tester.tap(find.text('Start lesson'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(
        tester
            .widget<ScienceLessonPlayer>(find.byType(ScienceLessonPlayer))
            .lesson
            .id,
        lesson.id);
    expect(NorieProgression.instance.exportCloudState()['total_xp'],
        before['total_xp']);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
