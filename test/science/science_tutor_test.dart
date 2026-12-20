import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/science/data/chemistry_catalog.dart';
import 'package:norie_learning/features/science/data/lesson_exam.dart';
import 'package:norie_learning/features/science/data/science_extensions.dart';
import 'package:norie_learning/features/science/data/science_review.dart';
import 'package:norie_learning/features/science/data/science_tutor.dart';
import 'package:norie_learning/features/science/domain/science_coach.dart';
import 'package:norie_learning/features/science/domain/science_lesson.dart';
import 'package:norie_learning/features/science/presentation/science_assessment.dart';
import 'package:norie_learning/features/science/presentation/science_case.dart';
import 'package:norie_learning/features/science/presentation/science_coach_screen.dart';
import 'package:norie_learning/features/science/presentation/science_course_list.dart';
import 'package:norie_learning/features/science/presentation/science_diagram.dart';
import 'package:norie_learning/features/science/presentation/science_lesson_player.dart';
import 'package:norie_learning/features/science/presentation/science_plan_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences prefs;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    ScienceReview.instance.initialize(prefs);
  });

  test('retired exam answers stay separate from in-scope replacements', () async {
    const key = 'norie.science.review.v1:null';
    final saved = [
      for (final id in lessonExamReplacements.keys) '$id|2025-01-01|0',
    ];
    await prefs.setStringList(key, saved);
    final review = ScienceReview(() => null)..initialize(prefs);
    expect(review.due(mistakesOnly: true), isEmpty);
    for (final entry in lessonExamReplacements.entries) {
      final parts = entry.key.split(':');
      final active = lessonExamId(parts.first, int.parse(parts.last));
      expect(ReviewCard.byId[entry.key], isNull);
      expect(ReviewCard.byId[active]?.item, same(entry.value));
      expect(lessonCase(parts.first), isNull);
    }
    final current = lessonExamId('earth4.solar.geometry', 0);
    await review.record(current, false);
    expect(review.due(mistakesOnly: true).single.id, current);
    expect(prefs.getStringList(key)!.length, saved.length + 1);
  });

  test('offline coach finds lesson evidence and declines unrelated requests',
      () {
    final lesson = ScienceCatalog.places.values.first.lesson;
    final coach = ScienceCoach(lesson);
    expect(
        coach.match('What is ${lesson.cards.last.title}?'), lesson.cards.last);
    expect(coach.match('Please explain cryptocurrency investing'), isNull);
    expect(coach.match('???'), isNull);
  });

  testWidgets('coach shows context, declines unknown topics and stages hints',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final lesson = ScienceCatalog.places.values.first.lesson;
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: ScienceCoachScreen(lesson, card: lesson.cards.last)));
    expect(find.text(lesson.cards.last.body), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'cryptocurrency investing');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.textContaining('close match'), findsOneWidget);
    final hint = find.text('Next hint');
    await tester.scrollUntilVisible(hint, 100,
        scrollable: find.byType(Scrollable).first);
    expect(find.text(lesson.yourTurn.hints.first), findsNothing);
    await tester.tap(hint);
    await tester.pumpAndSettle();
    expect(find.text(lesson.yourTurn.hints.first), findsOneWidget);
    expect(find.text(lesson.yourTurn.item.explanation), findsNothing);
  });

  testWidgets('coach requires consent, verifies quotes and falls back locally',
      (tester) async {
    final lesson = ScienceCatalog.places.values.first.lesson;
    var calls = 0;
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: ScienceCoachScreen(lesson, askOnline: (question, cards) async {
          calls++;
          expect(cards, lesson.cards.map((card) => card.body));
          return jsonEncode({
            'index': 0,
            'quote': calls == 1 ? cards.first : 'invented answer'
          });
        })));
    await tester.enterText(find.byType(TextField), lesson.cards.last.title);
    for (final action in ['Stay offline', 'Send once', 'Send once']) {
      await tester.tap(find.text('Ask AI online'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(action));
      await tester.pumpAndSettle();
      if (action == 'Stay offline') expect(calls, 0);
      if (calls == 1) {
        expect(find.textContaining('AI selection'), findsOneWidget);
      }
    }
    expect(calls, 2);
    expect(find.textContaining('offline results'), findsOneWidget);
    expect(find.textContaining('invented answer'), findsNothing);
    expect(find.text(lesson.cards.last.body), findsOneWidget);
  });

  test('every lesson supplies teaching and assessment evidence', () {
    final rows = <Map<String, Object>>[];
    final guides =
        (jsonDecode(File('docs/science-crosswalk.json').readAsStringSync())
                as Map)
            .cast<String, String>();
    final used = <String>{};
    for (final place in ScienceCatalog.places.values) {
      final lesson = place.lesson;
      final matches = guides.keys.where((key) =>
          key.endsWith('.') ? lesson.id.startsWith(key) : lesson.id == key);
      expect(matches, hasLength(1), reason: lesson.id);
      expect(guides[matches.single], isNot(startsWith('Unresolved:')),
          reason: lesson.id);
      used.add(matches.single);
      final study = scienceExtensions[lesson.id]!;
      for (final section in [
        lesson.goals,
        lesson.cards,
        lesson.worked.steps,
        lesson.yourTurn.hints,
        lesson.mistakes,
        lesson.practice,
        lesson.mastery,
        study.evidence
      ]) {
        expect(section, isNotEmpty, reason: lesson.id);
      }
      for (final text in [
        ...lesson.goals,
        lesson.hook,
        lesson.worked.problem,
        ...lesson.worked.steps,
        lesson.worked.answer,
        ...lesson.yourTurn.hints,
        for (final card in lesson.cards) ...[card.title, card.body],
        for (final mistake in lesson.mistakes) ...[
          mistake.wrong,
          mistake.right
        ],
        lesson.recap,
        study.skill,
        study.reasoning
      ]) {
        expect(text.trim(), isNotEmpty, reason: lesson.id);
      }
      rows.add({
        'id': lesson.id,
        'grade': place.level,
        'subject': place.category,
        'course': place.course.title,
        'unit': place.unit.title,
        'candidateGuide': guides[matches.single]!,
        'lesson': lesson.title,
        'objectives': lesson.goals,
        'appliedSkill': study.skill,
        'workedSteps': lesson.worked.steps.length,
        'workedProblem': lesson.worked.problem,
        'solution': lesson.worked.steps,
        'answer': lesson.worked.answer,
        'guidedHints': lesson.yourTurn.hints,
        if (study.investigation case final example?)
          'investigation': {
            'question': example.question,
            'steps': example.steps,
            'caution': example.caution,
          },
        'textTables':
            lesson.cards.where((card) => card.diagram.isNotEmpty).length,
        'visuals': [
          if (ScienceDiagram.titleFor(lesson.id) case final title?) title,
          for (final card in lesson.cards) ...[
            if (card.visual case final visual?) visual,
            if (card.figure case final figure?) figure.caption,
            if (card.openAtlas) 'Atlas',
          ],
          for (final model in ScienceModel.values)
            if (model.lessonId == lesson.id) 'Simulation: ${model.name}',
        ],
        'examPrompts': study.problems.map((problem) => problem.prompt).toList(),
      });
    }
    expect(used, unorderedEquals(guides.keys));
    const export = String.fromEnvironment('SCIENCE_AUDIT');
    if (export.isNotEmpty) {
      File(export)
          .writeAsStringSync(const JsonEncoder.withIndent('  ').convert(rows));
    }
  });

  test(
      'each case has a valid earlier foundation and a distinct cumulative exam',
      () {
    final places = ScienceCatalog.places;
    expect(scienceExtensions.keys, unorderedEquals(places.keys));
    final earlier = <String>{};
    final prompts = <String>{};
    for (final card in ReviewCard.byId.values) {
      expect(card.item.explanation.trim(), isNotEmpty, reason: card.id);
      if (card.item case ChoiceItem item) {
        expect(item.correct, inInclusiveRange(0, item.options.length - 1),
            reason: card.id);
        final options = item.options.map((option) => option.trim()).toSet();
        expect(options, hasLength(item.options.length), reason: card.id);
        expect(options, isNot(contains('')), reason: card.id);
        for (final entry in item.corrections.entries) {
          expect(entry.key, inInclusiveRange(0, item.options.length - 1),
              reason: card.id);
          expect(entry.key, isNot(item.correct), reason: card.id);
          expect(entry.value.trim(), isNotEmpty, reason: card.id);
        }
      }
      expect(prompts.add(card.item.prompt.trim().toLowerCase()), isTrue,
          reason: card.id);
    }
    for (final p in places.values) {
      final id = p.lesson.id;
      final study = scienceExtensions[id]!;
      if (study.prerequisite case final base?) {
        expect(earlier, contains(base), reason: id);
        expect(places[base]?.category, p.category, reason: id);
      }
      earlier.add(id);
      expect(study.problems.length, greaterThanOrEqualTo(2), reason: id);
      for (final q in study.problems) {
        expect(q.item.options.map((o) => o.trim().toLowerCase()).toSet(),
            hasLength(3),
            reason: q.prompt);
        expect(q.correction, isNotEmpty);
      }
      if (p.unit.lessons.first != p.lesson) continue;
      final exam = unitExam(p.unit, Random(1));
      expect(exam.length, greaterThanOrEqualTo(5));
      expect(exam.map((c) => c.id).toSet(), hasLength(exam.length));
      expect(exam.map((c) => c.place.lesson).toSet(),
          unorderedEquals(p.unit.lessons));
      expect(exam.every((c) => c.item is ChoiceItem && c.place.unit == p.unit),
          isTrue);
    }
  });

  test(
      'diagnostics balance both courses and adaptive drills respond without repeating',
      () {
    for (final field in ScienceCatalog.branches.keys) {
      for (final grade in ScienceCatalog.levels) {
        final plan = SciencePlan.current(field, grade);
        final check = plan.diagnostic(Random(1));
        final mock = plan.mockExam(Random(2));
        expect(mock.map((card) => card.place.lesson.id),
            unorderedEquals(plan.path.map((place) => place.lesson.id)));
        expect(mock.every((card) => card.id.contains(':exam:')), isTrue);
        expect(plan.mockKey, isNot(plan.diagnosticKey));
        expect(check.map((c) => c.place.lesson.id).toSet(), hasLength(6));
        for (final course in ScienceCatalog.forLevel(field, grade)) {
          expect(check.where((c) => c.place.course == course), hasLength(3));
        }
        final drill = AdaptivePractice(plan, Random(2));
        final first = drill.next();
        expect(first.id, contains(':practice:'));
        final easier = drill.next(lastCorrect: false);
        expect(easier.place, first.place);
        expect(easier.id, contains(':speed:'));
        final recovery = drill.next(lastCorrect: true);
        expect(recovery.id, contains(':practice:'));
        final harder = drill.next(lastCorrect: true);
        expect(harder.id, contains(':daily:'));
        final challenge = drill.next(lastCorrect: true);
        expect(challenge.id, contains(':exam:'));
        final cards = [
          first,
          easier,
          recovery,
          harder,
          challenge,
          drill.next(lastCorrect: false)
        ];
        expect(
            cards.every(
                (c) => c.place.level == grade && c.place.category == field),
            isTrue);
        expect(cards.map((c) => c.id).toSet(), hasLength(6));
      }
    }
  });

  test(
      'daily mission follows local days and excludes other grades and learners',
      () async {
    String? owner;
    final review = ScienceReview(() => owner)..initialize(prefs);
    final today = DateTime(2027, 1, 1);
    final yesterday = DateTime(2026, 12, 31, 23, 59);
    SciencePlan plan() => SciencePlan('Physics', 'Grade 11',
        completed: (_) => false,
        weak: (_) => false,
        review: review,
        now: today);
    final card = plan().mockExam(Random(2)).first;
    expect(plan().mission, (correct: 0, target: 2));
    for (var attempt = 0; attempt < 6; attempt++) {
      await review.record(card.id, true, now: yesterday);
    }
    await review.record(card.id, false, now: today);
    await review.record(card.id, true, now: today);
    await review.record(
        SciencePlan.current('Physics', 'Grade 12').mockExam(Random(2)).first.id,
        true,
        now: today);
    expect(plan().mission, (correct: 1, target: 5));
    owner = 'second';
    expect(plan().mission, (correct: 0, target: 2));
  });

  test('weekly rounds rotate on Monday and mix both grades', () {
    final round = WeeklyScienceRound(DateTime(2026, 12, 28));
    final sunday = WeeklyScienceRound(DateTime(2027, 1, 3));
    final next = WeeklyScienceRound(DateTime(2027, 1, 4));
    expect(round.key, sunday.key);
    expect(round.cards, sunday.cards);
    expect(next.key, isNot(round.key));
    expect(next.cards, isNot(round.cards));
    expect(
        round.cards.map((card) => card.place.lesson.id).toSet(), hasLength(20));
    expect(round.cards.map((card) => card.place.level).toSet(),
        {'Grade 11', 'Grade 12'});
    expect(round.sections.values.where((section) => section == 'Anatomy'),
        hasLength(4));
    expect(
        round.cards.where((card) => card.id.contains(':exam:')), hasLength(4));
    for (final field in ['Chemistry', 'Biology', 'Physics', 'Earth & Space']) {
      expect(round.sections.values.where((section) => section == field),
          hasLength(3));
    }
  });

  test('weekly accuracy weights attempts and distinguishes missing weeks', () {
    final empty = ScienceWeek({});
    final week = ScienceWeek({
      'first': (correct: 1, attempts: 1),
      'second': (correct: 0, attempts: 3),
    });
    final zero = ScienceWeek({'first': (correct: 0, attempts: 2)});
    expect(week.accuracy, 25);
    expect(week.changeFrom(empty), isNull);
    expect(empty.changeFrom(week), isNull);
    expect(week.changeFrom(zero), 25);
    expect(week.changeFrom(week), 0);
    expect(zero.changeFrom(week), -25);
  });

  test(
      'weekly windows count repeats, isolate learners and drive prerequisite guidance',
      () async {
    String? owner;
    ScienceReview load() => ScienceReview(() => owner)..initialize(prefs);
    final store = load();
    final target = scienceExtensions.entries
        .firstWhere((e) => e.value.prerequisite != null);
    final p = ScienceCatalog.locate(target.key)!;
    final id = '${target.key}:exam:0';
    final now = DateTime(2027, 1, 3, 14);
    await store.record(id, true, now: DateTime(2026, 12, 27, 23));
    await store.record(id, true, now: DateTime(2026, 12, 28));
    await store.recordBatch({id: false}, assessment: 'sample', now: now);
    final fresh = load();
    final plan = SciencePlan(p.category, p.level,
        completed: (_) => false, weak: (_) => false, review: fresh, now: now);
    expect(plan.week[target.key], (correct: 1, attempts: 2));
    expect(plan.previous[target.key], (correct: 1, attempts: 1));
    expect(plan.focus, p);
    expect(plan.focusMistakes.map((card) => card.id), [id]);
    expect(plan.questProgress, 1);
    expect(plan.questLesson?.lesson.id, isNot(target.key));
    expect(plan.foundation?.lesson.id, target.value.prerequisite);
    expect(fresh.latest('sample'), (correct: 0, attempts: 1));
    owner = 'second';
    expect(fresh.week(now: now), isEmpty);
    expect(fresh.latest('sample'), isNull);
    owner = null;
    expect(fresh.week(now: now)[target.key]?.attempts, 2);
  });

  test('quest counts distinct recent lessons for this grade and learner',
      () async {
    String? owner;
    final review = ScienceReview(() => owner)..initialize(prefs);
    final today = DateTime(2027, 1, 10);
    SciencePlan plan() => SciencePlan('Chemistry', 'Grade 11',
        completed: (_) => false,
        weak: (_) => false,
        review: review,
        now: today);
    final cards = plan().mockExam(Random(7));
    final other =
        SciencePlan.current('Chemistry', 'Grade 12').mockExam(Random(7)).first;
    await review.record(cards.first.id, true, now: DateTime(2027, 1, 3));
    await review.record(other.id, true, now: today);
    await review.record(cards[1].id, false, now: today);
    expect(plan().questProgress, 0);
    expect(plan().questLesson, cards[1].place);
    final schedule = plan().questSchedule;
    expect(schedule.map((place) => place.lesson.id).toSet(), hasLength(3));
    expect(schedule.first, cards[1].place);
    for (final card in cards.take(4)) {
      await review.record(card.id, true, now: today);
      await review.record(card.id, true, now: today);
      if (card == cards.first) {
        expect(plan().questProgress, 1);
        expect(plan().questSchedule, hasLength(2));
        expect(plan().questSchedule, isNot(contains(card.place)));
      }
    }
    expect(plan().questProgress, 3);
    expect(plan().questLesson, isNull);
    expect(plan().questSchedule, isEmpty);
    expect(plan().focusMistakes, isEmpty);
    owner = 'another learner';
    expect(plan().questProgress, 0);
  });

  test(
      'interactive models agree with independent physical and mathematical checks',
      () {
    for (final m in ScienceModel.values) {
      expect(ScienceCatalog.locate(m.lessonId)?.category, m.field);
    }
    expect(ScienceModel.gas.evaluate(4), 25);
    expect(ScienceModel.compressibility.evaluate(4.6), closeTo(.92, 1e-9));
    expect(ScienceModel.compressibility.evaluate(5), 1);
    expect(ScienceModel.seedlings.evaluate(32), 60);
    expect(ScienceModel.spread.evaluate(9.8), closeTo(.1, 1e-9));
    expect(ScienceModel.spread.evaluate(9.6), 0);
    expect(ScienceModel.rainfall.evaluate(180), 50);
    expect(ScienceModel.rainfall.evaluate(240), 100);
    expect(ScienceModel.buffer.evaluate(.1), closeTo(4, 1e-10));
    expect(ScienceModel.lever.evaluate(32) * .04, closeTo(10 * .32, 1e-10));
    expect(ScienceModel.energy.evaluate(15), 10000 * .15 * .15);
    expect(ScienceModel.fall.evaluate(3), closeTo(44.1, 1e-9));
    expect(ScienceModel.current.evaluate(4), 1.5);
    expect(ScienceModel.dating.evaluate(4), 6.25);
    expect(ScienceModel.stars.evaluate(3), 9);
    expect(ScienceModel.clocks.evaluate(80), closeTo(10, 1e-8));
    expect(ScienceModel.photon.evaluate(496), closeTo(2.5, 1e-8));
    expect(ScienceModel.air.evaluate(16), closeTo(137.1, .1));
    expect(ScienceModel.gradient.evaluate(200), 4);
    expect(ScienceModel.mass.evaluate(30), closeTo(20.6, .001));
    expect(ScienceModel.mixture.evaluate(25), 30);
    expect(ScienceModel.pairs.evaluate(20), 32);
    expect(ScienceModel.pairs.evaluate(50), ScienceModel.pairs.upperBound);
    expect(ScienceModel.density.evaluate(12), 20);
    for (final model in ScienceModel.values) {
      for (var step = 0; step <= 100; step++) {
        final input = model.low + (model.high - model.low) * (step / 100);
        expect(
            model.evaluate(input), inInclusiveRange(0, model.upperBound + 1e-8),
            reason: model.name);
      }
    }
  });

  testWidgets('correcting a focus mistake earns the third star without XP',
      (tester) async {
    final plan = SciencePlan.current('Chemistry', 'Grade 11');
    final cards = plan.mockExam(Random(11));
    final missed = cards[2].item as ChoiceItem;
    final before = NorieProgression.instance.totalXp;
    await plan.review.recordBatch({
      cards[0].id: true,
      cards[1].id: true,
      cards[2].id: false,
    });
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: const SciencePlanScreen(field: 'Chemistry', grade: 'Grade 11')));
    Future<void> tapLabel(String label) async {
      final target = find.text(label);
      final list = find
          .descendant(
              of: find.byType(ListView), matching: find.byType(Scrollable))
          .first;
      if (target.evaluate().isNotEmpty) {
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
      } else {
        await tester.scrollUntilVisible(target.hitTestable(), 120,
            scrollable: list);
      }
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tapLabel('Ask a teacher');
    expect(find.textContaining(missed.prompt), findsOneWidget);
    await tapLabel('Retry missed questions (1)');
    expect(find.text(missed.prompt), findsOneWidget);
    await tapLabel(missed.options[missed.correct]);
    await tapLabel('Finish review');
    await tapLabel('Back to Learn');
    final updated = SciencePlan.current('Chemistry', 'Grade 11');
    expect(updated.questProgress, SciencePlan.questGoal,
        reason: '${updated.week}');
    expect(updated.focusMistakes, isEmpty);
    final scroll = find.byType(Scrollable).first;
    tester.state<ScrollableState>(scroll).position.jumpTo(0);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
        find.text('Quest complete!').hitTestable(), 120,
        scrollable: scroll);
    expect(find.text('Quest complete!').hitTestable(), findsOneWidget);
    expect(find.text('Science explorer'), findsOneWidget);
    expect(find.text('Suggested study days'), findsNothing);
    await tapLabel('Skills practiced this week');
    expect(find.textContaining('1 of 2 correct'), findsOneWidget);
    expect(NorieProgression.instance.totalXp, before);
  });

  for (final target in [9, 10, 20]) {
    testWidgets('weekly ending at $target pays only on first submission',
        (tester) async {
      final round = WeeklyScienceRound(DateTime.now());
      final progress = NorieProgression.instance;
      progress.resetAsyncQueuesForTesting();
      await tester.runAsync(() => progress.load());
      final before =
          (progress.totalXp, progress.credits, progress.weeklyChallengeDays);
      await tester.pumpWidget(MaterialApp(
          theme: NorieTheme.dark, home: ScienceAssessment.weekly(round)));
      for (final (index, card) in round.cards.indexed) {
        final item = card.item as ChoiceItem;
        final option = index < target
            ? item.correct
            : (item.correct + 1) % item.options.length;
        final choice = find.text(item.options[option]);
        await tester.ensureVisible(choice);
        await tester.tap(choice);
        await tester.pump();
        if (index == 0) {
          await tester.pump(const Duration(milliseconds: 400));
          expect(find.byIcon(Icons.diamond_rounded), findsOneWidget);
          expect(find.byIcon(Icons.diamond_outlined), findsNWidgets(19));
        }
        expect(ScienceReview.instance.latest(round.key), isNull);
        final next =
            find.text(index == 19 ? 'Submit answers' : 'Next question');
        await tester.ensureVisible(next);
        await tester.tap(next);
        if (index == 19) {
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 500));
          expect(
              find.text(
                  target >= 10 ? 'Vault unlocked' : 'Vesper holds the vault'),
              findsOneWidget);
          expect(find.textContaining('credits'), findsNothing);
          expect(find.text('Back to Weekly Challenge'), findsNothing);
          if (target == 10) await tester.tap(find.text('Skip to results'));
        }
        await tester.pumpAndSettle();
      }
      expect(find.text(WeeklyScienceRound.medal(target)), findsOneWidget);
      expect(find.byIcon(Icons.diamond_rounded), findsNWidgets(20));
      expect(find.text('+500 XP · +100 credits'), findsOneWidget);
      final restored = ScienceReview(() => null)..initialize(prefs);
      expect(restored.latest(round.key), (correct: target, attempts: 20));
      expect(progress.reward(round.key, xp: 500, credits: 100), isFalse);
      expect((progress.totalXp, progress.credits, progress.weeklyChallengeDays),
          (before.$1 + 500, before.$2 + 100, before.$3));
    });
  }

  testWidgets('mock exam records only the submitted grade sample without XP',
      (tester) async {
    final plan = SciencePlan.current('Physics', 'Grade 12');
    final before = NorieProgression.instance.snapshot.totalXp;
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark, home: ScienceAssessment.mock(plan)));
    for (var index = 0; index < plan.path.length; index++) {
      final item = tester
          .widget<ScienceQuestionView>(find.byType(ScienceQuestionView))
          .item as ChoiceItem;
      final choice = find.text(item.options[item.correct]);
      await tester.ensureVisible(choice);
      await tester.tap(choice);
      await tester.pump();
      expect(find.text(item.explanation), findsNothing);
      expect(plan.review.latest(plan.mockKey), isNull);
      final next = find.text(
          index == plan.path.length - 1 ? 'Submit answers' : 'Next question');
      await tester.ensureVisible(next);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    expect(plan.review.latest(plan.mockKey),
        (correct: plan.path.length, attempts: plan.path.length));
    expect(plan.review.latest(plan.diagnosticKey), isNull);
    expect(NorieProgression.instance.snapshot.totalXp, before);
  });

  testWidgets(
      'starting check defers feedback and only a submitted check updates the plan',
      (tester) async {
    final plan = SciencePlan.current('Biology', 'Grade 12');
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark, home: ScienceAssessment.diagnostic(plan)));
    for (var i = 0; i < 6; i++) {
      expect(find.text('Question ${i + 1} of 6'), findsOneWidget);
      final view =
          tester.widget<ScienceQuestionView>(find.byType(ScienceQuestionView));
      final q = view.item as ChoiceItem;
      final answer = find.text(
          q.options[i == 0 ? (q.correct + 1) % q.options.length : q.correct]);
      await tester.ensureVisible(answer);
      await tester.tap(answer);
      await tester.pump();
      expect(find.byIcon(Icons.radio_button_checked), findsOneWidget);
      expect(find.text(q.explanation), findsNothing);
      expect(plan.review.latest(plan.diagnosticKey), isNull);
      final button = find.text(i == 5 ? 'Submit answers' : 'Next question');
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pumpAndSettle();
    }
    expect(find.text('5 of 6 correct'), findsOneWidget);
    expect(plan.review.latest(plan.diagnosticKey), (correct: 5, attempts: 6));
    expect(SciencePlan.current('Biology', 'Grade 12').priorities, hasLength(1));
    expect(NorieProgression.instance.completedLessons, 0);
  });

  testWidgets(
      'a completed unit unlocks its exam and saves the result without new lesson rewards',
      (tester) async {
    final progress = NorieProgression.instance;
    final p = ScienceCatalog.locate('bio1.cells.theory')!;
    await tester.runAsync(() async {
      progress.resetAsyncQueuesForTesting();
      await progress.load();
    });
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark,
        home: Scaffold(
            body: SingleChildScrollView(
                child: ScienceCourseList(
                    courses: [p.course],
                    category: p.category,
                    accent: Colors.green)))));
    expect(find.text('Take unit exam'), findsNothing);
    progress.recordLessonCompletion(
        quizScore: 1,
        challengeScore: 1,
        category: p.category,
        topic: p.lesson.title,
        topicId: p.lesson.id);
    await tester.pump();
    final before = progress.completedLessons;
    final exam = find.text('Take unit exam');
    await tester.ensureVisible(exam);
    await tester.tap(exam);
    await tester.pumpAndSettle();
    for (var i = 0; i < 5; i++) {
      final q = tester
          .widget<ScienceQuestionView>(find.byType(ScienceQuestionView))
          .item as ChoiceItem;
      final pick = find.text(q.options[q.correct]);
      await tester.ensureVisible(pick);
      await tester.tap(pick);
      await tester.pump();
      expect(find.text('Correct!'), findsNothing);
      final advance = find.text(i == 4 ? 'Submit answers' : 'Next question');
      await tester.ensureVisible(advance);
      await tester.tap(advance);
      await tester.pumpAndSettle();
    }
    expect(find.text('5 of 5 correct'), findsOneWidget);
    expect(progress.completedLessons, before);
    expect(
        (ScienceReview(() => null)..initialize(prefs))
            .latest(unitExamKey(p.unit)),
        (correct: 5, attempts: 5));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('exam explains only the selected distractor after submission',
      (tester) async {
    final unit = ScienceCatalog.locate('bio1.cells.theory')!.unit;
    final problem = scienceExtensions['bio1.cells.theory']!.problems.first;
    await tester.pumpWidget(MaterialApp(
        theme: NorieTheme.dark, home: ScienceAssessment.exam(unit)));
    for (var index = 0; index < 5; index++) {
      final item = tester
          .widget<ScienceQuestionView>(find.byType(ScienceQuestionView))
          .item as ChoiceItem;
      final pick = find.text(item.prompt == problem.prompt
          ? problem.other
          : item.options[item.correct]);
      await tester.ensureVisible(pick);
      await tester.tap(pick);
      await tester.pump();
      expect(find.text(problem.feedback!.$2), findsNothing);
      final next = find.text(index == 4 ? 'Submit answers' : 'Next question');
      await tester.ensureVisible(next);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    expect(find.text('4 of 5 correct'), findsOneWidget);
    expect(find.text('Your answer: ${problem.other}'), findsOneWidget);
    expect(find.text(problem.feedback!.$2), findsOneWidget);
    expect(find.text(problem.feedback!.$1), findsNothing);
  });

  test('enrichment transfer problems preserve the first three positions', () {
    const answers = {
      'physics4.modern.relativity': '9 s',
      'physics4.modern.quantum': '400 nm',
      'earth3.air.layers': '200 hPa',
      'earth3.air.winds': 'It stays the same',
    };
    for (final entry in answers.entries) {
      final item = ReviewCard.byId['${entry.key}:exam:3']!.item as ChoiceItem;
      expect(item.options[item.correct], entry.value);
      expect(item.corrections, hasLength(2));
    }
  });

  test('investigations retain their registered third exam question', () {
    const keys = {
      'chem2.gases.laws': '1.05',
      'bio4.ecology.philippines': 'Local loss may have reduced seed transport',
      'physics1.tools.measurement': '4.4 ± 0.2 s',
      'earth3.weather.philippines': 'August, 40% above normal',
    };
    for (final entry in keys.entries) {
      final study = scienceExtensions[entry.key]!;
      final example = study.investigation!;
      expect(example.question.trim(), isNotEmpty);
      expect(example.steps.length, greaterThanOrEqualTo(3));
      expect(example.steps.every((step) => step.trim().isNotEmpty), isTrue);
      expect(example.caution.trim(), isNotEmpty);
      final item = ReviewCard.byId['${entry.key}:exam:2']!.item as ChoiceItem;
      expect(item.prompt, study.problems[2].prompt);
      expect(item.options[item.correct], entry.value);
    }
  });

  testWidgets('starting check stays readable with motion disabled at 320 px',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(
      theme: NorieTheme.dark,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          disableAnimations: true,
          textScaler: const TextScaler.linear(1.6),
        ),
        child: child!,
      ),
      home: ScienceAssessment.diagnostic(
          SciencePlan.current('Earth & Space', 'Grade 11')),
    ));
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.binding.hasScheduledFrame, isFalse);
    final view =
        tester.widget<ScienceQuestionView>(find.byType(ScienceQuestionView));
    final option = find.text((view.item as ChoiceItem).options.first);
    await tester.ensureVisible(option);
    await tester.tap(option);
    await tester.pump();
    expect(find.text('Next question'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('plan and model are usable at 320 px with enlarged text',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    Widget app(Widget home) => MaterialApp(
        theme: NorieTheme.dark,
        builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.6)),
            child: child!),
        home: home);
    final plan = SciencePlan.current('Earth & Space', 'Grade 11');
    final question = plan.diagnostic(Random(1)).first.id;
    final now = DateTime.now();
    await plan.review.record(question, false,
        now: DateTime(now.year, now.month, now.day - 8));
    await plan.review.record(question, true, now: now);
    await tester.pumpWidget(app(
        const SciencePlanScreen(field: 'Earth & Space', grade: 'Grade 11')));
    expect(find.bySemanticsLabel('Lesson completion'), findsOneWidget);
    final comparison = find.text('Accuracy rose by 100 percentage points.');
    await tester.scrollUntilVisible(comparison.hitTestable(), 150);
    await tester.pump();
    expect(comparison.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(app(const Scaffold(
        body: SingleChildScrollView(
            child: ScienceSimulation(model: ScienceModel.gas)))));
    await tester.ensureVisible(find.byType(Slider));
    await tester.drag(find.byType(Slider), const Offset(300, 0));
    await tester.pump();
    expect(find.text('Pressure (kPa): 10.00'), findsOneWidget);
    expect(tester.takeException(), isNull);
    const id = 'earth3.weather.philippines';
    final study = scienceExtensions[id]!;
    final example = study.investigation!;
    await tester.pumpWidget(app(Scaffold(
        body: SingleChildScrollView(
      child: ScienceCase(lessonId: id, study: study, accent: Colors.cyan),
    ))));
    expect(find.textContaining('fictional July data'), findsOneWidget);
    for (final (index, step) in example.steps.indexed) {
      expect(find.text('${index + 1}. $step'), findsOneWidget);
    }
    final caution = find.text('Watch out: ${example.caution}');
    await tester.ensureVisible(caution);
    await tester.pump();
    expect(caution.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
