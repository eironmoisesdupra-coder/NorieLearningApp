import 'package:flutter/material.dart';

import '../../../core/mascot/norie_mascot_scope.dart';
import '../../../core/mascot/tutorial/norie_tutorial_models.dart';
import '../../../core/mascot/tutorial/norie_tutorial_overlay.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../common/presentation/coming_soon_screen.dart';
import '../../content/presentation/norie_grade_select_screen.dart';
import '../../content/presentation/norie_subject_world_map.dart';
import '../../navigation/presentation/norie_drawer.dart';
import '../../progress/presentation/progress_screen.dart';
import '../../study/presentation/study_generator_screen.dart';
import '../../study/presentation/study_hub_screen.dart';
import '../../classroom/presentation/norie_classroom_hub_screen.dart';
import '../../seasonal/presentation/norie_seasonal_hub_screen.dart';
import 'anatomy_lab_placeholder_screen.dart';
import 'learn_continue_card.dart';
import 'science_tracks.dart';
import '../../../core/product/norie_product_focus.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    this.embedded = false,
    this.onTabSelected,
  });

  final bool embedded;
  final ValueChanged<int>? onTabSelected;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  static const _defaultQuestionCount = 10;

  void _push(Widget screen) => Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => screen));

  void _openSubject(String subject, IconData icon, Color accent) {
    NorieProgression.instance.recordSubjectExplored(subject);
    _push(NorieGradeSelectScreen(subject: subject, icon: icon, accent: accent));
  }

  void _openScienceHub() {
    NorieProgression.instance.recordSubjectExplored('Science');
    _push(const ScienceHubScreen());
  }

  void _openAi() => _push(
      const StudyGeneratorScreen(initialQuestionCount: _defaultQuestionCount));

  void _openAnatomy() {
    NorieProgression.instance.recordSubjectExplored('3D Anatomy Lab');
    _push(const AnatomyLabPlaceholderScreen());
  }

  List<_HubDoor> get _subjectDoors => [
        if (NorieProductFocus.showsSubject('Mathematics'))
          _HubDoor(
              'Mathematics',
              'Grades 1 to College',
              Icons.calculate_rounded,
              NorieColors.primary,
              () => _openSubject(
                  'Mathematics', Icons.calculate_rounded, NorieColors.primary)),
        _HubDoor(
            'Science',
            NorieProductFocus.scienceOnly
                ? 'Physics · Chemistry · Biology · Earth & Space'
                : 'Chemistry | Biology | Physics | Earth Science',
            Icons.science_rounded,
            NorieColors.green,
            NorieProductFocus.scienceOnly
                ? _openScienceHub
                : () => _openSubject(
                    'Science', Icons.science_rounded, NorieColors.green)),
        if (NorieProductFocus.showsSubject('English'))
          _HubDoor(
              'English',
              'Grades 1 to College',
              Icons.menu_book_rounded,
              NorieColors.orange,
              () => _openSubject(
                  'English', Icons.menu_book_rounded, NorieColors.orange)),
        if (NorieProductFocus.showsSubject('Filipino'))
          _HubDoor(
              'Filipino',
              'Grade 1 pilot',
              Icons.translate_rounded,
              NorieColors.violet,
              () => _openSubject(
                  'Filipino', Icons.translate_rounded, NorieColors.violet)),
        if (NorieProductFocus.showsSubject('Araling Panlipunan'))
          _HubDoor(
              'Araling Panlipunan',
              'Grade 1 pilot',
              Icons.public_rounded,
              NorieColors.cyan,
              () => _openSubject('Araling Panlipunan', Icons.public_rounded,
                  NorieColors.cyan)),
        if (NorieProductFocus.showsSubjectWorldMap)
          _HubDoor(
              'Subject World Map',
              'Five islands · pick a grade',
              Icons.map_rounded,
              NorieColors.cyan,
              () => _push(const NorieSubjectWorldMap())),
      ];

  List<_HubDoor> get _toolDoors => [
        _HubDoor('3D Anatomy Lab', 'Explore structures · identification quiz',
            Icons.accessibility_new_rounded, NorieColors.cyan, _openAnatomy),
        _HubDoor(
            'AI Study Material Generator',
            'Turn your notes, files and photos into practice',
            Icons.auto_awesome_rounded,
            NorieColors.violet,
            _openAi,
            tutorialId: 'learn.ai'),
        _HubDoor(
            'Saved Study Sets',
            'Review sets you already made',
            Icons.library_books_rounded,
            NorieColors.magenta,
            () => _push(const StudyHubScreen())),
        if (NorieProductFocus.showsClassroom)
          _HubDoor(
              'Classroom',
              'Build, share and complete assignments offline',
              Icons.school_rounded,
              NorieColors.cyan,
              () => _push(const NorieClassroomHubScreen())),
        if (NorieProductFocus.showsSeasonal)
          _HubDoor(
              'Seasonal Learning',
              'Optional missions and keepsakes',
              Icons.celebration_outlined,
              NorieColors.violet,
              () => _push(const NorieSeasonalHubScreen())),
      ];

  @override
  Widget build(BuildContext context) => Scaffold(
        drawer: NorieDrawer(
            selectedSection: NorieDrawerSection.learn,
            onTabSelected: widget.onTabSelected),
        drawerEdgeDragWidth: 48,
        body: NorieTutorialEntry(
          definition: NorieTutorialCatalog.learn,
          autoStart: false,
          child: SafeArea(
              child: Center(
                  child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              key: const PageStorageKey('learn-hub'),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
              children: [
                Builder(
                    builder: (drawerContext) => _LearnHeader(
                        onMenuPressed: () =>
                            Scaffold.of(drawerContext).openDrawer())),
                const SizedBox(height: 14),
                LearnContinueCard(onChooseSubject: _scrollToSubjects),
                const SizedBox(height: 22),
                NorieTutorialTarget(
                  id: 'learn.subjects',
                  child: _SectionTitle(
                    key: _subjectsKey,
                    title: NorieProductFocus.scienceOnly
                        ? 'Your subject'
                        : 'Subjects',
                    subtitle: NorieProductFocus.scienceOnly
                        ? 'Grade 11 STEM to college. Works offline.'
                        : 'Choose a subject and grade. Lessons work offline.',
                  ),
                ),
                const SizedBox(height: 12),
                _HubGrid(doors: _subjectDoors),
                const SizedBox(height: 22),
                const _SectionTitle(
                  title: 'Labs & study tools',
                  subtitle:
                      'Explore the body in 3D, or turn your own material into practice.',
                ),
                const SizedBox(height: 12),
                _HubGrid(doors: _toolDoors),
              ],
            ),
          ))),
        ),
        bottomNavigationBar: widget.embedded
            ? null
            : _LearnBottomNavigation(onTabSelected: widget.onTabSelected),
      );

  final _subjectsKey = GlobalKey();

  void _scrollToSubjects() {
    final target = _subjectsKey.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(target,
          duration: const Duration(milliseconds: 350), alignment: .05);
    }
  }
}

