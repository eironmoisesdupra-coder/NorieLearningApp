import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/features/study/presentation/study_generator_screen.dart';
import 'package:norie_learning/features/study/presentation/native_quiz_generator_screen.dart';
import 'package:norie_learning/features/study/data/norie_study_offline_store.dart';

Future<void> settleAsync(WidgetTester tester) async {
  for (var i = 0; i < 15; i++) {
    await tester.pump(const Duration(milliseconds: 50));
    await tester
        .runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
  }
  await tester.pumpAndSettle();
}

void main() {
  setUp(() async {
    NorieProgression.instance.resetAsyncQueuesForTesting();
    SharedPreferences.setMockInitialValues({});
    await NorieProgression.instance.load();
  });
  testWidgets(
      'science draft survives changing sources, mode and count on a phone',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MaterialApp(
        home: MediaQuery(
      data: MediaQueryData(
          textScaler: TextScaler.linear(1.3), disableAnimations: true),
      child: StudyGeneratorScreen(),
    )));
    expect(find.textContaining('Native Engine'), findsNothing);
    expect(find.text('Offline science and notes'), findsNothing);
    const notes =
        'Clouds form when rising air cools and water vapor condenses into tiny droplets around dust particles.';
    final list = find.byType(ListView).first;
    Future<void> show(String label) async {
      await tester.scrollUntilVisible(find.text(label), 140,
          scrollable: find
              .descendant(of: list, matching: find.byType(Scrollable))
              .first);
      await tester.pumpAndSettle();
    }

    await tester.enterText(find.byType(TextField).first, 'Clouds');
    await tester.enterText(find.byType(TextField).at(1), 'Earth science');
    await show('Source material');
    await tester.enterText(
        find.widgetWithText(TextField, 'Source material'), notes);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Upload'), -160,
        scrollable:
            find.descendant(of: list, matching: find.byType(Scrollable)).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Upload'));
    await tester.pumpAndSettle();
    expect(find.text('Choose File'), findsOneWidget);
    await tester.tap(find.text('Paste Notes'));
    await tester.pumpAndSettle();
    expect(find.text(notes), findsOneWidget);
    await show('Random Mix');
    await tester.tap(find.text('Random Mix').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Flashcards').last);
    await tester.pumpAndSettle();
    await show('40');
    await tester.tap(find.text('40'));
    await tester.pumpAndSettle();
    expect(
        tester
            .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, '40'))
            .selected,
        isTrue);
    expect(find.text('Flashcards'), findsOneWidget);
    await tester.drag(list, const Offset(0, 1400));
    await tester.pumpAndSettle();
    expect(find.text('Clouds'), findsOneWidget);
    expect(find.text('Earth science'), findsOneWidget);
  });
  testWidgets('topic-only input is rejected before requesting cloud generation',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: StudyGeneratorScreen()));
    await tester.enterText(
        find.widgetWithText(TextField, 'Source material'), 'Clouds');
    await tester.drag(find.byType(ListView).first, const Offset(0, -1100));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Generate Study Set'));
    await tester.pumpAndSettle();
    expect(find.textContaining('not just a topic (6/80)'), findsOneWidget);
  });
  testWidgets(
      'native generator creates 20 questions on a small large-text reduced-motion screen',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final before = NorieProgression.instance.credits;
    await tester.pumpWidget(const MaterialApp(
        home: MediaQuery(
            data: MediaQueryData(
                textScaler: TextScaler.linear(1.6), disableAnimations: true),
            child: NativeQuizGeneratorScreen())));
    final count = find.text('20', skipOffstage: false);
    await tester.scrollUntilVisible(count, 250);
    await tester.ensureVisible(count);
    await tester.pumpAndSettle();
    await tester.tap(count);
    final generate = find.text('Generate Native Quiz');
    await tester.scrollUntilVisible(generate, 250);
    await tester.tap(generate);
    await settleAsync(tester);
    expect(find.text('Study Set'), findsOneWidget);
    expect((await NorieStudyOfflineStore('local').listSets()).single.itemCount,
        20);
    expect(NorieProgression.instance.credits, before);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await settleAsync(tester);
  });
}
