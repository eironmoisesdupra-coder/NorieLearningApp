import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/app/norie_app.dart';
import 'package:norie_learning/features/science/data/chemistry1_measurement.dart';
import 'package:norie_learning/features/science/presentation/science_lesson_player.dart';
import 'package:norie_learning/features/navigation/presentation/main_shell.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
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
    await tester.tap(find.textContaining(lesson.title).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(ScienceLessonPlayer), findsOneWidget);
    expect(find.text(lesson.title), findsWidgets);
    expect(find.text('Norie Account'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