class _HubDoor {
  const _HubDoor(this.title, this.subtitle, this.icon, this.color, this.onTap,
      {this.tutorialId});

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final String? tutorialId;
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text(subtitle,
              style: const TextStyle(
                  color: NorieColors.textSecondary, fontSize: 12, height: 1.4)),
        ],
      );
}

/// Two columns on ordinary phones; one column on narrow screens or with large
/// text so titles never clip. A lone item always takes the full width.
class _HubGrid extends StatelessWidget {
  const _HubGrid({required this.doors});

  final List<_HubDoor> doors;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, c) {
        final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
        final columns =
            doors.length > 1 && c.maxWidth >= 340 && scale < 1.35 ? 2 : 1;
        const gap = 12.0;
        final width = (c.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (var i = 0; i < doors.length; i++)
              SizedBox(
                // An odd last tile spans the row instead of leaving a hole.
                width:
                    columns == 2 && i == doors.length - 1 && doors.length.isOdd
                        ? c.maxWidth
                        : width,
                child: _wrapTarget(doors[i]),
              ),
          ],
        );
      });

  Widget _wrapTarget(_HubDoor door) {
    final tile = _HubTile(door: door);
    return door.tutorialId == null
        ? tile
        : NorieTutorialTarget(id: door.tutorialId!, child: tile);
  }
}

