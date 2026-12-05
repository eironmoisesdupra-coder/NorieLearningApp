import 'package:flutter/material.dart';

import '../../../core/theme/norie_theme.dart';
import '../domain/science_lesson.dart';

/// The whole lesson on one screen: summary, key formulas, tips and tricks,
/// and a fun fact. Shown before practice and from the lesson list.
class ScienceCheatSheet extends StatelessWidget {
  const ScienceCheatSheet(
      {super.key, required this.lesson, required this.accent});

  final ScienceLesson lesson;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final sheet = lesson.cheatSheet;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _Box(
        accent: accent,
        icon: Icons.auto_stories_rounded,
        title: 'Summary',
        child: Text(lesson.recap,
            style: const TextStyle(fontSize: 15, height: 1.5)),
      ),
      if (sheet != null && sheet.formulas.isNotEmpty)
        _Box(
          accent: accent,
          icon: Icons.functions_rounded,
          title: 'Key formulas',
          child: Column(children: [
            for (final (label, formula) in sheet.formulas)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: .08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Wrap(
                    spacing: 10,
                    runSpacing: 2,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(label,
                          style: const TextStyle(
                              color: NorieColors.textSecondary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700)),
                      Text(formula,
                          style: TextStyle(
                              color: accent,
                              fontSize: 16,
                              fontWeight: FontWeight.w900)),
                    ]),
              ),
          ]),
        ),
      if (sheet != null && sheet.tips.isNotEmpty)
        _Box(
          accent: const Color(0xFF34D399),
          icon: Icons.tips_and_updates_rounded,
          title: 'Tips & tricks',
          child: Column(children: [
            for (final tip in sheet.tips)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Icon(Icons.star_rounded,
                            size: 18, color: Color(0xFF34D399)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                          child: Text(tip,
                              style:
                                  const TextStyle(fontSize: 15, height: 1.4))),
                    ]),
              ),
          ]),
        ),
      if (sheet?.funFact != null)
        _Box(
          accent: const Color(0xFFFBBF24),
          icon: Icons.emoji_objects_rounded,
          title: 'Did you know?',
          child: Text(sheet!.funFact!,
              style: const TextStyle(fontSize: 15, height: 1.45)),
        ),
    ]);
  }
}

/// Opens the cheat sheet as a draggable sheet, for review at any time.
Future<void> showScienceCheatSheet(
        BuildContext context, ScienceLesson lesson, Color accent) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: NorieColors.background,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: .85,
        minChildSize: .4,
        maxChildSize: .95,
        builder: (context, controller) => ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          children: [
            Text('Cheat sheet',
                style: TextStyle(
                    color: accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    letterSpacing: .8)),
            const SizedBox(height: 4),
            Text(lesson.title,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
            const SizedBox(height: 14),
            ScienceCheatSheet(lesson: lesson, accent: accent),
          ],
        ),
      ),
    );

class _Box extends StatelessWidget {
  const _Box(
      {required this.accent,
      required this.icon,
      required this.title,
      required this.child});

  final Color accent;
  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: NorieColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: accent.withValues(alpha: .35)),
        ),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Icon(icon, color: accent, size: 20),
            const SizedBox(width: 8),
            Flexible(
              child: Text(title,
                  style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.w900,
                      fontSize: 15)),
            ),
          ]),
          const SizedBox(height: 10),
          child,
        ]),
      );
}
