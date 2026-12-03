import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/product/norie_product_focus.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/content/presentation/norie_grade_select_screen.dart';
import 'package:norie_learning/features/learning/presentation/learn_screen.dart';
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
    expect(find.text('Grade 11 · Grade 12 · College'), findsOneWidget);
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
