import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/product/norie_product_focus.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/content/presentation/norie_grade_select_screen.dart';
import 'package:norie_learning/features/learning/presentation/anatomy_lab_placeholder_screen.dart';
import 'package:norie_learning/features/learning/presentation/learn_screen.dart';
import 'package:norie_learning/features/learning/presentation/science_tracks.dart';
import 'package:norie_learning/features/onboarding/presentation/onboarding_flow.dart';

// Runs against the store (science-focused) build. Skipped when the suite is
// run with NORIE_SCIENCE_FOCUS=false.
void main() {
  const skip = !NorieProductFocus.scienceOnly;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await NorieProgression.instance.load();
  });

  testWidgets('Learn lists Science only and no classroom or seasonal entry',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: NorieTheme.dark, home: const LearnScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Physics · Chemistry · Biology · Earth & Space'),
        findsOneWidget);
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
  }, skip: skip);

  testWidgets('Learn hub puts continue, Science, anatomy and study tools on one page',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: NorieTheme.dark, home: const LearnScreen()));
    await tester.pumpAndSettle();
    expect(find.byType(ChoiceChip), findsNothing);
    expect(find.text('Your subject'), findsOneWidget);
    for (final door in [
      'Science',
      '3D Anatomy Lab',
      'AI Study Material Generator',
      'Saved Study Sets',
    ]) {
      await tester.scrollUntilVisible(find.text(door), 200,
          scrollable: find.byType(Scrollable).first);
      expect(find.text(door), findsOneWidget, reason: door);
    }
    expect(find.text('Seasonal Learning'), findsNothing);
  }, skip: skip);

  testWidgets('Science opens four fields with no retired lessons',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: NorieTheme.dark, home: const LearnScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Science'));
    await tester.pumpAndSettle();
    expect(find.byType(ScienceHubScreen), findsOneWidget);
    for (final field in ['Physics', 'Chemistry', 'Biology', 'Earth & Space']) {
      expect(find.text(field), findsOneWidget, reason: field);
    }
    expect(find.byType(ScienceTrackIcon), findsNWidgets(4));
    expect(find.byType(NorieGradeSelectScreen), findsNothing);
  }, skip: skip);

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
  }, skip: skip);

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
  }, skip: skip);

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
  }, skip: skip);

  testWidgets('Science grade picker offers Grade 11, Grade 12 and College',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: NorieTheme.dark,
      home: const NorieGradeSelectScreen(
        subject: 'Science',
        icon: Icons.science_rounded,
        accent: NorieColors.green,
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Grade 11'), findsWidgets);
    expect(find.text('Grade 1'), findsNothing);
    expect(find.text('Grade 10'), findsNothing);
    await tester.scrollUntilVisible(find.text('College').first, 250,
        scrollable: find.byType(Scrollable).last);
    expect(find.text('College'), findsWidgets);
  }, skip: skip);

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
  }, skip: skip);
}
