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
    await tester.pumpWidget(app(const ChallengeScreen()));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
        find.textContaining('Comeback mission').hitTestable(), 150,
        scrollable: find.byType(Scrollable).first);
    expect(find.bySemanticsLabel('3 days, earned'), findsOneWidget);
    expect(find.bySemanticsLabel('7 days, locked'), findsOneWidget);
  });

  testWidgets('Challenge opens the mixed science round', (tester) async {
    await reset(tester);
    await tester.pumpWidget(app(const ChallengeScreen()));
    await tester.pumpAndSettle();
    for (final mode in ['Daily Challenge', 'Speed Quiz']) {
      expect(find.text(mode), findsOneWidget, reason: mode);
    }
    await tester.scrollUntilVisible(
        find.text('Weekly Challenge').hitTestable(), 150,
        scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Weekly Challenge'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Grade 11'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 8'), findsOneWidget);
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
