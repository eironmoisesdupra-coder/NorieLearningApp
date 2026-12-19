import 'package:flutter/material.dart';

import '../../../core/account/norie_account_service.dart';
import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../../core/mascot/tutorial/norie_tutorial_models.dart';
import '../../../core/mascot/tutorial/norie_tutorial_overlay.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_credit_coin.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../learning/presentation/learn_continue_card.dart';
import '../../learning/presentation/science_study_tools.dart';
import '../../science/data/science_review.dart';
import '../../../core/widgets/norie_logo_mark.dart';
import '../../../core/widgets/norie_ambient_backdrop.dart';
import '../../challenge/presentation/challenge_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../learning/presentation/learn_screen.dart';
import '../../navigation/presentation/norie_drawer.dart';
import '../../progress/presentation/progress_screen.dart';
import '../../goals/presentation/norie_exam_countdown.dart';
import '../../study/presentation/study_generator_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.embedded = false,
    this.onTabSelected,
  });

  final bool embedded;
  final ValueChanged<int>? onTabSelected;

  void _openTab(BuildContext context, int index) {
    if (onTabSelected != null) {
      onTabSelected!(index);
      return;
    }
    final destination = switch (index) {
      1 => const LearnScreen(),
      2 => const ChallengeScreen(),
      3 => const ProgressScreen(),
      4 => const ProfileScreen(),
      _ => null,
    };
    if (destination == null) return;
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => destination));
  }

  void _openAiNotes(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => const StudyGeneratorScreen(initialQuestionCount: 10)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NorieDrawer(
        selectedSection: NorieDrawerSection.home,
        onTabSelected: onTabSelected,
      ),
      drawerEdgeDragWidth: 48,
      body: NorieTutorialEntry(
        definition: NorieTutorialCatalog.complete,
        autoStart: false,
        child: Stack(
          children: [
            const Positioned.fill(child: NorieAmbientBackdrop()),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final contentWidth =
                      constraints.maxWidth > 760 ? 720.0 : constraints.maxWidth;

                  return Center(
                    child: SizedBox(
                      width: contentWidth,
                      child: CustomScrollView(
                        slivers: [
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(20, 18, 20, 110),
                            sliver: SliverList.list(
                              children: [
                                Builder(
                                  builder: (drawerContext) => _Header(
                                    onMenuPressed: () =>
                                        Scaffold.of(drawerContext).openDrawer(),
                                  ),
                                ),
                                const SizedBox(height: 14),
                                const NoriePopIn(child: _Greeting()),
                                const SizedBox(height: 10),
                                const _LevelTrack(),
                                const SizedBox(height: 8),
                                const NorieExamCountdown(),
                                const SizedBox(height: 10),
                                NoriePopIn(
                                  index: 1,
                                  child: NorieTutorialTarget(
                                    id: 'home.learn',
                                    child: LearnContinueCard(
                                        onChooseSubject: () =>
                                            _openTab(context, 1)),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                const _SectionLabel('Practice'),
                                const SizedBox(height: 10),
                                const _DueReview(),
                                NoriePopIn(
                                  index: 2,
                                  child: _AiNotesCard(
                                      onTap: () => _openAiNotes(context)),
                                ),
                                const SizedBox(height: 12),
                                NoriePopIn(
                                  index: 3,
                                  child: _DailyChallengeCard(
                                      onTap: () => _openTab(context, 2)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: embedded
          ? null
          : _BottomNavigation(
              onTabSelected: (index) => _openTab(context, index)),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onMenuPressed});

  final VoidCallback onMenuPressed;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: NorieProgression.instance,
      builder: (context, _) {
        final progression = NorieProgression.instance.snapshot;

        return LayoutBuilder(builder: (context, constraints) {
          // Phones keep the pill in the row by dropping the word mark; only
          // very narrow screens or large text move the pill to its own line.
          final compact = constraints.maxWidth < 300 ||
              MediaQuery.textScalerOf(context).scale(16) > 20;
          final showTitle = constraints.maxWidth >= 430;
          final header = Row(
            children: [
              NorieTutorialTarget(
                id: 'home.menu',
                child: IconButton(
                  onPressed: onMenuPressed,
                  tooltip: 'Open menu',
                  style: IconButton.styleFrom(
                    backgroundColor: NorieColors.surface,
                    foregroundColor: NorieColors.textPrimary,
                    side: const BorderSide(color: NorieColors.border),
                    minimumSize: const Size(42, 42),
                  ),
                  icon: const Icon(Icons.menu_rounded),
                ),
              ),
              const SizedBox(width: 8),
              const NorieLogoMark(size: 42, showGlow: false),
              const SizedBox(width: 10),
              Expanded(
                child: showTitle
                    ? const Text(
                        'Norie Learning',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w800),
                      )
                    : const SizedBox.shrink(),
              ),
              const NorieTutorialReplayButton(
                definition: NorieTutorialCatalog.home,
              ),
              if (!compact)
                _HomeBalancePill(
                  streak: NorieProgression.instance.currentStreak,
                  xp: progression.totalXp,
                  credits: NorieProgression.instance.credits,
                ),
            ],
          );
          return compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                      header,
                      const SizedBox(height: 8),
                      Align(
                          alignment: Alignment.centerRight,
                          child: _HomeBalancePill(
                              streak: NorieProgression.instance.currentStreak,
                              xp: progression.totalXp,
                              credits: NorieProgression.instance.credits)),
                    ])
              : header;
        });
      },
    );
  }
}

class _HomeBalancePill extends StatelessWidget {
  const _HomeBalancePill({
    required this.streak,
    required this.xp,
    required this.credits,
  });

  final int streak;
  final int xp;
  final int credits;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$streak day streak, $xp XP, $credits credits',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
        decoration: BoxDecoration(
          color: NorieColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: NorieColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.local_fire_department_rounded,
              size: 16,
              color: NorieColors.orange,
            ),
            const SizedBox(width: 3),
            Text(
              '$streak',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
            Container(
              width: 1,
              height: 16,
              margin: const EdgeInsets.symmetric(horizontal: 7),
              color: NorieColors.border,
            ),
            const Icon(
              Icons.star_rounded,
              size: 16,
              color: NorieColors.cyan,
            ),
            const SizedBox(width: 4),
            Text(
              '$xp XP',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
            Container(
              width: 1,
              height: 16,
              margin: const EdgeInsets.symmetric(horizontal: 7),
              color: NorieColors.border,
            ),
            const NorieCreditCoin(size: 18),
            const SizedBox(width: 4),
            Text(
              '$credits',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: NorieProgression.instance,
      builder: (context, _) {
        final progression = NorieProgression.instance;
        final studied = progression.studiedToday;
        final streak = progression.currentStreak;
        final days = progression.recentStudyDays;
        final returning = days > 0 || progression.snapshot.totalXp > 0;
        final line = studied
            ? 'Daily goal met! $streak-day streak.'
            : streak > 0
                ? 'Finish one study session to keep your $streak-day streak.'
                : 'Daily goal: finish one study session.';
        return Row(
          children: [
            // Norie waves once, then settles into a calm idle.
            const Norie2D(
                key: ValueKey('home-norie'),
                action: Norie2DAction.wave,
                size: 80),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    returning ? 'Welcome back!' : "Hi, I'm Norie!",
                    style: const TextStyle(
                        fontSize: 22, height: 1.1, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    line,
                    style: const TextStyle(
                        color: Color(0xFFD1DCF2), fontSize: 14, height: 1.3),
                  ),
                  if (returning) ...[
                    const SizedBox(height: 6),
                    Text('Studied $days of the last 7 days',
                        style: const TextStyle(color: NorieColors.cyan)),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _LevelTrack extends StatelessWidget {
  const _LevelTrack();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: NorieProgression.instance,
        builder: (context, child) {
          final rank = NorieProgression.instance.snapshot;
          final target = rank.isMaxLevel
              ? 'Max level'
              : '${rank.xpRequiredForNextLevel - rank.xpIntoLevel} XP to level ${rank.level + 1}';
          final value = rank.isMaxLevel ? 1.0 : rank.progress;
          Widget bar(double amount) => LinearProgressIndicator(
                value: amount,
                minHeight: 7,
                borderRadius: BorderRadius.circular(4),
                backgroundColor: const Color(0xFF293959),
                color: NorieColors.cyan,
                semanticsLabel: target,
              );
          return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 8,
                    children: [
                      Text('Level ${rank.level} · ${rank.title}',
                          style: const TextStyle(
                              color: Color(0xFFFFCA58),
                              fontWeight: FontWeight.w900,
                              fontSize: 13)),
                        ExcludeSemantics(
                          child: Text(target,
                            style: const TextStyle(fontSize: 13))),
                    ]),
                const SizedBox(height: 5),
                if (NorieMotion.reduced(context))
                  bar(value)
                else
                  TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: value),
                      duration: const Duration(milliseconds: 550),
                      curve: Curves.easeOutCubic,
                      builder: (context, amount, child) => bar(amount)),
              ]);
        },
      );
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
        header: true,
        child: Text(text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
      );
}

class _DueReview extends StatelessWidget {
  const _DueReview();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([
          ScienceReview.instance,
          NorieAccountService.instance,
        ]),
        builder: (context, _) {
          final due = ScienceReview.instance.due();
          if (due.isEmpty) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _InfoCard(
              icon: Icons.history_edu_rounded,
              iconColor: NorieColors.cyan,
              title: 'Review due',
              subtitle: 'Start with ${due.first.place.lesson.title}',
              trailing: '${due.length}',
              onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => const ScienceDrill(mistakesOnly: false),
              )),
            ),
          );
        },
      );
}

class _AiNotesCard extends StatelessWidget {
  const _AiNotesCard({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      onTap: onTap,
      icon: Icons.auto_awesome_rounded,
      iconColor: NorieColors.cyan,
      title: 'Turn your notes into a quiz',
      subtitle:
          'Paste notes or a reviewer. Norie writes practice questions from them.',
      trailing: 'AI',
      trailingColor: NorieColors.cyan,
    );
  }
}

class _DailyChallengeCard extends StatelessWidget {
  const _DailyChallengeCard({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final progression = NorieProgression.instance;
    return ListenableBuilder(
      listenable: progression,
      builder: (context, _) => _InfoCard(
        onTap: onTap,
        icon: Icons.track_changes_rounded,
        iconColor: NorieColors.magenta,
        title: 'Daily Challenge',
        subtitle: progression.dailyChallengeCompletedToday
            ? 'Completed today · replay available in Challenge.'
            : 'Solve 5 science questions and earn today’s bonus.',
        trailing: progression.dailyChallengeCompletedToday ? 'DONE' : '+100 XP',
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.trailingColor = NorieColors.orange,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String trailing;
  final Color trailingColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return NorieChunkyCard(
      accent: iconColor,
      onTap: onTap,
      child: Row(
        children: [
          NorieSticker(icon: icon, color: iconColor, size: 48, wiggles: 1),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w900, fontSize: 15)),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: NorieColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          NorieBadge(trailing, color: trailingColor),
        ],
      ),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({required this.onTabSelected});

  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      onDestinationSelected: onTabSelected,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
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
