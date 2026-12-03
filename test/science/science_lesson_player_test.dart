import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/learning/presentation/science_tracks.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/domain/numeric_answer.dart';
import 'package:norie_learning/features/science/domain/science_lesson.dart';
import 'package:norie_learning/features/science/presentation/science_lesson_player.dart';

String typed(NumericKey key) {
  if (key.sigFigs != null) return key.answer.toStringAsPrecision(key.sigFigs!);
  if (key.form == NumberForm.scientific) {
    return key.answer.toStringAsExponential();
  }
  return key.answer.toString();
}

Future<void> tapText(WidgetTester tester, String text) async {
  final f = find.text(text).last;
  await tester.ensureVisible(f);
  await tester.pump();
  await tester.tap(f);
  await tester.pump();
}

Future<void> answer(WidgetTester tester, PracticeItem item,
    {bool right = true}) async {
  switch (item) {
    case ChoiceItem():
      final pick = right
          ? item.options[item.correct]
          : item.options[(item.correct + 1) % item.options.length];
      await tapText(tester, pick);
    case NumericItem():
      final field = find.byKey(const ValueKey('numeric-answer'));
      await tester.enterText(field, right ? typed(item.key) : '123456');
      await tapText(tester, 'Check');
  }
}

Future<void> next(WidgetTester tester) => tapText(tester, 'Continue');

Future<void> playLesson(WidgetTester tester, ScienceLesson l,
    {int masteryWrong = 0}) async {
  await next(tester); // hook
  await next(tester); // goals
  for (var i = 0; i < l.cards.length; i++) {
    await next(tester);
  }
  for (var i = 1; i < l.worked.steps.length; i++) {
    await tapText(tester, 'Next step');
  }
  expect(find.textContaining('Answer: ${l.worked.answer}'), findsOneWidget);
  await next(tester);
  await tapText(tester, 'Show a hint');
  expect(find.text(l.yourTurn.hints.first), findsOneWidget);
  await answer(tester, l.yourTurn.item);
  await next(tester);
  await next(tester); // mistakes
  await next(tester); // recap
  for (final item in l.practice) {
    await answer(tester, item);
    expect(find.text('Correct!'), findsOneWidget, reason: item.prompt);
    await next(tester);
  }
  for (var i = 0; i < l.mastery.length; i++) {
    await answer(tester, l.mastery[i], right: i >= masteryWrong);
    await next(tester);
  }
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  for (final l in Chemistry1Measurement.lessons) {
    testWidgets('${l.title}: a perfect run is mastered and earns XP once',
        (tester) async {
      await tester.runAsync(() {
        NorieProgression.instance.resetAsyncQueuesForTesting();
        return NorieProgression.instance.load();
      });
      final before = NorieProgression.instance.totalXp;
      await tester.pumpWidget(MaterialApp(
          theme: NorieTheme.dark,
          home: ScienceLessonPlayer(
              lesson: l,
              unitTitle: Chemistry1Measurement.unitTitle,
              accent: ScienceTrack.chemistry.accent)));
      await playLesson(tester, l);
      expect(find.text('Lesson mastered!'), findsOneWidget);
      final xp = (l.practice.length + l.mastery.length) * 10;
      expect(find.text('+$xp'), findsOneWidget);
      expect(NorieProgression.instance.totalXp, before + xp);
      expect(NorieProgression.instance.isTopicCompleted(l.id), isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('two mastery misses means complete but not mastered',
      (tester) async {
    await tester.runAsync(() {
      NorieProgression.instance.resetAsyncQueuesForTesting();
      return NorieProgression.instance.load();
    });
    const l = Chemistry1Measurement.density;
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: ScienceLessonPlayer(
            lesson: l,
            unitTitle: Chemistry1Measurement.unitTitle,
            accent: ScienceTrack.chemistry.accent)));
    await playLesson(tester, l, masteryWrong: 2);
    expect(find.text('Lesson complete'), findsOneWidget);
    expect(find.text('3/5'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('typos and wrong forms can be retried without losing the item',
      (tester) async {
    await tester.runAsync(() {
      NorieProgression.instance.resetAsyncQueuesForTesting();
      return NorieProgression.instance.load();
    });
    const l = Chemistry1Measurement.notation;
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: ScienceLessonPlayer(
            lesson: l,
            unitTitle: Chemistry1Measurement.unitTitle,
            accent: ScienceTrack.chemistry.accent)));
    await next(tester);
    await next(tester);
    for (var i = 0; i < l.cards.length; i++) {
      await next(tester);
    }
    for (var i = 1; i < l.worked.steps.length; i++) {
      await tapText(tester, 'Next step');
    }
    await next(tester);
    final field = find.byKey(const ValueKey('numeric-answer'));
    await tester.enterText(field, 'four point two');
    await tapText(tester, 'Check');
    expect(find.textContaining('Type a number'), findsOneWidget);
    await tester.enterText(field, '0.000042');
    await tapText(tester, 'Check');
    expect(find.textContaining('a × 10ⁿ'), findsOneWidget);
    await tester.enterText(field, '4.2 x 10^-5');
    await tapText(tester, 'Check');
    expect(find.text('Correct!'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Chemistry Grade 11 lists the courses; other fields stay soon',
      (tester) async {
    await tester.runAsync(() {
      NorieProgression.instance.resetAsyncQueuesForTesting();
      return NorieProgression.instance.load();
    });
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: const ScienceTrackScreen(track: ScienceTrack.chemistry)));
    await tester.pumpAndSettle();
    expect(find.text('Chemistry 1'), findsOneWidget);
    expect(find.text('Scientific Measurement'), findsOneWidget);
    for (final l in Chemistry1Measurement.lessons) {
      expect(find.textContaining(l.title), findsOneWidget, reason: l.title);
    }
    await tester.scrollUntilVisible(find.text('Chemistry 2'), 300,
        scrollable: find.byType(Scrollable).first);
    expect(find.text('Gases'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Grade 12'), -300,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Grade 12'));
    await tester.pumpAndSettle();
    expect(find.text('Chemistry 3'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('College'), -300,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('College'));
    await tester.pumpAndSettle();
    expect(find.text('New lessons coming soon'), findsOneWidget);
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: const ScienceTrackScreen(track: ScienceTrack.physics)));
    await tester.pumpAndSettle();
    expect(find.text('New lessons coming soon'), findsOneWidget);
    expect(find.text('Chemistry 1'), findsNothing);
  });

  for (final l in Chemistry1Measurement.lessons) {
    testWidgets('${l.title} fits a 320px phone at 160 percent text',
        (tester) async {
      await tester.runAsync(() {
        NorieProgression.instance.resetAsyncQueuesForTesting();
        return NorieProgression.instance.load();
      });
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(MaterialApp(
          theme: NorieTheme.dark,
          builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.6)),
              child: child!),
          home: ScienceLessonPlayer(
              lesson: l,
              unitTitle: Chemistry1Measurement.unitTitle,
              accent: ScienceTrack.chemistry.accent)));
      for (var i = 0; i < 2 + l.cards.length; i++) {
        expect(tester.takeException(), isNull, reason: 'screen $i');
        await next(tester);
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
