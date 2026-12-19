import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/progression/norie_progression.dart';
import 'package:norie_learning/core/theme/norie_theme.dart';
import 'package:norie_learning/features/goals/data/norie_exam_goal_store.dart';
import 'package:norie_learning/features/goals/data/norie_study_reminders.dart';
import 'package:norie_learning/features/goals/domain/norie_exam_goal.dart';
import 'package:norie_learning/features/goals/presentation/norie_exam_countdown.dart';
import 'package:norie_learning/features/goals/presentation/norie_exam_goal_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

NorieExamGoal goal(DateTime date,
        {DateTime? setOn, int left = 20, String name = 'LET'}) =>
    NorieExamGoal(
        kind: NorieExamKind.board,
        name: name,
        date: date,
        setOn: setOn ?? DateTime(2026, 12, 5),
        lessonsLeftWhenSet: left);

class FakeScheduler implements NorieReminderScheduler {
  FakeScheduler({this.allow = true});
  final bool allow;
  List<NorieReminderSlot> last = const [];
  int replaces = 0;
  @override
  bool get supported => true;
  @override
  Future<bool> requestPermission() async => allow;
  @override
  Future<void> replace(List<NorieReminderSlot> slots) async {
    last = slots;
    replaces++;
  }
}

void main() {
  final today = DateTime(2026, 12, 5);

  group('exam plan', () {
    test('catalog upgrades do not add unplanned lessons to an existing goal',
        () async {
      SharedPreferences.setMockInitialValues({});
      final p = NorieProgression.instance;
      p.resetAsyncQueuesForTesting();
      await p.resetForNewAccount();
      final oldGoal = goal(DateTime(2027, 3, 2), left: 5);
      expect(norieLessonsLeftForGoal(oldGoal, p), 5);
      final saved = NorieExamGoal.fromJson({
        ...oldGoal.toJson(),
        'lessonIds': ['chem1.atomic.isotopes', 'retired'],
      })!;
      expect(norieLessonsLeftForGoal(saved, p), 1);
      p.recordLessonCompletion(
          quizScore: 3, challengeScore: 4, topicId: 'chem1.atomic.isotopes');
      expect(norieLessonsLeftForGoal(saved, p), 0);
      expect(norieLessonsLeftForGoal(oldGoal, p), 5);
    });
    test('counts days and spreads lessons before a two-week review', () {
      final plan = NorieExamPlan.from(goal(DateTime(2027, 3, 2)),
          today: today, lessonsLeft: 20);
      expect(plan.daysLeft, 87);
      expect(plan.phase, NoriePacePhase.learning);
      expect(plan.lessonsPerDay, 1); // 20 lessons over 73 study days
      expect(plan.headline(goal(DateTime(2027, 3, 2))), '87 days to your LET');
      expect(plan.advice('Chemistry'),
          'About 1 lesson a day finishes Chemistry in time. On track.');
    });

    test('a tight deadline asks for more a day', () {
      final plan = NorieExamPlan.from(goal(DateTime(2026, 12, 29)),
          today: today, lessonsLeft: 20);
      expect(plan.daysLeft, 24);
      expect(plan.lessonsPerDay, 2); // 20 over 10 study days
      expect(plan.advice('Chemistry'), startsWith('About 2 lessons a day'));
    });

    test('the last two weeks are review, then exam day, then passed', () {
      expect(
          NorieExamPlan.from(goal(DateTime(2026, 12, 15)),
                  today: today, lessonsLeft: 9)
              .phase,
          NoriePacePhase.review);
      final day = NorieExamPlan.from(goal(today), today: today, lessonsLeft: 9);
      expect(day.phase, NoriePacePhase.examDay);
      expect(day.headline(goal(today)), contains('Today is your LET'));
      final past = NorieExamPlan.from(goal(DateTime(2026, 12, 1)),
          today: today, lessonsLeft: 9);
      expect(past.phase, NoriePacePhase.passed);
      expect(past.advice('Chemistry'), contains('next exam date'));
    });

    test('nothing left to learn turns to weak topics', () {
      final plan = NorieExamPlan.from(goal(DateTime(2027, 3, 2)),
          today: today, lessonsLeft: 0);
      expect(plan.phase, NoriePacePhase.noLessons);
      expect(plan.advice('Chemistry'), contains('weak topics'));
    });

    test('pace compares lessons done with a steady line from the start', () {
      // Set 100 days out with 20 lessons: 86 study days. After 43 days a
      // steady pace has 10 done.
      final g = goal(DateTime(2027, 3, 15), setOn: DateTime(2026, 12, 5));
      final later = DateTime(2027, 1, 17);
      expect(NorieExamPlan.from(g, today: later, lessonsLeft: 4).paceDelta, 6);
      expect(NorieExamPlan.from(g, today: later, lessonsLeft: 4).advice('C'),
          endsWith('You’re 6 ahead.'));
      expect(NorieExamPlan.from(g, today: later, lessonsLeft: 15).advice('C'),
          endsWith('You’re 5 behind.'));
    });

    test('a goal survives a save and load', () {
      final g = goal(DateTime(2027, 3, 2), name: 'Chemist board');
      final back = NorieExamGoal.fromJson(g.toJson())!;
      expect(back.title, 'Chemist board');
      expect(back.date, DateTime(2027, 3, 2));
      expect(back.lessonsLeftWhenSet, 20);
      expect(NorieExamGoal.fromJson({'kind': 'nope'}), isNull);
    });
  });

  group('reminder planner', () {
    const on = NorieStudyReminder(enabled: true, hour: 20);

    test('off plans nothing', () {
      expect(
          NorieReminderPlanner.plan(
              reminder: const NorieStudyReminder(),
              now: DateTime(2026, 12, 5, 9),
              studiedToday: false,
              streak: 3),
          isEmpty);
    });

    test('one a day for a week, at the chosen time', () {
      final slots = NorieReminderPlanner.plan(
          reminder: on,
          now: DateTime(2026, 12, 5, 9),
          studiedToday: false,
          streak: 3);
      expect(slots, hasLength(7));
      expect(slots.first.at, DateTime(2026, 12, 5, 20));
      expect(slots.first.title, 'Keep your 3-day streak');
      expect(slots.first.body, contains('ends at midnight'));
      expect(slots[1].title, 'Time for Norie');
      expect(slots.map((s) => s.id).toSet(), hasLength(7));
    });

    test('no reminder today once they have studied, or after the time', () {
      final studied = NorieReminderPlanner.plan(
          reminder: on,
          now: DateTime(2026, 12, 5, 9),
          studiedToday: true,
          streak: 3);
      expect(studied.first.at, DateTime(2026, 12, 6, 20));
      expect(studied, hasLength(6));
      final late = NorieReminderPlanner.plan(
          reminder: on,
          now: DateTime(2026, 12, 5, 21),
          studiedToday: false,
          streak: 0);
      expect(late.first.at.day, 6);
    });

    test('mentions the countdown when there is a goal', () {
      final slots = NorieReminderPlanner.plan(
          reminder: on,
          now: DateTime(2026, 12, 5, 9),
          studiedToday: false,
          streak: 0,
          goal: goal(DateTime(2027, 3, 2)));
      expect(slots.first.body, endsWith(' 87 days to your LET.'));
    });
  });

  group('screens', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      NorieExamGoalStore.instance.resetForTesting();
      NorieProgression.instance.resetAsyncQueuesForTesting();
      await NorieProgression.instance.load();
    });

    Widget app(Widget home) =>
        MaterialApp(theme: NorieTheme.dark, home: Scaffold(body: home));

    testWidgets('Home invites a goal, then shows the countdown',
        (tester) async {
      await tester.pumpWidget(app(NorieExamCountdown(today: today)));
      expect(find.byKey(const ValueKey('set-exam-goal')), findsOneWidget);
      await tester.runAsync(() =>
          NorieExamGoalStore.instance.setGoal(goal(DateTime(2027, 3, 2))));
      await tester.pump();
      expect(find.byKey(const ValueKey('exam-countdown')), findsOneWidget);
      expect(find.text('87 days to your LET'), findsOneWidget);
    });

    testWidgets('setting a goal from the screen saves it', (tester) async {
      await tester.pumpWidget(MaterialApp(
          theme: NorieTheme.dark, home: NorieExamGoalScreen(today: today)));
      await tester.enterText(find.byType(TextField), 'LET');
      await tester.tap(find.text('Choose exam date'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('20').last);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.text('March 20, 2027'), findsOneWidget);
      await tester.tap(find.text('Set goal'));
      await tester.pumpAndSettle();
      final saved = NorieExamGoalStore.instance.goal!;
      expect(saved.title, 'LET');
      expect(saved.date, DateTime(2027, 3, 20));
      expect(saved.lessonsLeftWhenSet, greaterThan(0));
    });

    testWidgets('reminders say where they work when unsupported',
        (tester) async {
      NorieStudyReminders.instance.resetForTesting(const NorieNoReminders());
      await tester.pumpWidget(MaterialApp(
          theme: NorieTheme.dark, home: NorieExamGoalScreen(today: today)));
      await tester.scrollUntilVisible(
          find.text('Reminders are on the Android app.'), 200,
          scrollable: find.byType(Scrollable).first);
      final toggle = tester.widget<SwitchListTile>(
          find.byKey(const ValueKey('study-reminder-switch')));
      expect(toggle.onChanged, isNull);
    });

    test('enabling asks permission and plans; a refusal keeps it off',
        () async {
      final refused = FakeScheduler(allow: false);
      NorieStudyReminders.instance.resetForTesting(refused);
      expect(
          await NorieStudyReminders.instance.enable(const NorieStudyReminder()),
          isFalse);
      expect(NorieExamGoalStore.instance.reminder.enabled, isFalse);

      final fake = FakeScheduler();
      NorieStudyReminders.instance.resetForTesting(fake);
      expect(
          await NorieStudyReminders.instance.enable(const NorieStudyReminder()),
          isTrue);
      expect(NorieExamGoalStore.instance.reminder.enabled, isTrue);
      expect(fake.last, isNotEmpty);
      final before = fake.replaces;
      await NorieStudyReminders.instance.sync();
      expect(fake.replaces, before, reason: 'unchanged plans are not resent');
    });
  });
}
