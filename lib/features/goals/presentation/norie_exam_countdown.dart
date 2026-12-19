import 'package:flutter/material.dart';

import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../data/norie_exam_goal_store.dart';
import '../domain/norie_exam_goal.dart';
import 'norie_exam_goal_screen.dart';

/// Home's countdown line: days to the exam and today's pace, or a quiet
/// invitation to set an exam date.
class NorieExamCountdown extends StatelessWidget {
  const NorieExamCountdown({super.key, this.today});

  /// For tests; defaults to now.
  final DateTime? today;

  void _open(BuildContext context) => Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const NorieExamGoalScreen()));

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge(
            [NorieExamGoalStore.instance, NorieProgression.instance]),
        builder: (context, _) {
          final goal = NorieExamGoalStore.instance.goal;
          if (goal == null) {
            return Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const ValueKey('set-exam-goal'),
                onPressed: () => _open(context),
                icon: const Icon(Icons.flag_rounded, size: 18),
                label: const Text('Preparing for an exam? Set your date'),
              ),
            );
          }
          final plan = NorieExamPlan.from(goal,
              today: today ?? DateTime.now(),
              lessonsLeft:
                  norieLessonsLeftForGoal(goal, NorieProgression.instance));
          final headline = plan.headline(goal);
          final advice = plan.advice(goal.lessonIds == null
              ? 'Scientific Measurement'
              : 'planned science');
          final urgent = plan.phase == NoriePacePhase.review ||
              plan.phase == NoriePacePhase.examDay;
          final color = urgent ? NorieColors.orange : NorieColors.cyan;
          return Semantics(
            button: true,
            label: '$headline. $advice',
            excludeSemantics: true,
            child: InkWell(
              key: const ValueKey('exam-countdown'),
              borderRadius: BorderRadius.circular(16),
              onTap: () => _open(context),
              child: Container(
                padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: color.withValues(alpha: .28)),
                ),
                child: Row(children: [
                  Icon(Icons.flag_rounded, color: color, size: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(headline,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w900)),
                          const SizedBox(height: 2),
                          Text(advice,
                              style: const TextStyle(
                                  color: NorieColors.textSecondary,
                                  fontSize: 12.5,
                                  height: 1.3)),
                        ]),
                  ),
                  Icon(Icons.chevron_right_rounded, color: color),
                ]),
              ),
            ),
          );
        },
      );
}
