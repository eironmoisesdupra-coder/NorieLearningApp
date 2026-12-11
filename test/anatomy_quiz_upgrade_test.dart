import 'dart:math';
import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show SemanticsNode;
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/features/commerce/domain/norie_pass.dart';
import 'package:norie_learning/features/learning/domain/anatomy_atlas_catalog.dart';
import 'package:norie_learning/features/learning/domain/anatomy_atlas_quiz_policy.dart';
import 'package:norie_learning/features/learning/domain/anatomy_models.dart';
import 'package:norie_learning/features/learning/domain/anatomy_system_clues.dart';
import 'package:norie_learning/features/learning/presentation/anatomy_atlas_quiz_screen.dart';
import 'package:norie_learning/features/learning/presentation/anatomy_atlas_model_view.dart';
import 'package:norie_learning/features/learning/presentation/anatomy_atlas_quiz_setup_screen.dart';

import 'anatomy_atlas_flexible_quiz_test.dart' as fixtures;

void main() {
  tearDown(() => NoriePass.activeForTesting = null);

  group('reveal', () {
    test('a revealed item can be answered but never scores', () {
      final quiz = AtlasQuizSession.generate(
          fixtures.fixture(), 'male', {'skeletal'},
          requestedCount: 5, random: Random(4));
      expect(quiz.reveal(), isTrue);
      expect(quiz.revealed, isTrue);
      expect(quiz.reveal(), isFalse, reason: 'one reveal per item');
      expect(quiz.answer(quiz.current.answer), isTrue);
      expect(quiz.score, 0);
      expect(quiz.next(), isTrue);
      expect(quiz.revealed, isFalse);
      expect(quiz.answer(quiz.current.answer), isTrue);
      expect(quiz.score, 1);
    });

    test('an answered item cannot be revealed afterwards', () {
      final quiz = AtlasQuizSession.generate(
          fixtures.fixture(), 'male', {'skeletal'},
          requestedCount: 5, random: Random(5));
      quiz.answer(quiz.current.answer);
      expect(quiz.reveal(), isFalse);
      expect(quiz.score, 1);
    });
  });

  group('hint charge', () {
    test('guests reveal for free and nothing is spent', () {
      var spent = 0;
      expect(
          AtlasHint.charge(
              signedIn: false, spend: (amount) => (spent += amount) > 0),
          AtlasHintOutcome.freeReveal);
      expect(spent, 0);
    });

    test('signed-in learners spend exactly 5 credits once', () {
      final calls = <int>[];
      expect(
          AtlasHint.charge(
              signedIn: true,
              spend: (amount) {
                calls.add(amount);
                return true;
              }),
          AtlasHintOutcome.paidReveal);
      expect(calls, [5]);
    });

    test('signed-in learners without credits get nothing revealed', () {
      expect(AtlasHint.charge(signedIn: true, spend: (_) => false),
          AtlasHintOutcome.insufficient);
    });
  });

  group('item counts', () {
    test('20, 30 and 40 are offered; 30 and 40 need Norie Pass', () {
      expect(AtlasQuizSession.offeredCounts, [20, 30, 40]);
      expect(AtlasQuizSession.needsPass(20), isFalse);
      expect(AtlasQuizSession.needsPass(30), isTrue);
      expect(AtlasQuizSession.needsPass(40), isTrue);
    });

    for (final count in [30, 40]) {
      test('$count-item sessions stay unique', () {
        final quiz = AtlasQuizSession.generate(
            fixtures.fixture(count: 48), 'male', {'skeletal'},
            requestedCount: count, random: Random(count));
        expect(quiz.questions, hasLength(count));
        expect(
            quiz.questions.map((q) => q.target.name).toSet(), hasLength(count));
      });
    }

    test('Norie Pass is off until billing is connected', () {
      expect(NoriePass.active, isFalse);
      expect(NoriePass.purchasable, isFalse);
    });

    testWidgets('locked counts show the Norie Pass pop-up instead of starting',
        (tester) async {
      await tester.pumpWidget(MaterialApp(
          home: AnatomyAtlasQuizSetupScreen(
              catalog: fixtures.fixture(count: 48),
              reference: 'male',
              systems: const {'skeletal'})));
      await tester.tap(find.bySemanticsLabel('30 items, Norie Pass'));
      await tester.pumpAndSettle();
      expect(
          find.byKey(const ValueKey('atlas-quiz-pass-locked')), findsOneWidget);
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();
      expect(find.text('Start 20-question quiz'), findsOneWidget);
    });

    testWidgets('Norie Pass holders can pick 40 items', (tester) async {
      NoriePass.activeForTesting = true;
      await tester.pumpWidget(MaterialApp(
          home: AnatomyAtlasQuizSetupScreen(
              catalog: fixtures.fixture(count: 48),
              reference: 'male',
              systems: const {'skeletal'})));
      await tester.tap(find.bySemanticsLabel('40 items'));
      await tester.pump();
      expect(find.text('Start 40-question quiz'), findsOneWidget);
      await tester.tap(find.text('Start 40-question quiz'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(AnatomyAtlasQuizScreen), findsOneWidget);
      expect(find.text('Identify · 1/40'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });

  group('clues', () {
    test('every system has a definition and a fun fact', () {
      for (final system in AnatomySystemId.values) {
        final clue = AnatomySystemClue.forSystem(system);
        expect(clue, isNotNull, reason: system.name);
        expect(clue!.definition.length, greaterThan(20));
        expect(clue.funFact.length, greaterThan(15));
      }
    });

    test('identify items get their system clue, never the part name', () {
      final target = AtlasStructure.fromJson({
        'id': 'femur-left',
        'name': 'Left femur',
        'reference': 'male',
        'systems': ['skeletal'],
        'asset': 'bones',
        'source': 'test',
      });
      final clue = AnatomySystemClue.forQuestion(
          AtlasQuizQuestion(target, const ['Left femur', 'Right femur']));
      expect(clue!.system, AnatomySystemId.skeletal);
      for (final text in [clue.definition, clue.funFact]) {
        expect(text.toLowerCase(), isNot(contains('femur')));
        expect(text.toLowerCase(), isNot(contains('thigh')));
      }
    });

    test('system questions get no clue that would give the answer away', () {
      final target = AtlasStructure.fromJson({
        'id': 'p',
        'name': 'Part',
        'reference': 'male',
        'systems': ['skeletal'],
        'asset': 'bones',
        'source': 'test',
      });
      expect(
          AnatomySystemClue.forQuestion(AtlasQuizQuestion(
              target, const ['Skeletal', 'Muscular'],
              kind: AtlasQuestionKind.system)),
          isNull);
    });
  });

  testWidgets('answers report disabled to accessibility until the model loads',
      (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(MaterialApp(
        home: AnatomyAtlasQuizScreen(
            catalog: fixtures.fixture(),
            reference: 'male',
            systems: const {'skeletal'},
            requestedCount: 5)));
    await tester.pump();
    final viewer = tester
        .widget<AnatomyAtlasModelView>(find.byType(AnatomyAtlasModelView));
    final answer = fixtures
        .fixture()
        .structures
        .singleWhere((s) => s.id == viewer.target)
        .name;
    SemanticsNode node() => tester.getSemantics(find.bySemanticsLabel(answer));
    expect(
        node().getSemanticsData().flagsCollection.isEnabled, Tristate.isFalse);
    viewer.onLoaded!(true);
    await tester.pump();
    expect(
        node().getSemanticsData().flagsCollection.isEnabled, Tristate.isTrue);
    tester.semantics.tap(find.semantics.byLabel(answer));
    await tester.pump();
    expect(
        tester
            .widget<FilledButton>(
                find.widgetWithText(FilledButton, 'Check answer'))
            .onPressed,
        isNotNull);
    handle.dispose();
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
