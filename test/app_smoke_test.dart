import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/app/norie_app.dart';
import 'package:norie_learning/core/mascot/help/norie_help_sheet.dart';
import 'package:norie_learning/core/mascot/norie2d/norie_2d.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/widgets/science_scene.dart';
import 'package:norie_learning/features/challenge/presentation/challenge_quiz_screen.dart';
import 'package:norie_learning/features/onboarding/presentation/science_welcome.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/presentation/science_lesson_player.dart';
import 'package:norie_learning/features/navigation/presentation/main_shell.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final name in [
      'xyz.luan/audioplayers.global',
      'xyz.luan/audioplayers'
    ]) {
      messenger.setMockMethodCallHandler(MethodChannel(name), (call) async {
        if (call.method == 'create') {
          final player = call.arguments['playerId'];
          messenger.setMockMethodCallHandler(
              MethodChannel('xyz.luan/audioplayers/events/$player'),
              (_) async => null);
        }
        return null;
      });
    }
    NorieProgression.instance.resetAsyncQueuesForTesting();
    SharedPreferences.setMockInitialValues({
      'norie.totalXp': 0,
      'norie.tutorial.home.v1.complete': false,
    });
    await NorieProgression.instance.load();
  });

  Future<void> finishWelcome(WidgetTester tester, String label) async {
    final button = find.text(label);
    await tester.ensureVisible(button);
    await tester.runAsync(() async {
      await tester.tap(button);
      await NorieProgression.instance
          .flushPendingSaves()
          .timeout(const Duration(seconds: 5));
    });
    await tester.pump();
  }

  testWidgets(
      'welcome personalizes a small phone science plan and offers a tour',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    bool? tour;
    await tester.pumpWidget(MaterialApp(
        theme: ThemeData.dark(),
        home: ScienceWelcome(onEnter: (value) => tour = value)));
    Future<void> tap(String label) async {
      await tester.ensureVisible(find.text(label));
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    await tap('Get started');
    await tester.enterText(find.byType(TextField), 'Sam');
    await tap('Continue');
    await tap('Grade 12');
    await tap('Continue');
    await tap('Physics');
    expect(tester.widget<ScienceScene>(find.byType(ScienceScene)).sky,
        ScienceSky.physics);
    await tap('Continue');
    await tap('Casual · 5 min');
    await tap('Continue');
    await tap('Maybe later');
    expect(find.text('Welcome, Sam!'), findsOneWidget);
    expect(find.text('Grade 12 · Physics · 5 min a day'), findsOneWidget);
    await finishWelcome(tester, 'Tour my dashboard');
    expect(tour, isTrue);
    expect(NorieProgression.instance.totalXp, 50);
  });

  for (final mode in [NorieChallengeMode.daily, NorieChallengeMode.speed]) {
    testWidgets('$mode replays Norie on answers, not timer ticks',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 640);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      await tester
          .pumpWidget(MaterialApp(home: ChallengeQuizScreen(mode: mode)));
      final mascot = find.byType(Norie2D);
      final initial = tester.state<Norie2DState>(mascot);
      await tester.pump(const Duration(milliseconds: 1100));
      expect(tester.state<Norie2DState>(mascot), same(initial));
      final options =
          find.byIcon(Icons.radio_button_unchecked_rounded).hitTestable();
      for (var step = 0; step < 30 && options.evaluate().isEmpty; step++) {
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -100));
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(options, findsWidgets);
      await tester.tap(options.first);
      await tester.pump();
      expect(tester.widget<Norie2D>(mascot).action, Norie2DAction.think);
      await tester.scrollUntilVisible(
          find.text('Check answer').hitTestable(), 100);
      await tester.tap(find.text('Check answer'));
      await tester.pump();
      expect(tester.widget<Norie2D>(mascot).action,
          anyOf(Norie2DAction.cheer, Norie2DAction.oops));
      expect(mascot.hitTestable(), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('new learners can skip the animated welcome offline',
      (tester) async {
    await tester.pumpWidget(const NorieApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    expect(find.byType(ScienceWelcome), findsOneWidget);
    await finishWelcome(tester, 'Skip');
    expect(find.byType(MainShell), findsOneWidget);
    final home = find.byKey(const ValueKey('home-norie'));
    final greeting = tester.state<Norie2DState>(home);
    await tester.pump(const Duration(seconds: 12));
    await tester.tap(home);
    await tester.pump();
    expect(tester.state<Norie2DState>(home), isNot(same(greeting)));
    final firstReaction = tester.state<Norie2DState>(home);
    expect(tester.widget<Norie2D>(home).action,
        anyOf(Norie2DAction.talk, Norie2DAction.wave));
    final start = find.text('Start lesson');
    final position = tester.getCenter(start);
    await tester.tap(home);
    await tester.pump();
    expect(tester.state<Norie2DState>(home), isNot(same(firstReaction)));
    expect(tester.widget<Norie2D>(home).action,
        anyOf(Norie2DAction.talk, Norie2DAction.idea));
    expect(tester.getCenter(start), position);
    expect(NorieProgression.instance.totalXp, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Ask Norie talks offline and switches the existing dashboard',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    SharedPreferences.setMockInitialValues({
      'norie.tutorial.complete.v2.complete': true,
      'norie.tutorial.home.v1.complete': true,
      'norie.tutorial.learn.v1.complete': true,
      'norie.mascot.voiceEnabled': true,
    });
    await tester.pumpWidget(const NorieApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 600));
    final home = find.byKey(const ValueKey('home-norie'));
    final greeting = tester.state<Norie2DState>(home);
    await tester.tap(find.text('Learn').last);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.byTooltip('Ask Norie'));
    await tester.pump();
    final sheet = find.byType(NorieHelpSheet);
    final mascot = find.descendant(of: sheet, matching: find.byType(Norie2D));
    expect(find.text('Voice'), findsNothing);
    await tester.tap(mascot);
    await tester.pump();
    expect(tester.widget<Norie2D>(mascot).action, Norie2DAction.talk);
    expect(find.textContaining('Learn is where'), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    final previous = tester.state<Norie2DState>(mascot);
    await tester.tap(mascot);
    await tester.pump();
    expect(tester.state<Norie2DState>(mascot), isNot(same(previous)));
    await tester.pump(const Duration(milliseconds: 320));
    expect(tester.state<Norie2DState>(mascot).actionSeconds, greaterThan(0));
    final beforeSend = tester.state<Norie2DState>(mascot);
    await tester.enterText(
        find.descendant(of: sheet, matching: find.byType(TextField)),
        'Where are my badges?');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pump();
    expect(tester.state<Norie2DState>(mascot), isNot(same(beforeSend)));
    await tester.ensureVisible(find.text('Open Progress'));
    await tester.tap(find.text('Open Progress'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(sheet, findsNothing);
    expect(find.byType(MainShell, skipOffstage: false), findsOneWidget);
    expect(
        tester.widget<IndexedStack>(find.byType(IndexedStack).first).index, 3);
    await tester.tap(find.text('Home').last);
    await tester.pump(const Duration(milliseconds: 600));
    expect(tester.state<Norie2DState>(home), isNot(same(greeting)));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
      'signed-out learners can open a Science lesson without cloud access',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'norie.tutorial.complete.v2.complete': true,
      'norie.tutorial.home.v1.complete': true,
      'norie.tutorial.learn.v1.complete': true,
      'norie.tutorial.challenge.v1.complete': true,
    });
    await tester.pumpWidget(const NorieApp());

    expect(find.text('Norie Learning'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(MainShell), findsOneWidget);
    expect(find.text('Norie Account'), findsNothing);
    await tester.tap(find.text('Learn').last);
    await tester.pump(const Duration(milliseconds: 600));
    // Learn shows the four Science fields directly.
    await tester.scrollUntilVisible(find.text('Chemistry'), 200,
        scrollable: find.byType(Scrollable).last);
    // Bring the card to the middle, clear of the bottom bar, before tapping.
    await Scrollable.ensureVisible(tester.element(find.text('Chemistry').first),
        alignment: .4);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Chemistry').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    const lesson = Chemistry1Measurement.density;
    await tester.scrollUntilVisible(find.textContaining(lesson.title), 200,
        scrollable: find.byType(Scrollable).last);
    final row = find.textContaining(lesson.title).first;
    await Scrollable.ensureVisible(tester.element(row), alignment: .4);
    await tester.pump();
    expect(row.hitTestable(), findsOneWidget);
    await tester.tap(row);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(ScienceLessonPlayer), findsOneWidget);
    expect(find.text(lesson.title), findsWidgets);
    expect(find.text('Norie Account'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
