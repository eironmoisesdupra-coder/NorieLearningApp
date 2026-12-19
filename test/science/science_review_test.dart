import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/challenge/domain/challenge_question.dart';
import 'package:norie_learning/features/home/presentation/home_screen.dart';
import 'package:norie_learning/features/learning/presentation/science_study_tools.dart';
import 'package:norie_learning/features/science/data/science_review.dart';
import 'package:norie_learning/features/science/domain/science_lesson.dart';
import 'package:norie_learning/features/science/presentation/science_lesson_player.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences prefs;
  final start = DateTime(2026, 12, 31, 20);
  final card =
      ReviewCard.byId.values.firstWhere((c) => c.id.endsWith(':daily:1'));
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    ScienceReview.instance.initialize(prefs);
  });

  test(
      'review survives restart and account switches without advancing on early retries',
      () async {
    String? owner;
    ScienceReview load() => ScienceReview(() => owner)..initialize(prefs);
    final store = load();
    await store.record(card.id, false, now: start);
    expect(load().due(mistakesOnly: true).single, card);
    owner = 'other';
    expect(store.due(mistakesOnly: true), isEmpty);
    owner = null;
    await store.record(card.id, true, now: start);
    await store.record(card.id, true, now: start.add(const Duration(hours: 1)));
    expect(store.due(now: start), isEmpty);
    final tomorrow = DateTime(2027);
    expect(load().due(now: tomorrow).single, card);
    await store.record(card.id, true, now: tomorrow);
    expect(load().due(now: DateTime(2027, 1, 3)), isEmpty);
    expect(load().due(now: DateTime(2027, 1, 4)).single, card);
    await store.record(card.id, false, now: DateTime(2027, 1, 4));
    expect(load().due(mistakesOnly: true).single, card);
  });

  test('due items outrank weak lessons without duplicating or crossing modes',
      () {
    for (final mode in NorieChallengeMode.values) {
      final round = NorieChallengeBank.round(mode,
          completed: (_) => true,
          needsReview: (p) => p != card.place,
          random: Random(2),
          dueIds: [card.id]);
      expect(round.first.id == card.id, mode == NorieChallengeMode.daily);
      expect(round.map((q) => q.id).toSet(), hasLength(round.length));
    }
  });

  testWidgets('Home recommends the due science question and opens the drill',
      (tester) async {
    await ScienceReview.instance.record(card.id, false,
        now: DateTime.now().subtract(const Duration(days: 2)));
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark, home: const HomeScreen(embedded: true)));
    await tester.pump(const Duration(seconds: 1));
    final review = find.text('Review due');
    await tester.scrollUntilVisible(review.hitTestable(), 180,
        scrollable: find.byType(Scrollable).first);
    await tester.pump();
    expect(find.text('Start with ${card.place.lesson.title}'), findsOneWidget);
    await tester.tap(review);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text((card.item as ChoiceItem).prompt), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a notebook drill clears the miss and schedules its next review',
      (tester) async {
    await ScienceReview.instance.record(card.id, false);
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark, home: const ScienceDrill(mistakesOnly: true)));
    final item = card.item as ChoiceItem;
    expect(find.text(item.prompt), findsOneWidget);
    final answer = find.text(item.options[item.correct]);
    await tester.ensureVisible(answer);
    await tester.tap(answer);
    await tester.pump();
    expect(ScienceReview.instance.due(mistakesOnly: true), isEmpty);
    expect(
        ScienceReview.instance
            .due(now: DateTime.now().add(const Duration(days: 2)))
            .single,
        card);
    await tester.scrollUntilVisible(find.text('Finish review'), 180);
    await tester.tap(find.text('Finish review'));
    await tester.pump();
    expect(find.text('1 of 1 correct'), findsOneWidget);
  });

  testWidgets('search finds a topic within a lesson and opens the player',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: const Scaffold(body: ScienceStudyTools())));
    await tester.tap(find.text('Search science lessons'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'mitosis');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mitosis, Meiosis & Checkpoints'));
    await tester.pumpAndSettle();
    expect(
        tester
            .widget<ScienceLessonPlayer>(find.byType(ScienceLessonPlayer))
            .category,
        'Biology');
  });
}
