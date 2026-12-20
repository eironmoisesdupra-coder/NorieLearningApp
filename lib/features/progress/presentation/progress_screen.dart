import '../../../core/widgets/norie_animated_rank_badge.dart';
import 'package:flutter/material.dart';

import '../../../core/assets/norie_assets.dart';
import '../../../core/mascot/tutorial/norie_tutorial_models.dart';
import '../../../core/mascot/tutorial/norie_tutorial_overlay.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../../core/widgets/science_scene.dart';
import '../../navigation/presentation/norie_drawer.dart';
import 'progress_activity.dart';
import 'weak_topics_screen.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    this.embedded = false,
    this.onTabSelected,
  });

  final bool embedded;
  final ValueChanged<int>? onTabSelected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NorieDrawer(
        selectedSection: NorieDrawerSection.progress,
        onTabSelected: onTabSelected,
      ),
      drawerEdgeDragWidth: 48,
      appBar: embedded
          ? null
          : AppBar(
              title: const Text('Progress'),
              actions: const [
                NorieTutorialReplayButton(
                    definition: NorieTutorialCatalog.progress)
              ],
              backgroundColor: Colors.transparent,
              leading: Builder(
                builder: (drawerContext) => IconButton(
                  onPressed: () => Scaffold.of(drawerContext).openDrawer(),
                  tooltip: 'Open menu',
                  icon: const Icon(Icons.menu_rounded),
                ),
              ),
            ),
      body: Stack(
        children: [
          const Positioned.fill(
            child: ScienceScene(
                sky: ScienceSky.space, subtle: true, child: SizedBox.expand()),
          ),
          SafeArea(
            top: false,
            child: AnimatedBuilder(
              animation: NorieProgression.instance,
              builder: (context, _) {
                final snapshot = NorieProgression.instance.snapshot;

                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 760),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
                      children: [
                        if (embedded)
                          Builder(
                            builder: (drawerContext) => Row(
                              children: [
                                IconButton(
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
                                const SizedBox(width: 10),
                                const Expanded(
                                    child: Text(
                                  'Progress',
                                  style: TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.w900,
                                  ),
                                )),
                                const NorieTutorialReplayButton(
                                    definition: NorieTutorialCatalog.progress),
                              ],
                            ),
                          ),
                        if (embedded) const SizedBox(height: 22),
                        NoriePopIn(child: _CurrentRankCard(snapshot: snapshot)),
                        const SizedBox(height: 14),
                        NoriePopIn(
                          index: 1,
                          child: NorieLedge(
                            color: NorieColors.cyan,
                            child: FilledButton.icon(
                              onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                    builder: (_) => const WeakTopicsScreen()),
                              ),
                              icon: const Icon(Icons.insights_rounded),
                              label: const Text('Mastery & weak topics'),
                              style: FilledButton.styleFrom(
                                backgroundColor: NorieColors.cyan,
                                foregroundColor: NorieColors.background,
                                minimumSize: const Size.fromHeight(48),
                                textStyle: const TextStyle(
                                    fontWeight: FontWeight.w900),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16)),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        _ProgressPulse(
                          streak: NorieProgression.instance.currentStreak,
                          accuracy:
                              NorieProgression.instance.questionsAnswered == 0
                                  ? null
                                  : (NorieProgression.instance.quizAccuracy *
                                          100)
                                      .round(),
                          mastered:
                              NorieProgression.instance.masteredTopicCount,
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          'Rank journey',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Keep learning to unlock the next Norie rank.',
                          style: TextStyle(
                            color: NorieColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const _RankJourney(),
                        const SizedBox(height: 26),
                        _MasterySummaryCard(
                          progression: NorieProgression.instance,
                        ),
                        const SizedBox(height: 26),
                        ProgressActivitySection(
                          progression: NorieProgression.instance,
                        ),
                        const SizedBox(height: 26),
                        NoriePopIn(
                          index: 3,
                          child: _AchievementsPanel(
                            achievements:
                                NorieProgression.instance.achievements,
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
    );
  }
}

class _ProgressPulse extends StatelessWidget {
  const _ProgressPulse({
    required this.streak,
    required this.accuracy,
    required this.mastered,
  });

  final int streak;
  final int? accuracy;
  final int mastered;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 520;
        final cards = [
          _PulseTile(
            icon: Icons.local_fire_department_rounded,
            value: '$streak',
            label: 'day streak',
            color: NorieColors.orange,
          ),
          _PulseTile(
            icon: Icons.analytics_rounded,
            value: accuracy == null ? '—' : '$accuracy%',
            label: 'accuracy',
            color: NorieColors.green,
          ),
          _PulseTile(
            icon: Icons.psychology_alt_rounded,
            value: '$mastered',
            label: 'mastered',
            color: NorieColors.cyan,
          ),
        ];

        if (compact) {
          return Row(
            children: [
              for (var i = 0; i < cards.length; i++) ...[
                Expanded(child: cards[i]),
                if (i != cards.length - 1) const SizedBox(width: 8),
              ],
            ],
          );
        }

        return Row(
          children: [
            for (var i = 0; i < cards.length; i++) ...[
              Expanded(child: cards[i]),
              if (i != cards.length - 1) const SizedBox(width: 10),
            ],
          ],
        );
      },
    );
  }
}

class _PulseTile extends StatelessWidget {
  const _PulseTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: .12),
            NorieColors.surface.withValues(alpha: .90),
          ],
        ),
        border: Border.all(color: color.withValues(alpha: .24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(height: 7),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: const TextStyle(
              color: NorieColors.textSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _CurrentRankCard extends StatelessWidget {
  const _CurrentRankCard({required this.snapshot});

  final NorieLevelSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    return NorieChunkyCard(
      emphasis: true,
      accent: NorieColors.violet,
      radius: 30,
      ledge: 7,
      padding: EdgeInsets.zero,
      colors: const [Color(0xFF162A63), Color(0xFF34277E), Color(0xFF5A1F78)],
      child: Stack(children: [
        const Positioned.fill(
            child: NorieSparkleField(color: Color(0xFFFFE08A), seed: 17)),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  NorieBob(
                    cycles: 2,
                    height: 5,
                    child: NorieAnimatedRankBadge(
                        level: snapshot.level,
                        size: MediaQuery.sizeOf(context).width < 380 ||
                                MediaQuery.textScalerOf(context).scale(16) > 20
                            ? 60
                            : 96),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const NorieBadge('CURRENT RANK',
                            wrap: true,
                            color: Color(0xFFFFE08A),
                            icon: Icons.workspace_premium_rounded),
                        const SizedBox(height: 8),
                        Text(
                          snapshot.title,
                          style: const TextStyle(
                            fontSize: 26,
                            height: 1.05,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Level ${snapshot.level} · ${snapshot.totalXp} total XP',
                          style: const TextStyle(
                            color: Color(0xFFD8E6FF),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              NorieChunkyBar(
                  value: snapshot.isMaxLevel ? 1 : snapshot.progress,
                  color: NorieColors.cyan),
              const SizedBox(height: 9),
              Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      snapshot.isMaxLevel
                          ? 'Professor rank reached'
                          : '${snapshot.xpIntoLevel} / ${snapshot.xpRequiredForNextLevel} XP to Level ${snapshot.level + 1}',
                      style: const TextStyle(
                        color: Color(0xFFD8E6FF),
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (!snapshot.isMaxLevel && snapshot.nextRankTitle != null)
                      NorieBadge(
                          'Next: ${snapshot.nextRankTitle} · Lv ${snapshot.nextRankLevel}',
                          wrap: true,
                          color: const Color(0xFFE8CCFF),
                          icon: Icons.lock_open_rounded),
                  ]),
            ],
          ),
        ),
      ]),
    );
  }
}

/// The five ranks as a sideways row; locked ranks are covered.
class _RankJourney extends StatelessWidget {
  const _RankJourney();

  static const _ranks = [
    (1, 'Rookie'),
    (5, 'Explorer'),
    (15, 'Scholar'),
    (30, 'Expert'),
    (50, 'Professor'),
  ];

  @override
  Widget build(BuildContext context) {
    final level = NorieProgression.instance.snapshot.level;
    final currentTitle = NorieLevelSystem.titleForLevel(level);
    return NoriePopIn(
      index: 2,
      child: NorieFadeCarousel(
        // Room for larger text sizes, which the cards use as-is.
        height: 168 +
            90 *
                (MediaQuery.textScalerOf(context).scale(10) / 10 - 1)
                    .clamp(0.0, 1.5),
        storageKey: 'rank-journey',
        itemCount: _ranks.length,
        itemBuilder: (context, i) {
          final (rankLevel, title) = _ranks[i];
          final unlocked = level >= rankLevel;
          final current = title == currentTitle;
          final color = current
              ? const Color(0xFFFFE08A)
              : unlocked
                  ? NorieColors.cyan
                  : NorieColors.textSecondary;
          return SizedBox(
            width: 124,
            child: NorieChunkyCard(
              accent: color,
              ledge: 4,
              radius: 20,
              padding: const EdgeInsets.all(10),
              semanticLabel:
                  '$title rank, ${current ? 'current' : unlocked ? 'unlocked' : 'unlocks at Level $rankLevel'}',
              child: ExcludeSemantics(
                child: Column(children: [
                  SizedBox(
                    width: 74,
                    height: 74,
                    child: Stack(fit: StackFit.expand, children: [
                      Opacity(
                        opacity: unlocked ? 1 : .35,
                        child: NorieAnimatedRankBadge(
                            level: rankLevel, size: 74, animate: false),
                      ),
                      if (!unlocked)
                        Container(
                          decoration: const BoxDecoration(
                              color: Color(0x99060B1A), shape: BoxShape.circle),
                          child: const Icon(Icons.lock_rounded,
                              color: Colors.white70, size: 26),
                        ),
                    ]),
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(title,
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w900)),
                  ),
                  const Spacer(),
                  NorieBadge(
                      current
                          ? 'CURRENT'
                          : unlocked
                              ? 'UNLOCKED'
                              : 'LEVEL $rankLevel',
                      color: color),
                ]),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Achievements as one goal to chase, not a wall of padlocks: the locked
/// achievement closest to done, large, with its progress; then every badge
/// small, in color once earned and grey until then.
class _AchievementsPanel extends StatelessWidget {
  const _AchievementsPanel({required this.achievements});

  final List<NorieAchievement> achievements;

  static String _assetFor(NorieAchievementId id) => switch (id) {
        NorieAchievementId.sevenDayStreak => NorieAssets.achievementStreak,
        NorieAchievementId.lessonMaster => NorieAssets.achievementLessonMaster,
        NorieAchievementId.subjectExplorer =>
          NorieAssets.achievementSubjectExplorer,
        NorieAchievementId.consistentLearner =>
          NorieAssets.achievementConsistentLearner,
      };

  /// The locked achievement with the most progress; the first on a tie.
  static NorieAchievement? nextUp(List<NorieAchievement> all) {
    NorieAchievement? best;
    for (final a in all) {
      if (a.unlocked) continue;
      if (best == null || a.progress > best.progress) best = a;
    }
    return best;
  }

  @override
  Widget build(BuildContext context) {
    final unlocked = achievements.where((a) => a.unlocked).length;
    final next = nextUp(achievements);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ScienceBanner(
            accent: const Color(0xffffce61),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        const Text('Achievements',
                            style: TextStyle(
                                fontSize: 21, fontWeight: FontWeight.w900)),
                        Text('$unlocked of ${achievements.length} earned',
                            style: const TextStyle(
                                color: NorieColors.textSecondary,
                                fontSize: 13,
                                fontWeight: FontWeight.w800)),
                      ]),
                  const SizedBox(height: 8),
                  TweenAnimationBuilder<double>(
                    tween: Tween(
                        begin: 0,
                        end: achievements.isEmpty
                            ? 0.0
                            : unlocked / achievements.length),
                    duration: NorieMotion.reduced(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 550),
                    builder: (_, value, __) => ExcludeSemantics(
                        child: LinearProgressIndicator(
                            value: value,
                            color: const Color(0xffffce61),
                            minHeight: 6,
                            borderRadius: BorderRadius.circular(4))),
                  ),
                ])),
        const SizedBox(height: 12),
        if (next != null)
          _NextAchievement(achievement: next, asset: _assetFor(next.id))
        else
          const Text('Every achievement earned. More arrive with new units.',
              style: TextStyle(color: NorieColors.textSecondary, fontSize: 14)),
        const SizedBox(height: 16),
        Wrap(spacing: 10, runSpacing: 12, children: [
          for (final a in achievements)
            _BadgeChip(achievement: a, asset: _assetFor(a.id)),
        ]),
      ],
    );
  }
}

class _NextAchievement extends StatelessWidget {
  const _NextAchievement({required this.achievement, required this.asset});

  final NorieAchievement achievement;
  final String asset;

  @override
  Widget build(BuildContext context) => NorieChunkyCard(
        key: const ValueKey('next-achievement'),
        accent: NorieColors.cyan,
        radius: 20,
        padding: const EdgeInsets.all(14),
        semanticLabel:
            'Next achievement: ${achievement.title}, ${achievement.progressLabel}',
        child: ExcludeSemantics(
          child: Row(children: [
            SizedBox.square(
              dimension: 76,
              child: Opacity(
                  opacity: .85,
                  child:
                      Image.asset(asset, fit: BoxFit.contain, cacheWidth: 256)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('NEXT UP',
                        style: TextStyle(
                            color: NorieColors.cyan,
                            fontSize: 11,
                            letterSpacing: .8,
                            fontWeight: FontWeight.w900)),
                    const SizedBox(height: 2),
                    Text(achievement.title,
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 2),
                    Text(achievement.description,
                        style: const TextStyle(
                            color: NorieColors.textSecondary,
                            fontSize: 13,
                            height: 1.3)),
                    const SizedBox(height: 10),
                    NorieChunkyBar(
                        value: achievement.progress,
                        color: NorieColors.cyan,
                        height: 10),
                    const SizedBox(height: 4),
                    Text(achievement.progressLabel,
                        style: const TextStyle(
                            color: NorieColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                  ]),
            ),
          ]),
        ),
      );
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.achievement, required this.asset});

  final NorieAchievement achievement;
  final String asset;

  static const _grey = ColorFilter.matrix(<double>[
    .2126, .7152, .0722, 0, 0, //
    .2126, .7152, .0722, 0, 0, //
    .2126, .7152, .0722, 0, 0, //
    0, 0, 0, .45, 0,
  ]);

  @override
  Widget build(BuildContext context) {
    final done = achievement.unlocked;
    final image = Image.asset(asset, fit: BoxFit.contain, cacheWidth: 160);
    return Semantics(
      label:
          '${achievement.title}, ${done ? 'earned' : achievement.progressLabel}',
      excludeSemantics: true,
      child: SizedBox(
        width: 72,
        child: Column(children: [
          SizedBox.square(
              dimension: 52,
              child: done
                  ? image
                  : ColorFiltered(colorFilter: _grey, child: image)),
          const SizedBox(height: 4),
          Text(achievement.title,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(
                  color: done
                      ? NorieColors.textPrimary
                      : NorieColors.textSecondary,
                  fontSize: 11,
                  height: 1.2,
                  fontWeight: FontWeight.w800)),
        ]),
      ),
    );
  }
}

class _MasterySummaryCard extends StatelessWidget {
  const _MasterySummaryCard({required this.progression});

  final NorieProgression progression;

  @override
  Widget build(BuildContext context) {
    final tracked = progression.topicMastery.length;
    final weak = progression.weakTopics.length;
    final mastered = progression.masteredTopicCount;

    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: NorieColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: NorieColors.violet.withValues(alpha: .42),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.psychology_alt_rounded,
                color: NorieColors.violet,
              ),
              SizedBox(width: 9),
              Expanded(
                child: Text(
                  'Knowledge Mastery',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          const Text(
            'Accuracy plus repeated evidence determines mastery. Weak topics are detected automatically.',
            style: TextStyle(
              color: NorieColors.textSecondary,
              fontSize: 11.5,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _MasteryMiniStat(
                  label: 'Tracked',
                  value: '$tracked',
                  color: NorieColors.cyan,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MasteryMiniStat(
                  label: 'Mastered',
                  value: '$mastered',
                  color: NorieColors.green,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MasteryMiniStat(
                  label: 'Weak',
                  value: '$weak',
                  color: NorieColors.magenta,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const WeakTopicsScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.refresh_rounded),
              label: Text(
                weak > 0 ? 'Review Weak Topics' : 'View Mastery',
              ),
              style: FilledButton.styleFrom(
                backgroundColor: NorieColors.violet,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MasteryMiniStat extends StatelessWidget {
  const _MasteryMiniStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: NorieColors.textSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
