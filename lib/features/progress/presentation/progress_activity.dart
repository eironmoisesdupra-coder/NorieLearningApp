import 'package:flutter/material.dart';

import '../../../core/progression/norie_adventure_progress.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../profile/presentation/norie_appearance_studio.dart'
    show trophyLabel;
import '../../science/data/chemistry_catalog.dart';
import '../../science/domain/science_lesson.dart';

/// Learning activity, unit trophies and earlier trophies: the numbers that
/// used to sit on Profile. Progress shows them under mastery.
class ProgressActivitySection extends StatelessWidget {
  const ProgressActivitySection({super.key, required this.progression});

  final NorieProgression progression;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Learning activity',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          _ActivityCard(
            icon: Icons.menu_book_rounded,
            title: 'Lessons finished',
            value: '${progression.completedLessons}',
          ),
          const SizedBox(height: 10),
          _ActivityCard(
            icon: Icons.track_changes_rounded,
            title: 'Focused sessions',
            value: '${progression.studySessions}',
          ),
          const SizedBox(height: 10),
          _ActivityCard(
            icon: Icons.emoji_events_rounded,
            title: 'Challenge sessions',
            value: '${progression.challengeSessions}',
            subtitle:
                'Speed best: ${progression.speedBestScore}/10 · Weekly: ${progression.weeklyChallengeDays}/${NorieChallengeRules.weeklyGoalDays}',
          ),
          const SizedBox(height: 10),
          _ActivityCard(
            icon: Icons.explore_rounded,
            title: 'Subjects explored',
            value: '${progression.exploredSubjects.length}',
            subtitle: progression.exploredSubjects.isEmpty
                ? 'Open a field from Learn to build this list.'
                : progression.exploredSubjects.join(' · '),
          ),
          const SizedBox(height: 26),
          ScienceTrophyShelf(progression: progression),
          if (NorieAdventureProgress.instance.trophyIds.isNotEmpty) ...[
            const SizedBox(height: 18),
            const Text('Earlier trophies',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final id in NorieAdventureProgress.instance.trophyIds)
                Chip(
                    avatar: const Icon(Icons.emoji_events_rounded,
                        color: NorieColors.orange, size: 18),
                    label: Text(trophyLabel(id))),
            ]),
          ],
        ],
      );
}

class ScienceTrophyShelf extends StatefulWidget {
  const ScienceTrophyShelf({super.key, required this.progression});

  final NorieProgression progression;

  @override
  State<ScienceTrophyShelf> createState() => _ScienceTrophyShelfState();
}

class _ScienceTrophyShelfState extends State<ScienceTrophyShelf> {
  String _field = ScienceCatalog.branches.keys.first;

  @override
  Widget build(BuildContext context) {
    final progression = widget.progression;
    final units = [
      for (final course in ScienceCatalog.branches[_field]!)
        for (final unit in course.units)
          if (unit.available) (course, unit),
    ];
    bool earned(ScienceUnit unit) =>
        unit.lessons.every((l) => progression.isTopicCompleted(l.id));
    final done = units.where((u) => earned(u.$2)).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Science unit trophies',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
              ),
            ),
            Text(
              '$done/${units.length}',
              style: const TextStyle(
                color: NorieColors.cyan,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        const Text(
          'Finish every lesson in a unit to earn its trophy. New units appear here as lessons are added.',
          style: TextStyle(
            color: NorieColors.textSecondary,
            fontSize: 11.5,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 6, children: [
          for (final field in ScienceCatalog.branches.keys)
            ChoiceChip(
              selected: _field == field,
              label: Text(field),
              onSelected: (_) => setState(() => _field = field),
            ),
        ]),
        const SizedBox(height: 12),
        // A wrap rather than a fixed-height strip, so tiles grow with large
        // text instead of clipping.
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: [
            for (final (course, unit) in units)
              Builder(builder: (context) {
                final completed = unit.lessons
                    .where((l) => progression.isTopicCompleted(l.id))
                    .length;
                final got = earned(unit);
                return Semantics(
                  label: got
                      ? '${unit.title} trophy earned'
                      : '${unit.title} trophy, $completed of ${unit.lessons.length} lessons complete',
                  child: ExcludeSemantics(
                    child: Container(
                      width: 120,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: got
                            ? NorieColors.cyan.withValues(alpha: .10)
                            : NorieColors.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: got
                              ? NorieColors.cyan.withValues(alpha: .55)
                              : NorieColors.border,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            got
                                ? Icons.emoji_events_rounded
                                : Icons.emoji_events_outlined,
                            color: got
                                ? NorieColors.orange
                                : NorieColors.textSecondary,
                            size: 30,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            unit.title,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            got
                                ? 'Complete'
                                : '${course.title} · $completed/${unit.lessons.length}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: got
                                  ? NorieColors.green
                                  : NorieColors.textSecondary,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
          ],
        ),
      ],
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.icon,
    required this.title,
    required this.value,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String value;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NorieColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: NorieColors.border),
      ),
      child: Row(
        children: [
          const SizedBox(width: 2),
          Icon(icon, color: NorieColors.violet),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      color: NorieColors.textSecondary,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: NorieColors.cyan,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
