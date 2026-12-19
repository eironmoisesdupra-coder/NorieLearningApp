import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/mascot/tutorial/norie_tutorial_models.dart';
import '../../../core/mascot/tutorial/norie_tutorial_overlay.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_ambient_backdrop.dart';
import '../../navigation/presentation/norie_drawer.dart';
import '../../science/data/chemistry_catalog.dart';
import '../../../core/widgets/norie_fun.dart';
import 'challenge_quiz_screen.dart';
import 'weekly_challenge_screen.dart';

class ChallengeScreen extends StatefulWidget {
  const ChallengeScreen({
    super.key,
    this.onTabSelected,
  });

  final ValueChanged<int>? onTabSelected;

  @override
  State<ChallengeScreen> createState() => _ChallengeScreenState();
}

class _ChallengeScreenState extends State<ChallengeScreen> {
  String? _category;
  String? _level;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NorieDrawer(
        selectedSection: NorieDrawerSection.challenge,
        onTabSelected: widget.onTabSelected,
      ),
      drawerEdgeDragWidth: 48,
      body: NorieTutorialEntry(
        definition: NorieTutorialCatalog.challenge,
        autoStart: false,
        child: Stack(
          children: [
            const Positioned.fill(
              child: NorieAmbientBackdrop(
                primary: NorieColors.magenta,
                secondary: NorieColors.cyan,
              ),
            ),
            SafeArea(
              child: AnimatedBuilder(
                animation: NorieProgression.instance,
                builder: (context, _) {
                  final progression = NorieProgression.instance;

                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
                        children: [
                          Builder(
                            builder: (drawerContext) => Row(
                              children: [
                                NorieTutorialTarget(
                                  id: 'challenge.menu',
                                  child: IconButton(
                                    onPressed: () =>
                                        Scaffold.of(drawerContext).openDrawer(),
                                    tooltip: 'Open menu',
                                    style: IconButton.styleFrom(
                                      backgroundColor: NorieColors.surface,
                                      side: const BorderSide(
                                        color: NorieColors.border,
                                      ),
                                    ),
                                    icon: const Icon(Icons.menu_rounded),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Challenge',
                                        style: TextStyle(
                                          fontSize: 21,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                      Text(
                                        'Train · score · earn XP',
                                        style: TextStyle(
                                          color: NorieColors.textSecondary,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const NorieTutorialReplayButton(
                                  definition: NorieTutorialCatalog.challenge,
                                ),
                                _StatPill(
                                  icon: Icons.local_fire_department_rounded,
                                  value: '${progression.currentStreak}',
                                  color: NorieColors.orange,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          NoriePopIn(
                            child: NorieTutorialTarget(
                              id: 'challenge.hero',
                              child: _ChallengeHero(progression: progression),
                            ),
                          ),
                          const SizedBox(height: 18),
                          DropdownButtonFormField<String>(
                            decoration: const InputDecoration(
                                labelText: 'Practice field'),
                            initialValue: '',
                            isExpanded: true,
                            items: [
                              const DropdownMenuItem(
                                  value: '', child: Text('Mixed science')),
                              for (final field in ScienceCatalog.branches.keys)
                                DropdownMenuItem(
                                    value: field, child: Text(field)),
                            ],
                            onChanged: (field) => setState(() {
                              _category = field == '' ? null : field;
                            }),
                          ),
                          const SizedBox(height: 8),
                          Wrap(spacing: 6, children: [
                            for (final level in [
                              null,
                              ...ScienceCatalog.levels
                            ])
                              ChoiceChip(
                                label: Text(level ?? 'Both grades'),
                                selected: _level == level,
                                onSelected: (_) =>
                                    setState(() => _level = level),
                              ),
                          ]),
                          const Text(
                              'Finished lessons come first. Starter practice fills short rounds with new topics. Rewards are shared across fields.'),
                          const SizedBox(height: 14),
                          NoriePopIn(
                            index: 1,
                            child: NorieTutorialTarget(
                              id: 'challenge.modes',
                              child: _ModeCard(
                                icon: Icons.track_changes_rounded,
                                title: 'Daily Challenge',
                                subtitle: progression
                                        .dailyChallengeCompletedToday
                                    ? 'Completed today · replay for practice'
                                    : '5 reasoning questions · score XP + 100 XP daily bonus',
                                color: NorieColors.magenta,
                                badge: progression.dailyChallengeCompletedToday
                                    ? 'COMPLETED'
                                    : '+100 XP',
                                badgeColor:
                                    progression.dailyChallengeCompletedToday
                                        ? NorieColors.green
                                        : NorieColors.orange,
                                trailingIcon:
                                    progression.dailyChallengeCompletedToday
                                        ? Icons.replay_rounded
                                        : Icons.play_arrow_rounded,
                                onTap: () => _start(
                                  context,
                                  NorieChallengeMode.daily,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          NoriePopIn(
                            index: 2,
                            child: _ModeCard(
                              icon: Icons.bolt_rounded,
                              title: 'Speed Quiz',
                              subtitle:
                                  '10 questions · 60 seconds · best ${progression.speedBestScore}/10',
                              color: NorieColors.cyan,
                              badge: progression.speedRewardEarnedToday
                                  ? 'PRACTICE'
                                  : 'DAILY XP',
                              badgeColor: progression.speedRewardEarnedToday
                                  ? NorieColors.textSecondary
                                  : NorieColors.cyan,
                              trailingIcon: Icons.timer_rounded,
                              onTap: () => _start(
                                context,
                                NorieChallengeMode.speed,
                              ),
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.military_tech_rounded,
                                color: Color(0xFFFFCA58)),
                            title: const Text('Weekly Challenge'),
                            subtitle: const Text(
                                '8 science questions · Beat your last score'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                    builder: (_) =>
                                        const WeeklyChallengeScreen())),
                          ),
                          const SizedBox(height: 14),
                          NoriePopIn(
                            index: 4,
                            child: _WeeklyGoalCard(progression: progression),
                          ),
                          _StreakMilestones(progression: progression),
                          const SizedBox(height: 14),
                          NoriePopIn(
                            index: 5,
                            child: NorieChunkyCard(
                              accent: NorieColors.violet,
                              ledge: 4,
                              child: Row(
                                children: [
                                  const NorieSticker(
                                    icon: Icons.analytics_rounded,
                                    color: NorieColors.violet,
                                    size: 40,
                                    wiggles: 0,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Challenge record',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          '${progression.challengeSessions} sessions completed',
                                          style: const TextStyle(
                                            color: NorieColors.textSecondary,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  NorieBadge(
                                    '${progression.snapshot.totalXp} XP',
                                    color: NorieColors.orange,
                                    icon: Icons.star_rounded,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const _RewardRulesCard(),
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
    );
  }

  void _start(
    BuildContext context,
    NorieChallengeMode mode,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            ChallengeQuizScreen(mode: mode, category: _category, level: _level),
      ),
    );
  }
}

class _StreakMilestones extends StatelessWidget {
  const _StreakMilestones({required this.progression});
  final NorieProgression progression;

  @override
  Widget build(BuildContext context) {
    final best = progression.bestStudyStreak;
    final current = progression.currentStreak;
    final next = NorieProgression.streakMilestones
        .where((days) => days > current)
        .firstOrNull;
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Study streak · Best: $best days',
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final days in NorieProgression.streakMilestones)
            Semantics(
                container: true,
                label: '$days days, ${best >= days ? 'earned' : 'locked'}',
                excludeSemantics: true,
                child: NorieBadge('$days days',
                    icon: best >= days
                        ? Icons.military_tech_rounded
                        : Icons.lock_outline,
                    color: best >= days
                        ? const Color(0xFFFFCA58)
                        : NorieColors.textSecondary)),
        ]),
        const SizedBox(height: 8),
        if (best > 0 && current == 0)
          const Text(
              'Comeback mission: finish a lesson today and study again tomorrow. Your earned badges stay with you.')
        else if (best > current && current == 1)
          Text(progression.studiedToday
              ? 'Comeback: 1 of 2 days. Study again tomorrow.'
              : 'Comeback: 1 of 2 days. Study today to finish.')
        else if (next != null)
          Text('Next streak target: $current of $next days')
        else
          const Text('All streak badges earned!'),
      ]),
    );
  }
}

class _WeeklyGoalCard extends StatelessWidget {
  const _WeeklyGoalCard({required this.progression});

  final NorieProgression progression;

  @override
  Widget build(BuildContext context) {
    final completed = progression.weeklyGoalComplete;
    final accent = completed ? NorieColors.green : NorieColors.orange;

    return NorieChunkyCard(
      accent: accent,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              NorieSticker(
                icon: Icons.emoji_events_rounded,
                color: accent,
                size: 48,
                wiggles: completed ? 3 : 1,
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Weekly Goal',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Complete Daily Challenge on 5 different days.',
                      style: TextStyle(
                        color: NorieColors.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              NorieBadge(completed ? 'DONE' : '+250 XP', color: accent),
            ],
          ),
          const SizedBox(height: 16),
          _ChunkyProgress(
            value: progression.weeklyChallengeProgress,
            color: completed ? NorieColors.green : NorieColors.cyan,
          ),
          const SizedBox(height: 8),
          Text(
            '${progression.weeklyChallengeDays} / ${NorieChallengeRules.weeklyGoalDays} challenge days this week',
            style: const TextStyle(
              color: NorieColors.textSecondary,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// A thick, rounded progress bar that fills with a springy animation.
class _ChunkyProgress extends StatelessWidget {
  const _ChunkyProgress({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        height: 16,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: .3),
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: Colors.white.withValues(alpha: .08)),
        ),
        child: LayoutBuilder(
          builder: (context, c) => Align(
            alignment: Alignment.centerLeft,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: value.clamp(0, 1)),
              duration: NorieMotion.reduced(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 900),
              curve: Curves.easeOutBack,
              builder: (context, v, _) => Container(
                width: math.max(0, c.maxWidth * v.clamp(0, 1)),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(99),
                  gradient: LinearGradient(
                      colors: [Color.lerp(color, Colors.white, .3)!, color]),
                ),
              ),
            ),
          ),
        ),
      );
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.badge,
    required this.badgeColor,
    required this.trailingIcon,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final String badge;
  final Color badgeColor;

  final IconData trailingIcon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return NorieChunkyCard(
      accent: color,
      onTap: onTap,
      semanticLabel: title,
      child: Row(
        children: [
          NorieSticker(icon: icon, color: color, size: 52, wiggles: 1),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    NorieBadge(badge, color: badgeColor),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: NorieColors.textSecondary,
                    fontSize: 11.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: NorieMotion.shade(color, .55),
                    offset: const Offset(0, 3)),
              ],
            ),
            child: Icon(trailingIcon, color: NorieColors.background, size: 20),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.icon,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: .35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 5),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 11.5,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _RewardRulesCard extends StatelessWidget {
  const _RewardRulesCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NorieColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: NorieColors.border),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 20,
            color: NorieColors.textSecondary,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Daily Challenge and Speed Quiz give their main XP reward once per day. You can replay either mode for practice without farming unlimited XP.',
              style: TextStyle(
                color: NorieColors.textSecondary,
                fontSize: 11.5,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChallengeHero extends StatelessWidget {
  const _ChallengeHero({required this.progression});
  final NorieProgression progression;

  @override
  Widget build(BuildContext context) {
    return NorieChunkyCard(
      emphasis: true,
      accent: NorieColors.magenta,
      radius: 30,
      ledge: 7,
      padding: EdgeInsets.zero,
      colors: const [Color(0xFF5A1C6E), Color(0xFF2A2A7A), Color(0xFF0B5466)],
      child: Stack(
        children: [
          const Positioned.fill(
            child: NorieSparkleField(color: Color(0xFFFFE08A), seed: 11),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 16, 20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const NorieBadge('CHALLENGE ARENA',
                          color: NorieColors.cyan,
                          icon: Icons.sports_esports_rounded),
                      const SizedBox(height: 10),
                      const Text(
                        'Train what you know.\nPush your score higher.',
                        style: TextStyle(
                          fontSize: 25,
                          height: 1.05,
                          fontWeight: FontWeight.w900,
                          shadows: [
                            Shadow(
                                color: Color(0x66000000), offset: Offset(0, 2)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          NorieBadge('${progression.currentStreak} day streak',
                              color: NorieColors.orange,
                              icon: Icons.local_fire_department_rounded),
                          NorieBadge(
                              '${progression.challengeSessions} sessions',
                              color: NorieColors.cyan,
                              icon: Icons.flag_rounded),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                const NorieSticker(
                  icon: Icons.emoji_events_rounded,
                  color: NorieColors.orange,
                  size: 82,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
