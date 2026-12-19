import 'package:flutter/material.dart';

import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../domain/science_lesson.dart';
import '../data/science_review.dart';
import '../data/science_tutor.dart';
import 'science_assessment.dart';
import 'science_cheat_sheet.dart';
import 'science_lesson_player.dart';

/// Courses → units → lessons for one level of a Science field.
class ScienceCourseList extends StatelessWidget {
  const ScienceCourseList(
      {super.key,
      required this.courses,
      required this.accent,
      this.period,
      this.category = 'Chemistry'});

  final List<ScienceCourse> courses;
  final String? period;
  final Color accent;
  final String category;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: NorieProgression.instance,
        builder: (context, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final course in courses)
              if (period == null ||
                  course.units.any((u) => u.period == period)) ...[
                Padding(
                  padding: const EdgeInsets.only(top: 6, bottom: 10),
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Flexible(
                            child: Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 6,
                                children: [
                              CircleAvatar(
                                  radius: 17,
                                  backgroundColor:
                                      accent.withValues(alpha: .16),
                                  child: Icon(
                                      switch (category) {
                                        'Biology' => Icons.biotech_rounded,
                                        'Physics' => Icons.bolt_rounded,
                                        'Earth & Space' => Icons.public_rounded,
                                        _ => Icons.science_rounded,
                                      },
                                      color: accent,
                                      size: 22)),
                              Text(course.title,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900))
                            ])),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(course.subtitle,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: NorieColors.textSecondary,
                                  fontSize: 12)),
                        ),
                      ]),
                ),
                for (var i = 0; i < course.units.length; i++)
                  if (period == null || course.units[i].period == period)
                    _UnitCard(
                      number: i + 1,
                      initiallyExpanded: period == null
                          ? i == 0
                          : i ==
                              course.units
                                  .indexWhere((u) => u.period == period),
                      unit: course.units[i],
                      accent: accent,
                      category: category,
                    ),
                const SizedBox(height: 12),
              ],
          ],
        ),
      );
}

class _UnitCard extends StatelessWidget {
  const _UnitCard({
    required this.number,
    required this.initiallyExpanded,
    required this.unit,
    required this.accent,
    required this.category,
  });

  final int number;
  final bool initiallyExpanded;
  final ScienceUnit unit;
  final Color accent;
  final String category;

