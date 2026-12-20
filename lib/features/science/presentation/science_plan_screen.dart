import 'package:flutter/material.dart';

import '../../../core/account/curriculum_session_guard.dart';
import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../learning/presentation/learn_continue_card.dart';
import '../../learning/presentation/science_study_tools.dart';
import '../data/chemistry_catalog.dart';
import '../data/science_extensions.dart';
import '../data/science_review.dart';
import '../data/science_tutor.dart';
import 'science_assessment.dart';
import 'science_case.dart';
import 'science_coach_screen.dart';
import '../../../core/widgets/science_scene.dart';

class SciencePlanScreen extends StatefulWidget {
  const SciencePlanScreen(
      {super.key, required this.field, required this.grade});
  final String field, grade;

  @override
  State<SciencePlanScreen> createState() => _SciencePlanScreenState();
}

class _SciencePlanScreenState extends State<SciencePlanScreen>
    with CurriculumSessionGuard {
  void _push(Widget screen) => Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    if (!curriculumSessionCurrent) return changedCurriculumSession;
    return Scaffold(
      appBar: AppBar(title: const Text('My science plan')),
      body: ScienceScene(
        sky: ScienceSky.forField(widget.field),
          child: SafeArea(
              child: Center(
                  child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: ListenableBuilder(
          listenable: Listenable.merge(
              [ScienceReview.instance, NorieProgression.instance]),
          builder: (context, _) =>
              _body(SciencePlan.current(widget.field, widget.grade)),
        ),
      )))),
    );
  }

  Widget _lesson(ScienceLessonPlace place, String reason) => ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(place.lesson.title),
        subtitle: Text(
            '$reason · ${place.course.title} · ${place.lesson.minutes} min'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => openScienceLesson(context, place),
      );

  Widget _body(SciencePlan plan) {
    final probe = plan.review.latest(plan.diagnosticKey);
    final mock = plan.review.latest(plan.mockKey);
    final focus = plan.focus;
    final completed =
        plan.path.where((p) => plan.completed(p.lesson.id)).length;
    final heading = Theme.of(context).textTheme.titleLarge;
    final current = ScienceWeek(plan.week);
    final previous = ScienceWeek(plan.previous);
    final change = current.changeFrom(previous);
    final schedule = plan.questSchedule;
    final today = DateTime.now();
    return ListView(
        padding: const EdgeInsets.fromLTRB(20, 38, 20, 50),
        children: [
          ScienceFrame(children: [
            Row(children: [
              const Norie2D(action: Norie2DAction.point, size: 68),
              const SizedBox(width: 12),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text('${plan.field} · ${plan.grade}', style: heading),
                    Text('$completed of ${plan.path.length} lessons completed'),
                    const SizedBox(height: 6),
                    Semantics(
                      container: true,
                      child: LinearProgressIndicator(
                        value: completed / plan.path.length,
                        semanticsLabel: 'Lesson completion',
                      ),
                    ),
                  ])),
            ]),
            const SizedBox(height: 12),
            const Text(
                'Answer six questions from both courses to find your next lesson. Your XP and mastery stay the same.',
                style: TextStyle(height: 1.4)),
            const SizedBox(height: 12),
            FilledButton.icon(
              icon: const Icon(Icons.explore_outlined),
              onPressed: () => _push(ScienceAssessment.diagnostic(plan)),
              label: Text(probe == null
                  ? 'Take starting check'
                  : 'Repeat check · Last: ${probe.correct}/${probe.attempts}'),
            ),
          ]),
          const SizedBox(height: 26),
          ScienceFrame(accent: const Color(0xff57e7b8), children: [
            Text('Today’s plan', style: heading),
            const SizedBox(height: 8),
            Text(plan.mission.correct >= plan.mission.target
                ? 'Daily mission complete! ${plan.mission.correct} correct today'
                : 'Daily mission: ${plan.mission.correct} of ${plan.mission.target} correct today'),
            const SizedBox(height: 10),
            LinearProgressIndicator(
                value: (plan.mission.correct / plan.mission.target)
                    .clamp(0.0, 1.0),
                color: NorieColors.cyan),
            const SizedBox(height: 12),
            if (plan.due.isNotEmpty)
              OutlinedButton.icon(
                icon: const Icon(Icons.history),
                label: Text(
                    'Review ${plan.due.take(10).length} of ${plan.due.length} due'),
                onPressed: () => _push(
                    ScienceDrill(mistakesOnly: false, selection: plan.due)),
              ),
            if (plan.foundation case final p?) _lesson(p, 'Foundation first'),
            if (focus != null) ...[
              OutlinedButton.icon(
                  icon: const Icon(Icons.school_outlined),
                  onPressed: () =>
                      _push(ScienceCoachScreen(focus.lesson, plan: plan)),
                  label: const Text('Ask Norie')),
              _lesson(
                  focus,
                  plan.priorities.isNotEmpty
                      ? 'Needs review'
                      : plan.due.isNotEmpty
                          ? 'Due for recall'
                          : 'Next lesson'),
              Text(lessonSkill(focus.lesson),
                  style: const TextStyle(color: NorieColors.cyan, height: 1.4)),
              if (plan.focusMistakes.isNotEmpty) ...[
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: const Text('Ask a teacher'),
                  children: [
                    SelectableText('I’m working on ${focus.lesson.title}. '
                        'Could we work through the first step together?\n\n'
                        '${plan.focusMistakes.first.item.prompt}'),
                  ],
                ),
                OutlinedButton.icon(
                  icon: const Icon(Icons.replay_rounded),
                  label: Text(
                      'Retry missed questions (${plan.focusMistakes.length})'),
                  onPressed: () => _push(ScienceDrill(
                      mistakesOnly: true, selection: plan.focusMistakes)),
                ),
              ],
              if (plan.week[focus.lesson.id] case final totals?
                  when totals.attempts - totals.correct >= 2)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                      'You missed ${totals.attempts - totals.correct} answers here in the last 7 days. Check this common mix-up: ${focus.lesson.mistakes.first.wrong} → ${focus.lesson.mistakes.first.right}'),
                ),
            ] else
              const Text(
                  'All lessons complete and no reviews due. Try a unit exam or keep practicing.'),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              icon: const Icon(Icons.tune),
              label: const Text('Adaptive practice · 6 questions'),
              onPressed: () => _push(ScienceAssessment.adaptive(plan)),
            ),
            const SizedBox(height: 8),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.assignment_rounded),
              label: Text('Mock exam · ${plan.path.length} questions'),
              onPressed: () => _push(ScienceAssessment.mock(plan)),
            ),
            if (mock != null)
              Text('Last mock: ${mock.correct} of ${mock.attempts} correct'),
          ]),
          const SizedBox(height: 26),
          ScienceFrame(accent: const Color(0xffffce61), children: [
            Text('Science quest', style: heading),
            const SizedBox(height: 8),
            const Text(
                'Earn a star for each different lesson with a correct answer in the last 7 days. Goal: ${SciencePlan.questGoal} stars.'),
            const SizedBox(height: 8),
            Row(children: [
              for (var index = 0; index < SciencePlan.questGoal; index++)
                Icon(
                    index < plan.questProgress
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    color: index < plan.questProgress
                        ? const Color(0xFFFFCA58)
                        : NorieColors.textSecondary),
              const SizedBox(width: 8),
              Expanded(
                  child: Text(plan.questProgress == SciencePlan.questGoal
                      ? 'Quest complete!'
                      : '${plan.questProgress} of ${SciencePlan.questGoal} lessons')),
            ]),
            if (plan.questProgress == SciencePlan.questGoal)
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading:
                    Icon(Icons.emoji_events_rounded, color: Color(0xFFFFCA58)),
                title: Text('Science explorer'),
                subtitle: Text(
                    'You answered correctly in three different lessons. Try explaining one skill from memory.'),
              )
            else ...[
              const SizedBox(height: 12),
              const Text('Suggested study days'),
              for (final (offset, lesson) in schedule.indexed)
                _lesson(
                    lesson,
                    offset == 0
                        ? 'Today · Next quest star'
                        : MaterialLocalizations.of(context).formatMediumDate(
                            DateTime(
                                today.year, today.month, today.day + offset))),
            ],
            if (plan.questProgress > 0)
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: const Text('Skills practiced this week'),
                children: [
                  for (final place in plan.path)
                    if (plan.week[place.lesson.id] case final result?
                        when result.correct > 0)
                      _lesson(
                          place,
                          '${lessonSkill(place.lesson)}\n'
                          '${result.correct} of ${result.attempts} correct'),
                ],
              ),
          ]),
          const SizedBox(height: 26),
          ScienceFrame(accent: const Color(0xffbfaaff), children: [
            Text('Weekly report', style: heading),
            const SizedBox(height: 8),
            if (change != null)
              Text(change == 0
                  ? 'Accuracy stayed at ${current.accuracy}%.'
                  : 'Accuracy ${change > 0 ? 'rose' : 'fell'} by ${change.abs()} percentage ${change.abs() == 1 ? 'point' : 'points'}.'),
            Text('Last 7 days: ${_summary(current)}'),
            Text('Previous 7 days: ${_summary(previous)}'),
            const Text(
                'Includes repeat answers and submitted checks on this device. Counts start with this update.',
                style:
                    TextStyle(fontSize: 12, color: NorieColors.textSecondary)),
            if (plan.week.isNotEmpty)
              ExpansionTile(title: const Text('By lesson'), children: [
                for (final p in plan.path)
                  if (plan.week[p.lesson.id] case final totals?)
                    _lesson(p, '${totals.correct}/${totals.attempts} correct'),
              ]),
          ]),
          const SizedBox(height: 26),
          ScienceFrame(children: [
            Text('Interactive models', style: heading),
            for (final model in ScienceModel.values.where((m) =>
                m.field == widget.field &&
                ScienceCatalog.locate(m.lessonId)!.level == widget.grade))
              ListTile(
                leading: const Icon(Icons.science_outlined),
                title: Text(model.title),
                subtitle:
                    Text(ScienceCatalog.locate(model.lessonId)!.course.title),
                onTap: () => _push(Scaffold(
                    appBar: AppBar(title: const Text('Interactive model')),
                    body: SafeArea(
                        child: SingleChildScrollView(
                            padding: const EdgeInsets.all(18),
                            child: ScienceSimulation(model: model))))),
              ),
          ]),
          const SizedBox(height: 26),
          ScienceFrame(accent: const Color(0xff57e7b8), children: [
            Text('Your roadmap', style: heading),
            for (final course
                in ScienceCatalog.forLevel(widget.field, widget.grade))
              ExpansionTile(
                title: Text(course.title),
                subtitle: Text(course.subtitle),
                children: [
                  for (final p in plan.path.where((p) => p.course == course))
                    _lesson(
                        p,
                        '${p.unit.period} · ${plan.priorities.contains(p) ? 'Review' : plan.completed(p.lesson.id) ? 'Completed' : 'To study'}'),
                ],
              ),
          ]),
        ]);
  }

  String _summary(ScienceWeek week) {
    return week.attempts == 0
        ? 'No answers recorded'
        : '${week.correct}/${week.attempts} correct (${week.accuracy}%) · ${week.lessons} ${week.lessons == 1 ? 'lesson' : 'lessons'} practiced';
  }
}
