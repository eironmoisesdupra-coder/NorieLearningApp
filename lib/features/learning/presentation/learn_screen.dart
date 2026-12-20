import 'package:flutter/material.dart';

import '../../../core/mascot/norie_mascot_scope.dart';
import '../../../core/mascot/tutorial/norie_tutorial_models.dart';
import '../../../core/mascot/tutorial/norie_tutorial_overlay.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../../core/widgets/science_scene.dart';
import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../common/presentation/coming_soon_screen.dart';
import '../../navigation/presentation/norie_drawer.dart';
import '../../progress/presentation/progress_screen.dart';
import '../../study/presentation/study_generator_screen.dart';
import '../../study/presentation/study_hub_screen.dart';
import 'anatomy_lab_placeholder_screen.dart';
import 'learn_continue_card.dart';
import 'science_study_tools.dart';
import 'science_tracks.dart';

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

  void _openAi() => _push(
      const StudyGeneratorScreen(initialQuestionCount: _defaultQuestionCount));

  void _openAnatomy() {
    NorieProgression.instance.recordSubjectExplored('3D Anatomy Lab');
    _push(const AnatomyLabPlaceholderScreen());
  }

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
          child: ScienceScene(
              sky: ScienceSky.biology,
              subtle: true,
              child: SafeArea(
                  child: Center(
                      child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: ListView(
                  key: const PageStorageKey('learn-hub'),
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
                  children: [
                    ScienceBanner(
                        accent: const Color(0xff57e7b8),
                        child: Builder(
                            builder: (drawerContext) => _LearnHeader(
                                onTabSelected: widget.onTabSelected,
                                onMenuPressed: () =>
                                    Scaffold.of(drawerContext).openDrawer()))),
                    const SizedBox(height: 14),
                    NoriePopIn(
                        child: LearnContinueCard(
                            onChooseSubject: _scrollToSubjects)),
                    const SizedBox(height: 22),
                    NorieTutorialTarget(
                      id: 'learn.subjects',
                      child: _SectionTitle(
                        key: _subjectsKey,
                        title: 'Science',
                        subtitle:
                            'Pick a field. Senior high lessons work offline. College is planned.',
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Column(children: [
                      ScienceStudyTools(),
                      SizedBox(height: 8),
                      ScienceFieldGrid(compact: true),
                    ]),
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
              )))),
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
                child: _wrapTarget(doors[i], i),
              ),
          ],
        );
      });

  Widget _wrapTarget(_HubDoor door, int index) {
    final tile = NoriePopIn(index: index + 1, child: _HubTile(door: door));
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
    return NorieChunkyCard(
      accent: color,
      onTap: door.onTap,
      semanticLabel: door.title,
      radius: 22,
      padding: const EdgeInsets.all(15),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 106),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(children: [
              NorieSticker(icon: door.icon, color: color, size: 46, wiggles: 1),
              const Spacer(),
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .2),
                  shape: BoxShape.circle,
                ),
                child:
                    Icon(Icons.arrow_forward_rounded, size: 16, color: color),
              ),
            ]),
            const SizedBox(height: 12),
            Text(door.title,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w900, height: 1.2)),
            const SizedBox(height: 4),
            Text(door.subtitle,
                style: const TextStyle(
                    color: NorieColors.textSecondary,
                    fontSize: 11,
                    height: 1.35)),
          ],
        ),
      ),
    );
  }
}

class _LearnHeader extends StatelessWidget {
  const _LearnHeader({required this.onMenuPressed, this.onTabSelected});

  final ValueChanged<int>? onTabSelected;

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
            onPressed: () =>
                NorieMascotScope.maybeOf(context)?.showAssistant(onTabSelected),
            tooltip: 'Ask Norie',
            style: IconButton.styleFrom(
              backgroundColor: NorieColors.surface,
              foregroundColor: NorieColors.cyan,
              side: const BorderSide(color: NorieColors.border),
              minimumSize: const Size(44, 44),
            ),
            icon: const ExcludeSemantics(
                child: Norie2D(action: Norie2DAction.wave, size: 36)),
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
