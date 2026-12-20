import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/mascot/norie2d/norie_2d.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/learning/presentation/science_tracks.dart';
import 'package:norie_learning/features/learning/presentation/anatomy_atlas_screen.dart';
import 'package:norie_learning/features/learning/domain/anatomy_atlas_catalog.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/data/chemistry_catalog.dart';
import 'package:norie_learning/features/science/domain/numeric_answer.dart';
import 'package:norie_learning/features/science/domain/science_lesson.dart';
import 'package:norie_learning/features/science/presentation/science_lesson_player.dart';
import 'package:norie_learning/features/science/presentation/science_identity.dart';
import 'package:norie_learning/features/science/presentation/science_visuals.dart';

String typed(NumericKey key) {
  if (key.sigFigs != null) return key.answer.toStringAsPrecision(key.sigFigs!);
  if (key.form == NumberForm.scientific) {
    return key.answer.toStringAsExponential();
  }
  return key.answer.toString();
}

Future<void> tapText(WidgetTester tester, String text) async {
  final f = find.text(text).last;
  // A focused text field scrolls itself into view with a short animation;
  // let it finish so the tap lands where the target ends up.
  await tester.pump(const Duration(milliseconds: 400));
  await tester.ensureVisible(f);
  await tester.pump();
  await tester.tap(f);
  await tester.pump();
  final e = tester.takeException();
  if (e != null) throw StateError('after tapping $text: $e');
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

/// Makes the hook-screen guess (any option is fine) and checks the reveal.
Future<void> pickGuess(WidgetTester tester, ScienceLesson l) async {
  final guess = l.guess!;
  expect(find.text('Make a guess first'), findsOneWidget);
  await tapText(tester, guess.options.last);
  expect(find.text(guess.reveal), findsOneWidget);
}

Future<void> playLesson(WidgetTester tester, ScienceLesson l,
    {int masteryWrong = 0}) async {
  await pickGuess(tester, l);
  await next(tester); // hook
  await next(tester); // goals
  for (var i = 0; i < l.cards.length; i++) {
    final check = l.cards[i].quickCheck;
    if (check != null) {
      await tapText(tester, 'Think, then reveal');
      expect(find.text(check.answer), findsOneWidget);
    }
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
  final sheet = l.cheatSheet!;
  expect(find.text('Your cheat sheet'), findsOneWidget);
  expect(find.text(sheet.tips.first), findsOneWidget);
  await tapText(tester, 'I’m ready: start practice');
  for (var i = 0; i < l.practice.length; i++) {
    final item = l.practice[i];
    await answer(tester, item);
    expect(find.text('Correct!'), findsOneWidget, reason: item.prompt);
    expect(find.text('+10 XP'), findsOneWidget);
    if (i >= 1) expect(find.text('${i + 1} in a row'), findsOneWidget);
    await next(tester);
  }
  for (var i = 0; i < l.mastery.length; i++) {
    await answer(tester, l.mastery[i], right: i >= masteryWrong);
    await next(tester);
  }
}

void main() {
  testWidgets('Lunar phases follow the orbit only on the explanation card',
      (tester) async {
    final cards = ScienceCatalog.places['earth4.solar.geometry']!.lesson.cards;
    expect(cards.first.visual, isNull);
    expect(cards[1].visual, 'moon-phases');
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: MediaQuery(
      data: const MediaQueryData(
          textScaler: TextScaler.linear(1.6), disableAnimations: true),
      child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ScienceVisual(cards[1].visual!,
              accent: ScienceIdentity.astronomy.accent)),
    ))));
    for (final percent in [50, 85, 100, 85, 50, 15, 0, 15]) {
      expect(find.textContaining('· $percent% lit'), findsOneWidget);
      await tester.tap(find.byTooltip('Next phase'));
      await tester.pumpAndSettle();
    }
    expect(find.text('First quarter · 50% lit'), findsOneWidget);
    await tester.tap(find.byTooltip('Previous phase'));
    await tester.pumpAndSettle();
    expect(find.text('Waxing crescent · 15% lit'), findsOneWidget);
  });

  test('Astronomy belongs to Earth & Space and has a distinct accent', () {
    final astronomy = ScienceCatalog.places['earth4.stars.hr']!;
    expect(astronomy.category, 'Earth & Space');
    expect(ScienceIdentity.resolve(astronomy.category, astronomy.lesson.id),
        ScienceIdentity.astronomy);
    expect(ScienceTrack.values, hasLength(4));
    expect({
      ...ScienceTrack.values.map((track) => track.accent),
      ScienceIdentity.astronomy.accent
    }, hasLength(5));
  });

  testWidgets('Changing equal cube volumes scales mass but not density',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
            body: SingleChildScrollView(
                child: ScienceVisual('density-cubes',
                    accent: NorieColors.cyan)))));
    expect(find.text('2.70 g'), findsOneWidget);
    expect(find.text('19.3 g'), findsOneWidget);
    await tester.drag(find.byType(Slider), const Offset(850, 0));
    await tester.pumpAndSettle();
    expect(find.text('Volume of each cube: 8 cm³'), findsOneWidget);
    expect(find.text('21.6 g'), findsOneWidget);
    expect(find.text('154 g'), findsOneWidget);
    expect(find.text('2.70 g/cm³'), findsOneWidget);
    expect(find.text('19.3 g/cm³'), findsOneWidget);
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('kidney lesson targets the left kidney in the urinary atlas',
      (tester) async {
    final catalog = (await tester.runAsync(AnatomyAtlasCatalog.load))!;
    final p = ScienceCatalog.locate('bio2.regulation.kidney')!;
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: ScienceLessonPlayer(
          lesson: p.lesson,
          unitTitle: p.unit.title,
          category: p.category,
          accent: Colors.teal,
        )));
    await pickGuess(tester, p.lesson);
    await next(tester);
    await next(tester);
    await tapText(tester, 'Explore the left kidney in 3D');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    final atlas =
        tester.widget<AnatomyAtlasScreen>(find.byType(AnatomyAtlasScreen));
    final target =
        catalog.structures.singleWhere((s) => s.id == atlas.initialStructureId);
    expect(target.name, 'Left kidney');
    expect(target.systems, contains(atlas.initialSystems.single.name));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final branch in ScienceCatalog.branches.keys) {
    final place = ScienceCatalog.places.values.firstWhere((p) =>
        p.category == branch &&
        p.unit.title != Chemistry1Measurement.unitTitle);
    testWidgets(
        '$branch lesson plays offline and records the right field on a narrow phone',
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
          home: ScienceLessonPlayer(
              lesson: place.lesson,
              category: branch,
              unitTitle: place.unit.title,
              accent: ScienceTrack.forCategory(branch).accent)));
      await playLesson(tester, place.lesson);
      expect(find.text('Lesson mastered!'), findsOneWidget);
      expect(
          NorieProgression.instance
              .masteryFor(category: branch, topic: place.lesson.title)
              ?.accuracy,
          1);
      expect(
          NorieProgression.instance.isTopicCompleted(place.lesson.id), isTrue);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  for (final l in Chemistry1Measurement.lessons) {
    testWidgets('${l.title}: a perfect run is mastered and earns XP once',
        (tester) async {
      await tester.runAsync(() {
        NorieProgression.instance.resetAsyncQueuesForTesting();
        return NorieProgression.instance.load();
      });
      final progression = NorieProgression.instance;
      final forceLevelUp = l == Chemistry1Measurement.lessons.first;
      if (forceLevelUp) {
        final rank = progression.snapshot;
        final gap = rank.xpRequiredForNextLevel - rank.xpIntoLevel;
        if (gap > 1) progression.addXp(gap - 1);
      }
      final before = progression.totalXp;
      final previousLevel = progression.snapshot.level;
      await tester.pumpWidget(MaterialApp(
          theme: NorieTheme.dark,
          home: ScienceLessonPlayer(
              lesson: l,
              unitTitle: Chemistry1Measurement.unitTitle,
              accent: ScienceTrack.chemistry.accent)));
      await playLesson(tester, l);
      expect(find.text('Lesson mastered!'), findsOneWidget);
      expect(find.byKey(const ValueKey('stars-3')), findsOneWidget);
      expect(
          find.text(
              'Best streak: ${l.practice.length + l.mastery.length} in a row'),
          findsOneWidget);
      final xp = (l.practice.length + l.mastery.length) * 10;
      expect(find.text('+$xp'), findsOneWidget);
      expect(NorieProgression.instance.totalXp, before + xp);
      final rank = progression.snapshot;
      if (forceLevelUp) expect(rank.level, greaterThan(previousLevel));
      if (rank.level > previousLevel) {
        expect(find.text('Level up! ${rank.level} · ${rank.title}'),
            findsOneWidget);
      } else {
        expect(find.textContaining('Level up!'), findsNothing);
      }
      expect(NorieProgression.instance.isTopicCompleted(l.id), isTrue);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('Norie hops for a right answer and winces for a wrong one',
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
    await pickGuess(tester, l);
    await next(tester);
    await next(tester);
    for (var i = 0; i < l.cards.length; i++) {
      if (l.cards[i].quickCheck != null) {
        await tapText(tester, 'Think, then reveal');
      }
      await next(tester);
    }
    for (var i = 1; i < l.worked.steps.length; i++) {
      await tapText(tester, 'Next step');
    }
    await next(tester);
    await answer(tester, l.yourTurn.item, right: false);
    await tester.pump(const Duration(milliseconds: 400));
    Norie2D norie() => tester
        .widget<Norie2D>(find.byKey(const ValueKey('lesson-check-norie')));
    expect(norie().action, Norie2DAction.oops);
    expect(
        tester
            .state<Norie2DState>(
                find.byKey(const ValueKey('lesson-check-norie')))
            .pose
            .eyes,
        Norie2DEyes.oops);
    await next(tester);
    await next(tester);
    await tapText(tester, 'I’m ready: start practice');
    await answer(tester, l.practice.first);
    await tester.pump(const Duration(milliseconds: 300));
    expect(norie().action, Norie2DAction.cheer);
    await tester.pumpWidget(const SizedBox.shrink());
  });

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
    await tapText(tester, 'Review missed mastery questions (2)');
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(ExpansionTile), findsOneWidget);
    expect(
        l.mastery.where((item) => find.text(item.prompt).evaluate().isNotEmpty),
        hasLength(2));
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
    await pickGuess(tester, l);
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

  testWidgets(
      'Chemistry separates available courses from planned college units',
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
    expect(find.text(ChemistryCatalog.collegeNote), findsOneWidget);
    expect(find.text('Inorganic Chemistry'), findsOneWidget);
    expect(find.text('Coming soon · 4 lessons planned'), findsWidgets);
    await tester.tap(find.text('Atomic Structure & Periodicity'));
    await tester.pumpAndSettle();
    expect(find.text('1. Quantum numbers and electron configurations'),
        findsOneWidget);
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: const ScienceTrackScreen(track: ScienceTrack.physics)));
    await tester.pumpAndSettle();
    expect(find.textContaining('Available now ·'), findsOneWidget);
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
      await playLesson(tester, l);
      expect(tester.takeException(), isNull);
      await tapText(tester, 'Open cheat sheet');
      await tester.pumpAndSettle();
      expect(find.text('Did you know?'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('lesson list opens a cheat sheet without starting the lesson',
      (tester) async {
    await tester.runAsync(() {
      NorieProgression.instance.resetAsyncQueuesForTesting();
      return NorieProgression.instance.load();
    });
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: const ScienceTrackScreen(track: ScienceTrack.chemistry)));
    await tester.pumpAndSettle();
    const l = Chemistry1Measurement.density;
    final bookmark = find.byTooltip('Cheat sheet: ${l.title}');
    await tester.ensureVisible(bookmark);
    await tester.pump();
    await tester.tap(bookmark.hitTestable());
    await tester.pumpAndSettle();
    expect(find.byType(ScienceLessonPlayer), findsNothing);
    expect(find.text('Key formulas'), findsOneWidget);
    expect(find.text('d = m ÷ V'), findsOneWidget);
    expect(find.text(l.cheatSheet!.funFact!), findsOneWidget);
  });
}
