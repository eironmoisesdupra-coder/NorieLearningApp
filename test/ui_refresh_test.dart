import 'dart:io';

import 'package:norie_learning/core/release/norie_app_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/account/norie_account_service.dart';
import 'package:norie_learning/features/profile/presentation/profile_screen.dart';
import 'package:norie_learning/features/progress/presentation/progress_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/progression/norie_lesson_journey.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/core/widgets/norie_fun.dart';
import 'package:norie_learning/features/about/presentation/about_norie_screen.dart';
import 'package:norie_learning/features/challenge/presentation/challenge_screen.dart';
import 'package:norie_learning/features/challenge/presentation/weekly_challenge_screen.dart';
import 'package:norie_learning/features/home/presentation/home_screen.dart';
import 'package:norie_learning/features/accessibility/presentation/norie_accessibility_screen.dart';
import 'package:norie_learning/features/settings/presentation/norie_settings_screen.dart';

Widget app(Widget home, {Size? size, double text = 1}) => MaterialApp(
      theme: NorieTheme.dark,
      builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(text)),
          child: child!),
      home: home,
    );

Future<void> reset(WidgetTester tester) => tester.runAsync(() async {
      SharedPreferences.setMockInitialValues({});
      NorieProgression.instance.resetAsyncQueuesForTesting();
      await NorieProgression.instance.load();
      NorieLessonJourney.instance.resetAsyncQueuesForTesting();
      await NorieLessonJourney.instance.reset();
    });

void phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(320, 640);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('Norie climbs onto Home landmarks and follows scrolling',
      (tester) async {
    await reset(tester);
    phone(tester);
    await tester.pumpWidget(app(const HomeScreen(embedded: true)));
    final scroll =
        tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    final climber = find.byKey(const ValueKey('home-climber'));
    final lab = find.byKey(const ValueKey('home-norie'));
    scroll.jumpTo(tester.getBottomLeft(lab).dy + 10);
    await tester.pump();
    await tester.pump();
    final start = tester.getCenter(climber);
    await tester.pump(const Duration(milliseconds: 400));
    final running = tester.getCenter(climber);
    expect(running.dy, greaterThan(start.dy + 20));
    await tester.pump(const Duration(milliseconds: 500));
    final grip = tester.getCenter(climber);
    expect(grip.dy, greaterThan(running.dy + 20));
    await tester.pump(const Duration(milliseconds: 700));
    expect(tester.getCenter(climber).dy, lessThan(grip.dy - 20));
    expect(climber.hitTestable(), findsOneWidget);
    expect(find.byKey(const ValueKey('set-exam-goal')).hitTestable(),
        findsOneWidget);
    await tester.tap(climber);
    await tester.pump();
    await tester.tap(climber);
    await tester.pump();
    final perched = tester.getCenter(climber);
    scroll.jumpTo(scroll.maxScrollExtent);
    await tester.pump();
    await tester.pump();
    expect((tester.getCenter(climber) - perched).distance, lessThan(1));
    await tester.pump(const Duration(milliseconds: 450));
    expect(climber.hitTestable(), findsOneWidget);
    final interrupted = tester.getCenter(climber);
    scroll.jumpTo(0);
    await tester.pump();
    await tester.pump();
    expect((tester.getCenter(climber) - interrupted).distance, lessThan(1));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    await tester.pump();
    expect(climber, findsNothing);
    expect(lab.hitTestable(), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Home keeps the speech bubble with Norie and Shop in the header',
      (tester) async {
    await reset(tester);
    phone(tester);
    await tester.pumpWidget(app(const HomeScreen(embedded: true)));
    final norie = find.byKey(const ValueKey('home-norie'));
    final bubble = find.byKey(const ValueKey('home-speech'));
    final shop = find.byTooltip('Norie Shop');
    expect(shop, findsOneWidget);
    for (final target in [
      shop,
      find.byTooltip('Open menu'),
      find.byTooltip('Tutorial & help')
    ]) {
      final size = tester.getSize(target);
      expect(size.shortestSide, greaterThanOrEqualTo(kMinInteractiveDimension));
    }
    expect(
        tester.getBottomLeft(shop).dy, lessThan(tester.getTopLeft(bubble).dy));
    final origin = tester.getCenter(norie);
    expect(norie.hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(find.text('Start lesson')).dy,
        lessThan(tester.getTopLeft(bubble).dy));
    expect(find.text('Start lesson').hitTestable(), findsOneWidget);
    final gap = tester.getCenter(bubble) - origin;
    await tester.pump(const Duration(seconds: 4));
    expect((tester.getCenter(norie) - origin).distance, greaterThan(10));
    expect((tester.getCenter(bubble) - tester.getCenter(norie) - gap).distance,
        lessThan(.01));
    await tester.tap(bubble);
    await tester.pump();
    expect(find.text("Let's go!"), findsOneWidget);
    final paused = tester.getCenter(norie);
    await tester.pump(const Duration(seconds: 1));
    expect(tester.getCenter(norie), paused);

    final drag = await tester.startGesture(paused);
    await tester.pump(const Duration(milliseconds: 600));
    await drag.moveBy(const Offset(0, 200));
    await tester.pump();
    expect(tester.getCenter(norie.last).dy, closeTo(paused.dy + 200, 1));
    await drag.up();
    await tester.pump();
    expect(tester.getCenter(norie), paused);
    await tester.pump(const Duration(seconds: 7));
    expect((tester.getCenter(norie) - paused).distance, greaterThan(5));

    tester.binding.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(
        tester.binding.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await tester.pump();
    final stationary = tester.getCenter(norie);
    await tester.pump(const Duration(seconds: 4));
    expect(tester.getCenter(norie), stationary);
    await tester.tap(shop);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Rewards'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Home counts a study day once without granting XP',
      (tester) async {
    await reset(tester);
    phone(tester);
    await tester.pumpWidget(app(const HomeScreen(embedded: true), text: 1.6));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Daily goal:'), findsOneWidget);
    final rank = NorieProgression.instance.snapshot;
    final target =
        '${rank.xpRequiredForNextLevel - rank.xpIntoLevel} XP to level ${rank.level + 1}';
    await tester.scrollUntilVisible(find.text(target), 120,
        scrollable: find.byType(Scrollable).first);
    await tester.pump();
    expect(find.text(target), findsOneWidget);
    final bar = find.bySemanticsLabel(RegExp(RegExp.escape(target)));
    expect(bar, findsOneWidget);
    expect(target.allMatches(tester.getSemantics(bar).label), hasLength(1));
    final progress = NorieProgression.instance;
    final before = progress.snapshot.totalXp;
    progress.recordStudySession();
    progress.recordStudySession();
    await tester.pump();
    expect(find.text('Daily goal met! 1-day streak.'), findsOneWidget);
    expect(find.text('Studied 1 of the last 7 days'), findsOneWidget);
    expect(progress.snapshot.totalXp, before);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Home fills the bar without resetting a 101-day streak',
      (tester) async {
    final now = DateTime.now();
    final progress = NorieProgression.instance;
    await tester.runAsync(() async {
      SharedPreferences.setMockInitialValues({
        'norie.studyDates': List.generate(
            100,
            (offset) => DateTime(now.year, now.month, now.day - offset - 1)
                .toIso8601String()
                .split('T')
                .first),
      });
      progress.resetAsyncQueuesForTesting();
      await progress.load();
      expect(progress.currentStreak, 100);
      expect(progress.credits, 0);
      progress.recordStudySession();
      await progress.flushPendingSaves();
    });
    expect(progress.totalXp, 60);
    expect(progress.credits, 885);
    await tester.pumpWidget(app(const HomeScreen(embedded: true)));
    await tester.pump(const Duration(seconds: 1));
    await tester.scrollUntilVisible(find.text('101 days').hitTestable(), 150,
        scrollable: find.byType(Scrollable).first);
    final bar = find.byWidgetPredicate((widget) =>
        widget is LinearProgressIndicator &&
        widget.semanticsLabel == 'Study streak: 101 days, goal 100');
    expect(tester.widget<LinearProgressIndicator>(bar).value, 1.0);
  });

  testWidgets('Home opens real Challenge and Profile screens', (tester) async {
    await reset(tester);
    await tester.pumpWidget(app(const HomeScreen()));
    for (final tab in [
      ('Challenge', ChallengeScreen),
      ('Profile', ProfileScreen)
    ]) {
      await tester.tap(find.text(tab.$1));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(tab.$2), findsOneWidget);
      Navigator.pop(tester.element(find.byType(tab.$2)));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pumpWidget(const SizedBox());
  });

  test('Learning data accepts only configured HTTPS notices', () {
    for (final invalid in [
      '',
      '/privacy',
      'http://example.org',
      'https://user@example.org'
    ]) {
      expect(NorieAppInfo.publicLink(invalid), isNull);
    }
    expect(NorieAppInfo.publicLink('https://example.org/privacy')?.path,
        '/privacy');
  });

  testWidgets('Learning data opens offline on a small phone with large text',
      (tester) async {
    phone(tester);
    await reset(tester);
    await tester.pumpWidget(app(const ProfileScreen(), text: 1.4));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('PLAYER CARD').hitTestable(), findsOneWidget);
    final link = find.text('Learning data');
    await tester.scrollUntilVisible(link.hitTestable(), 200,
        scrollable: find.byType(Scrollable).first);
    await tester.pump();
    await tester.tap(link);
    await tester.pumpAndSettle();
    expect(find.textContaining('study offline'), findsOneWidget);
    expect(
        find.textContaining(NorieAccountService.instance.isCloudConfigured
            ? 'Signing out does not delete your account'
            : 'Account sync is unavailable'),
        findsOneWidget);
    expect(find.textContaining('Keep backup files private'), findsOneWidget);
    expect(find.textContaining('without notifications'), findsOneWidget);
    expect(find.textContaining('camera for offline lessons'), findsOneWidget);
    expect(find.textContaining('not encrypted'), findsOneWidget);
    expect(find.text('Privacy policy'),
        NorieAppInfo.privacyPolicy == null ? findsNothing : findsOneWidget);
    expect(find.text('Request account deletion'),
        NorieAppInfo.deletionRequest == null ? findsNothing : findsOneWidget);
    expect(find.textContaining('AI providers'), findsOneWidget);
    final warning = find.textContaining('private school records');
    await tester.ensureVisible(warning);
    await tester.pumpAndSettle();
    expect(warning.hitTestable(), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Close'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Profile is you and settings; Progress holds the numbers',
      (tester) async {
    await reset(tester);
    await tester.pumpWidget(app(const ProfileScreen()));
    await tester.pump(const Duration(milliseconds: 600));
    for (final number in ['Total XP', 'Learning activity', 'Achievements']) {
      expect(find.text(number, skipOffstage: false), findsNothing,
          reason: number);
    }
    expect(find.text('Your progress', skipOffstage: false), findsOneWidget);
    expect(find.text('Settings', skipOffstage: false), findsWidgets);
    await tester.pumpWidget(app(const ProgressScreen()));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.scrollUntilVisible(find.text('Learning activity'), 300,
        scrollable: find.byType(Scrollable).first);
    expect(find.text('Lessons finished'), findsOneWidget);
    // One goal to chase instead of a wall of padlocks.
    await tester.scrollUntilVisible(
        find.byKey(const ValueKey('next-achievement')), 300,
        scrollable: find.byType(Scrollable).first);
    expect(find.text('NEXT UP'), findsOneWidget);
    expect(find.textContaining('of 4 earned'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a broken streak keeps earned milestones and offers a comeback',
      (tester) async {
    await tester.runAsync(() async {
      SharedPreferences.setMockInitialValues({
        'norie.studyDates': <String>[
          '2024-03-01',
          '2024-02-28',
          '2024-02-29',
          '2024-03-03',
          '2024-03-03',
        ]
      });
      NorieProgression.instance.resetAsyncQueuesForTesting();
      await NorieProgression.instance.load();
    });
    expect(NorieProgression.instance.bestStudyStreak, 3);
    expect(NorieProgression.instance.currentStreak, 0);
    await tester.pumpWidget(app(const HomeScreen(embedded: true)));
    await tester.pump(const Duration(seconds: 1));
    await tester.scrollUntilVisible(
        find.text('Streak rewards').hitTestable(), 150,
        scrollable: find.byType(Scrollable).first);
    expect(find.textContaining('Comeback mission'), findsOneWidget);
    await tester.tap(find.text('Streak rewards'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.ensureVisible(find.textContaining('Day 7 '));
    await tester.pump();
    expect(find.bySemanticsLabel('3 days, earned'), findsOneWidget);
    expect(find.bySemanticsLabel('7 days, locked'), findsOneWidget);
  });

  for (final reduced in [false, true]) {
    testWidgets('Weekly intro waits for the learner, reduced motion: $reduced',
        (tester) async {
      await reset(tester);
      phone(tester);
      await tester.pumpWidget(app(Builder(
          builder: (context) => MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  accessibleNavigation: true,
                  disableAnimations: reduced,
                ),
                child: const WeeklyChallengeScreen(),
              ))));
      await tester.pump();
      expect(find.text('Skip intro'), reduced ? findsNothing : findsOneWidget);
      expect(
          find.text('Enter dungeon'), reduced ? findsOneWidget : findsNothing);
      if (!reduced) {
        expect(find.text('THE VAULT OPENS'), findsOneWidget);
        await tester.pump(const Duration(seconds: 3));
        expect(find.text('The stone doors slide apart.'), findsOneWidget);
        await tester.pump(const Duration(seconds: 2));
        expect(find.text('Two amber eyes open in the dark.'), findsOneWidget);
        await tester.pump(const Duration(seconds: 3));
        expect(find.text('“I am Vesper. I guard this vault.”'), findsOneWidget);
        await tester.pump(const Duration(seconds: 3));
        expect(find.byIcon(Icons.diamond_rounded), findsNWidgets(10));
        expect(find.text('Enter dungeon'), findsNothing);
        await tester.pump(const Duration(seconds: 1));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 150));
        expect(find.text('Skip intro'), findsOneWidget);
        expect(find.text('Enter dungeon').hitTestable(), findsNothing);
        await tester.pump(const Duration(milliseconds: 350));
        final fade = find.ancestor(
            of: find.text('Enter dungeon'),
            matching: find.byType(FadeTransition));
        expect(tester.widget<FadeTransition>(fade.first).opacity.value,
            inExclusiveRange(0, 1));
      }
      await tester.pumpAndSettle();
      expect(find.text('Skip intro'), findsNothing);
      expect(find.text('Enter dungeon'), findsOneWidget);
      await tester.pump(const Duration(seconds: 10));
      expect(find.text('Question 1 of 20'), findsNothing);
      await tester.tap(find.byTooltip('Play cutscene'));
      await tester.pump();
      expect(find.text('THE VAULT OPENS'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      expect(find.text('Skip intro'), findsOneWidget);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Enter dungeon'));
      await tester.tap(find.text('Enter dungeon'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('Skip fire'), reduced ? findsNothing : findsOneWidget);
      expect(find.text('Question 1 of 20'),
          reduced ? findsOneWidget : findsNothing);
      await tester.pumpAndSettle();
      expect(find.text('Question 1 of 20'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Enter dungeon'), findsOneWidget);
    });
  }

  testWidgets('Challenge opens the mixed science round', (tester) async {
    await reset(tester);
    await tester.pumpWidget(app(const ChallengeScreen()));
    await tester.pumpAndSettle();
    for (final mode in ['Daily Challenge', 'Speed Quiz']) {
      await tester.scrollUntilVisible(find.text(mode), 150,
          scrollable: find.byType(Scrollable).first);
      await tester.pumpAndSettle();
      expect(find.text(mode), findsOneWidget, reason: mode);
      expect(find.text(mode).hitTestable(), findsOneWidget, reason: mode);
    }
    await tester.scrollUntilVisible(
        find.text('Weekly Challenge').hitTestable(), 150,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Weekly Challenge'));
    await tester.pump();
    expect(find.text('Grade 11'), findsNothing);
    expect(find.text('Grade 12'), findsNothing);
    expect(find.text('Enter dungeon'), findsNothing);
    await tester.pump(const Duration(milliseconds: 2200));
    expect(find.text('Vesper'), findsOneWidget);
    expect(find.text('Question 1 of 20'), findsNothing);
    await tester.tap(find.text('Skip intro'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 20'), findsNothing);
    await tester.ensureVisible(find.text('Enter dungeon'));
    await tester.tap(find.text('Enter dungeon'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Skip fire'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 20'), findsOneWidget);
    expect(find.text('SOON'), findsNothing);
  });

  testWidgets('About Norie explains the app and opens licenses',
      (tester) async {
    await reset(tester);
    await tester.pumpWidget(app(const AboutNorieScreen()));
    await tester.pumpAndSettle();
    for (final heading in [
      'What is Norie?',
      'What’s inside',
      'How progress works',
      'Our promises',
      'Credits & thanks',
    ]) {
      await tester.scrollUntilVisible(find.text(heading), 300,
          scrollable: find.byType(Scrollable).first);
      expect(find.text(heading), findsOneWidget, reason: heading);
    }
    await tester.scrollUntilVisible(find.text('Open-source licenses'), 300,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Open-source licenses'));
    await tester.pumpAndSettle();
    expect(find.byType(LicensePage), findsOneWidget);
  });

  test('About version matches pubspec', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final version =
        RegExp(r'^version:\s*([\d.]+)', multiLine: true).firstMatch(pubspec)!;
    expect(AboutNorieScreen.version, version.group(1));
  });

  test('About Norie rank names match the progression titles', () {
    for (final (level, title) in [
      (1, 'Rookie'),
      (5, 'Explorer'),
      (15, 'Scholar'),
      (30, 'Expert'),
      (50, 'Professor'),
    ]) {
      expect(NorieLevelSystem.titleForLevel(level), title);
    }
  });

  for (final (name, screen) in [
    ('Home', const HomeScreen(embedded: true)),
    ('Progress', const ProgressScreen()),
    ('Challenge', const ChallengeScreen()),
    ('Weekly Challenge', const WeeklyChallengeScreen()),
    ('About Norie', const AboutNorieScreen()),
    ('Settings', const NorieSettingsScreen()),
  ]) {
    testWidgets('$name fits a 320px phone at 160 percent text', (tester) async {
      await reset(tester);
      phone(tester);
      await tester.pumpWidget(app(screen, text: 1.6));
      // Home keeps the credit coin spinning, so pump a fixed time instead of
      // waiting to settle; our own animations finish well within it.
      await tester.pump(const Duration(seconds: 8));
      expect(tester.takeException(), isNull);
      if (screen is WeeklyChallengeScreen) {
        await tester.pumpAndSettle();
        expect(find.byTooltip('Play cutscene'), findsOneWidget);
      }
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -2000));
      await tester.pump(const Duration(seconds: 3));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('reduced motion shows content at once', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: NoriePopIn(index: 5, child: Text('hello')),
      ),
    ));
    final opacity = tester.widget<Opacity>(
        find.ancestor(of: find.text('hello'), matching: find.byType(Opacity)));
    expect(opacity.opacity, 1);
  });

  testWidgets('raised actions sink and return after cancellation',
      (tester) async {
    await tester.pumpWidget(app(Scaffold(
      body: Center(
          child: NorieLedge(
              color: Colors.blue,
              child: FilledButton(
                  onPressed: () => fail('cancelled'),
                  child: const Text('Play')))),
    )));
    final label = find.text('Play');
    final origin = tester.getCenter(label);
    final gesture = await tester.startGesture(origin);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.getCenter(label).dy, greaterThan(origin.dy));
    await gesture.cancel();
    await tester.pumpAndSettle();
    expect(tester.getCenter(label), origin);
  });

  testWidgets('chunky cards still work as buttons', (tester) async {
    var taps = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: NorieChunkyCard(
          accent: Colors.purple,
          onTap: () => taps++,
          semanticLabel: 'Play',
          child: const Text('Play'),
        ),
      ),
    ));
    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    expect(taps, 1);
  });

  testWidgets('Settings holds sound, accessibility, progress and about',
      (tester) async {
    await reset(tester);
    await tester.pumpWidget(app(const NorieSettingsScreen()));
    await tester.pumpAndSettle();
    for (final entry in [
      'Sound & music',
      'Accessibility',
      'App & progress',
      'About Norie'
    ]) {
      expect(find.text(entry), findsOneWidget, reason: entry);
    }
    await tester.tap(find.text('Accessibility'));
    await tester.pumpAndSettle();
    expect(find.byType(NorieAccessibilityScreen), findsOneWidget);
  });
}
