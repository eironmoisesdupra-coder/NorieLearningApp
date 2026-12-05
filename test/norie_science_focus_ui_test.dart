import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/learning/presentation/anatomy_lab_placeholder_screen.dart';
import 'package:norie_learning/features/learning/presentation/learn_screen.dart';
import 'package:norie_learning/features/learning/presentation/science_tracks.dart';
import 'package:norie_learning/features/onboarding/presentation/onboarding_flow.dart';

// The app is Science only in every build now that the retired curriculum is
// gone, so these run in both the store and development builds.
void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await NorieProgression.instance.load();
  });

  testWidgets('Learn lists Science only and no classroom or seasonal entry',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: NorieTheme.dark, home: const LearnScreen()));
    await tester.pumpAndSettle();
    for (final field in ['Physics', 'Chemistry', 'Biology', 'Earth & Space']) {
      expect(find.text(field), findsOneWidget, reason: field);
    }
    for (final hidden in [
      'Mathematics',
      'English',
      'Filipino',
      'Araling Panlipunan',
      'Subject World Map',
      'Classroom',
    ]) {
      expect(find.text(hidden), findsNothing, reason: hidden);
    }
  });

  testWidgets(
      'Learn hub puts continue, Science, anatomy and study tools on one page',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: NorieTheme.dark, home: const LearnScreen()));
    await tester.pumpAndSettle();
    expect(find.byType(ChoiceChip), findsNothing);
    expect(find.text('Your subject'), findsNothing);
    for (final door in [
      'Science',
      'Physics',
      'Chemistry',
      'Biology',
      'Earth & Space',
      '3D Anatomy Lab',
      'AI Study Material Generator',
      'Saved Study Sets',
    ]) {
      await tester.scrollUntilVisible(find.text(door), 200,
          scrollable: find.byType(Scrollable).first);
      expect(find.text(door), findsOneWidget, reason: door);
    }
    expect(find.text('Seasonal Learning'), findsNothing);
  });

  testWidgets('Learn shows the four fields; one tap opens a field',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: NorieTheme.dark, home: const LearnScreen()));
    await tester.pumpAndSettle();
    expect(find.byType(ScienceTrackIcon), findsNWidgets(4));
    expect(find.text('READY'), findsOneWidget, reason: 'only Chemistry');
    expect(find.text('SOON'), findsNWidgets(3));
    // Bring the card to the middle, clear of the bottom bar, before tapping.
    await Scrollable.ensureVisible(tester.element(find.text('Chemistry').first),
        alignment: .4);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Chemistry'));
    await tester.pumpAndSettle();
    expect(find.byType(ScienceTrackScreen), findsOneWidget);
  });

  testWidgets('the Science hub still lists four fields with no retired lessons',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: NorieTheme.dark, home: const ScienceHubScreen()));
    await tester.pumpAndSettle();
    for (final field in ['Physics', 'Chemistry', 'Biology', 'Earth & Space']) {
      expect(find.text(field), findsOneWidget, reason: field);
    }
    expect(find.byType(ScienceTrackIcon), findsNWidgets(4));
  });

  testWidgets('a field shows levels, a coming-soon state and no lessons',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: const ScienceTrackScreen(track: ScienceTrack.physics)));
    await tester.pumpAndSettle();
    expect(find.text('New lessons coming soon'), findsOneWidget);
    expect(find.text('Grade 11 Physics'), findsOneWidget);
    await tester.tap(find.text('College'));
    await tester.pumpAndSettle();
    expect(find.text('College Physics'), findsOneWidget);
    expect(find.text('3D Anatomy Lab'), findsNothing);
  });

  testWidgets('Biology links to the 3D Anatomy Lab', (tester) async {
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: const ScienceTrackScreen(track: ScienceTrack.biology)));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('3D Anatomy Lab'), 200,
        scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(find.text('3D Anatomy Lab'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('3D Anatomy Lab'));
    await tester.pump();
    // The lab has a looping animated backdrop, so it never fully settles.
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(AnatomyLabPlaceholderScreen), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Science fields fit a 320px phone at 160 percent text',
      (tester) async {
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
      home: const ScienceHubScreen(),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -900));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('onboarding asks for the launch audiences', (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: NorieTheme.dark, home: const LearnerTypeScreen()));
    await tester.pumpAndSettle();
    for (final label in [
      'Grade 11 STEM',
      'Grade 12 STEM',
      'College science',
      'Board exam reviewee',
    ]) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
    expect(find.text('Junior / Senior High'), findsNothing);
  });
}