class _HubTile extends StatelessWidget {
  const _HubTile({required this.door});

  final _HubDoor door;

  @override
  Widget build(BuildContext context) {
    final color = door.color;
    return Semantics(
      button: true,
      label: door.title,
      excludeSemantics: false,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: door.onTap,
          borderRadius: BorderRadius.circular(22),
          child: Ink(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  color.withValues(alpha: .16),
                  NorieColors.surface.withValues(alpha: .96),
                ],
              ),
              border: Border.all(color: color.withValues(alpha: .35)),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 112),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: color.withValues(alpha: .18),
                        border: Border.all(color: color.withValues(alpha: .35)),
                      ),
                      child: Icon(door.icon, color: color, size: 26),
                    ),
                    const Spacer(),
                    const Icon(Icons.arrow_forward_rounded,
                        size: 18, color: NorieColors.textSecondary),
                  ]),
                  const SizedBox(height: 12),
                  Text(door.title,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          height: 1.2)),
                  const SizedBox(height: 4),
                  Text(door.subtitle,
                      style: const TextStyle(
                          color: NorieColors.textSecondary,
                          fontSize: 11,
                          height: 1.35)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LearnHeader extends StatelessWidget {
  const _LearnHeader({required this.onMenuPressed});

  final VoidCallback onMenuPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        NorieTutorialTarget(
          id: 'learn.menu',
          child: IconButton(
            onPressed: onMenuPressed,
            tooltip: 'Open menu',
            style: IconButton.styleFrom(
              backgroundColor: NorieColors.surface,
              side: const BorderSide(color: NorieColors.border),
            ),
            icon: const Icon(Icons.menu_rounded),
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Learn',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                'Subjects · Practice · AI-based tools',
                style: TextStyle(
                  color: NorieColors.textSecondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        const NorieTutorialReplayButton(
          definition: NorieTutorialCatalog.learn,
        ),
        NorieTutorialTarget(
          id: 'learn.search',
          child: IconButton(
            onPressed: () => NorieMascotScope.maybeOf(context)?.showAssistant(),
            tooltip: 'Ask Norie',
            style: IconButton.styleFrom(
              backgroundColor: NorieColors.surface,
              foregroundColor: NorieColors.cyan,
              side: const BorderSide(color: NorieColors.border),
              minimumSize: const Size(44, 44),
            ),
            icon: const Icon(Icons.search_rounded),
          ),
        ),
      ],
    );
  }
}

class _LearnBottomNavigation extends StatelessWidget {
  const _LearnBottomNavigation({this.onTabSelected});

  final ValueChanged<int>? onTabSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 1,
      onDestinationSelected: (index) {
        if (onTabSelected != null) {
          onTabSelected!(index);
          return;
        }
        if (index == 1) return;
        if (index == 3) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => const ProgressScreen(),
            ),
          );
          return;
        }

        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ComingSoonScreen(
              title: switch (index) {
                0 => 'Home',
                2 => 'Challenge',
                4 => 'Profile',
                _ => 'Norie Learning',
              },
              subtitle: index == 0
                  ? 'Use the back button to return Home in this preview.'
                  : 'This navigation destination is still being built.',
              icon: switch (index) {
                0 => Icons.home_rounded,
                2 => Icons.emoji_events_rounded,
                4 => Icons.person_rounded,
                _ => Icons.auto_awesome_rounded,
              },
            ),
          ),
        );
      },
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
        NavigationDestination(
          icon: Icon(Icons.menu_book_rounded),
          label: 'Learn',
        ),
        NavigationDestination(
          icon: Icon(Icons.emoji_events_rounded),
          label: 'Challenge',
        ),
        NavigationDestination(
          icon: Icon(Icons.bar_chart_rounded),
          label: 'Progress',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_rounded),
          label: 'Profile',
        ),
      ],
    );
  }
}