  @override
  Widget build(BuildContext context) {
    final progress = NorieProgression.instance;
    final done =
        unit.lessons.where((l) => progress.isTopicCompleted(l.id)).length;
    final header = Row(children: [
      Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: unit.available
              ? accent.withValues(alpha: .2)
              : Colors.white.withValues(alpha: .05),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text('$number',
            style: TextStyle(
                fontWeight: FontWeight.w900,
                color: unit.available ? accent : NorieColors.textSecondary)),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (unit.period case final period?)
            Text(period, style: TextStyle(color: accent, fontSize: 12)),
          Text(unit.title,
              style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  color: unit.available
                      ? NorieColors.textPrimary
                      : NorieColors.textSecondary)),
          Text(
              unit.available
                  ? '$done/${unit.lessons.length} lessons done'
                  : unit.planned.isEmpty
                      ? 'Coming soon'
                      : 'Coming soon · ${unit.planned.length} lessons planned',
              style: TextStyle(
                  fontSize: 12,
                  color: unit.available ? accent : NorieColors.textSecondary)),
        ]),
      ),
    ]);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: NorieColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
              color: unit.available
                  ? accent.withValues(alpha: .4)
                  : NorieColors.border),
        ),
        child: unit.available
            ? Theme(
                data: Theme.of(context)
                    .copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  key: PageStorageKey('unit:${unit.title}'),
                  initiallyExpanded: initiallyExpanded,
                  tilePadding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
                  childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  iconColor: accent,
                  collapsedIconColor: accent,
                  title: header,
                  children: [
                    for (var i = 0; i < unit.lessons.length; i++)
                      _LessonRow(
                        index: i + 1,
                        lesson: unit.lessons[i],
                        unitTitle: unit.title,
                        accent: accent,
                        category: category,
                        done: progress.isTopicCompleted(unit.lessons[i].id),
                        next: i ==
                            unit.lessons.indexWhere((lesson) =>
                                !progress.isTopicCompleted(lesson.id)),
                        last: i == unit.lessons.length - 1,
                      ),
                    if (done == unit.lessons.length)
                      ListenableBuilder(
                        listenable: ScienceReview.instance,
                        builder: (context, _) {
                          final result =
                              ScienceReview.instance.latest(unitExamKey(unit));
                          return FilledButton.tonalIcon(
                            icon: const Icon(Icons.fact_check_outlined),
                            label: Text(result == null
                                ? 'Take unit exam'
                                : 'Retake unit exam · Last: ${result.correct}/${result.attempts}'),
                            onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                    builder: (_) =>
                                        ScienceAssessment.exam(unit))),
                          );
                        },
                      )
                    else
                      const Text('Finish all lessons to unlock the unit exam.',
                          style: TextStyle(color: NorieColors.textSecondary)),
                  ],
                ),
              )
            : unit.planned.isEmpty
                ? Padding(padding: const EdgeInsets.all(12), child: header)
                : Theme(
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      key: PageStorageKey('planned:${unit.title}'),
                      tilePadding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
                      childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                      iconColor: NorieColors.textSecondary,
                      collapsedIconColor: NorieColors.textSecondary,
                      title: header,
                      children: [
                        for (var i = 0; i < unit.planned.length; i++)
                          _PlannedRow(index: i + 1, title: unit.planned[i]),
                      ],
                    ),
                  ),
      ),
    );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({
    required this.index,
    required this.lesson,
    required this.unitTitle,
    required this.accent,
    required this.category,
    required this.done,
    required this.next,
    required this.last,
  });

  final int index;
  final ScienceLesson lesson;
  final String unitTitle;
  final Color accent;
  final String category;
  final bool done;
  final bool next, last;

  @override
  Widget build(BuildContext context) => Stack(children: [
        Positioned(
            left: 23,
            top: index == 1 ? 26 : 0,
            bottom: last ? 26 : 0,
            child: ColoredBox(
                color: accent.withValues(alpha: .35),
                child: const SizedBox(width: 2))),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Material(
            color: next
                ? accent.withValues(alpha: .13)
                : Colors.white.withValues(alpha: .03),
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => ScienceLessonPlayer(
                      lesson: lesson,
                      unitTitle: unitTitle,
                      accent: accent,
                      category: category))),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Row(children: [
                  DecoratedBox(
                      decoration: const BoxDecoration(
                          color: NorieColors.background,
                          shape: BoxShape.circle),
                      child: Icon(
                          done
                              ? Icons.check_circle_rounded
                              : next
                                  ? Icons.play_circle_fill_rounded
                                  : Icons.radio_button_unchecked_rounded,
                          semanticLabel: done
                              ? 'Completed'
                              : next
                                  ? 'Next lesson'
                                  : 'Available',
                          color: done ? const Color(0xFF34D399) : accent)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('$index. ${lesson.title}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700)),
                          Text('${lesson.minutes} min',
                              style: const TextStyle(
                                  color: NorieColors.textSecondary,
                                  fontSize: 12)),
                        ]),
                  ),
                  if (lesson.cheatSheet != null)
                    IconButton(
                      tooltip: 'Cheat sheet: ${lesson.title}',
                      visualDensity: VisualDensity.compact,
                      onPressed: () =>
                          showScienceCheatSheet(context, lesson, accent),
                      icon:
                          Icon(Icons.bookmark_rounded, color: accent, size: 20),
                    ),
                ]),
              ),
            ),
          ),
        )
      ]);
}

class _PlannedRow extends StatelessWidget {
  const _PlannedRow({required this.index, required this.title});

  final int index;
  final String title;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(top: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .02),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: NorieColors.border),
        ),
        child: Row(children: [
          const Icon(Icons.lock_clock_rounded,
              color: NorieColors.textSecondary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text('$index. $title',
                style: const TextStyle(color: NorieColors.textSecondary)),
          ),
          const Text('Soon',
              style: TextStyle(
                  color: NorieColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w800)),
        ]),
      );
}
