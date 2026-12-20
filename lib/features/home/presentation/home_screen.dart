import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/account/norie_account_service.dart';
import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../../core/progression/norie_lesson_journey.dart';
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
import '../../challenge/presentation/challenge_screen.dart';
import '../../commerce/presentation/norie_shop_placeholder_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../learning/presentation/learn_screen.dart';
import '../../navigation/presentation/norie_drawer.dart';
import '../../progress/presentation/progress_screen.dart';
import '../../goals/data/norie_exam_goal_store.dart';
import '../../goals/domain/norie_exam_goal.dart';
import '../../goals/presentation/norie_exam_countdown.dart';
import '../../study/presentation/study_generator_screen.dart';
import 'home_lab.dart';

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
            if (!MediaQuery.highContrastOf(context))
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [NorieColors.surface, NorieColors.background],
                    ),
                  ),
                ),
              ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final contentWidth =
                      constraints.maxWidth > 760 ? 720.0 : constraints.maxWidth;

                  return Center(
                    child: SizedBox(
                      width: contentWidth,
                      child: _HomeTrail(
                          builder: (trail) => CustomScrollView(
                                slivers: [
                                  SliverPadding(
                                    padding: constraints.maxWidth < 400
                                        ? const EdgeInsets.fromLTRB(
                                            12, 6, 12, 110)
                                        : const EdgeInsets.fromLTRB(
                                            20, 18, 20, 110),
                                    sliver: SliverList.list(
                                      children: [
                                        Builder(
                                          builder: (drawerContext) => _Header(
                                            onMenuPressed: () =>
                                                Scaffold.of(drawerContext)
                                                    .openDrawer(),
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                        NorieTutorialTarget(
                                          id: 'home.learn',
                                          child: LearnContinueCard(
                                              inline: true,
                                              onChooseSubject: () =>
                                                  _openTab(context, 1)),
                                        ),
                                        const SizedBox(height: 16),
                                        HomeLab(
                                            key: trail.lab,
                                            child: Visibility(
                                                visible: !trail.away,
                                                maintainSize: true,
                                                maintainState: true,
                                                maintainAnimation: true,
                                                child: TickerMode(
                                                    enabled: !trail.away,
                                                    child: _Greeting(
                                                        key: trail.greeting)))),
                                        const SizedBox(height: 12),
                                        const _LevelTrack(),
                                        const SizedBox(height: 48),
                                        KeyedSubtree(
                                            key: trail.exam,
                                            child: const NorieExamCountdown()),
                                        const SizedBox(height: 16),
                                        const _StudyStreak(),
                                        const _DueReview(),
                                        const SizedBox(height: 52),
                                        KeyedSubtree(
                                            key: trail.practice,
                                            child: const _SectionLabel(
                                                'Practice')),
                                        const SizedBox(height: 10),
                                        NoriePopIn(
                                          key: trail.challenge,
                                          index: 2,
                                          child: _DailyChallengeCard(
                                              onTap: () =>
                                                  _openTab(context, 2)),
                                        ),
                                        const SizedBox(height: 20),
                                        NoriePopIn(
                                          index: 3,
                                          child: _AiNotesCard(
                                              onTap: () =>
                                                  _openAiNotes(context)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )),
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

class _HomeTrail extends StatefulWidget {
  const _HomeTrail({required this.builder});
  final Widget Function(_HomeTrailState) builder;

  @override
  State<_HomeTrail> createState() => _HomeTrailState();
}

class _HomeTrailState extends State<_HomeTrail>
    with SingleTickerProviderStateMixin {
  final greeting = GlobalKey<_GreetingState>();
  late final route = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1550));
  Rect? origin;
  Rect? landing;
  bool get away => origin != null;
  bool get moving => route.value < 1;
  Rect get frame {
    final phase = route.value;
    final run = Curves.easeInOut.transform((phase / .57).clamp(0.0, 1.0));
    final climb =
        Curves.easeOutBack.transform(((phase - .62) / .38).clamp(0.0, 1.0));
    final start = origin!;
    final end = landing!;
    final center = Offset.lerp(start.center, end.center, run)!;
    final approach =
        math.sin(run * math.pi) * (end.center.dx > start.center.dx ? 1 : -1);
    final lift = 34 * (run - climb);
    return Rect.fromCenter(
        center: center + Offset(approach * 28, lift),
        width: start.width + (end.width - start.width) * run,
        height: start.height + (end.height - start.height) * run);
  }

  final lab = GlobalKey();
  final exam = GlobalKey();
  final practice = GlobalKey();
  final challenge = GlobalKey();
  final reaction = _HomeReaction();
  GlobalKey? stop;
  Widget? dashboard;
  bool queued = false;
  double scrollOffset = 0;
  double? labBottom;
  Timer? dismiss;

  @override
  void dispose() {
    dismiss?.cancel();
    route.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(_HomeTrail oldWidget) {
    super.didUpdateWidget(oldWidget);
    dashboard = null;
  }

  void follow() {
    if (queued) return;
    queued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      queued = false;
      if (!mounted || !TickerMode.valuesOf(context).enabled) return;
      final viewport = context.findRenderObject() as RenderBox;
      Rect? bounds(GlobalKey key) {
        final box = key.currentContext?.findRenderObject() as RenderBox?;
        if (box == null || !box.hasSize) return null;
        return box.localToGlobal(Offset.zero, ancestor: viewport) & box.size;
      }

      final height = viewport.size.height;
      GlobalKey? next;
      double best = double.infinity;
      final actor = greeting.currentState;
      final pair = actor == null ? null : bounds(actor.pairKey);
      final size = actor?.actorSize ?? 96;
      final home = pair == null
          ? null
          : Rect.fromLTWH(pair.right - size, pair.bottom - size, size, size);
      Rect? target;
      final labRect = bounds(lab);
      if (labRect != null && (labBottom == null || scrollOffset < labBottom!)) {
        labBottom = labRect.bottom + scrollOffset;
      }
      if (scrollOffset > (labBottom ?? 145) - 145 && scrollOffset > 0) {
        for (final key in [exam, practice, challenge]) {
          final edge = bounds(key)?.top;
          if (edge == null || edge < 52 || edge > height - 92) continue;
          final score = (edge - height * .44).abs() - (key == stop ? 32 : 0);
          if (score < best) {
            best = score;
            next = key;
            target = Rect.fromLTWH(
                key == challenge ? viewport.size.width - 84 : 24,
                edge - 55,
                60,
                60);
          }
        }
      }
      if (next == null && (!away || home == null || home.bottom < 0)) return;
      final destination = target ?? home!;
      final still = NorieMotion.reduced(context);
      if (next == stop &&
          away &&
          !moving &&
          (destination.center - landing!.center).distance < 1) {
        if (stop == null) {
          setState(() {
            origin = null;
            dashboard = null;
          });
        }
        return;
      }
      if (next == stop && away && !still && moving) return;
      final start = away
          ? frame
          : home ?? Rect.fromLTWH(viewport.size.width - 100, -60, 60, 60);
      setState(() {
        if (!away) dashboard = null;
        reaction.action = null;
        if (next != stop) reaction.line = null;
        stop = next;
        origin = start;
        landing = destination;
      });
      route.duration = still
          ? Duration.zero
          : Duration(
              milliseconds: (start.center - destination.center).distance < 80
                  ? 520
                  : 1550);
      route.forward(from: 0).then((_) {
        if (!mounted) return;
        follow();
        WidgetsBinding.instance.ensureVisualUpdate();
      });
    });
  }

  void greet() {
    dismiss?.cancel();
    setState(reaction.play);
    dismiss = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => reaction.line = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    follow();
    return Stack(fit: StackFit.expand, children: [
      NotificationListener<ScrollNotification>(
          onNotification: (event) {
            if (event.depth == 0) {
              scrollOffset = event.metrics.pixels;
              follow();
            }
            return false;
          },
          child: dashboard ??= widget.builder(this)),
      if (away)
        AnimatedBuilder(
            animation: route,
            builder: (context, _) {
              final rect = frame;
              final direction =
                  landing!.center.dx > origin!.center.dx ? 1.0 : -1.0;
              return Positioned.fromRect(
                  rect: rect,
                  child: Stack(clipBehavior: Clip.none, children: [
                    Positioned.fill(
                        child: Semantics(
                            button: true,
                            label: 'Greet Norie',
                            child: InkWell(
                                key: const ValueKey('home-climber'),
                                onTap: greet,
                                child: RepaintBoundary(
                                    key: ValueKey(reaction.count),
                                    child: moving && reaction.action == null
                                        ? CustomPaint(
                                            painter: Norie2DPainter(
                                                Norie2DMotion.travel(
                                                    route.value,
                                                    direction: direction,
                                                    walking: route.duration ==
                                                        const Duration(
                                                            milliseconds:
                                                                520))))
                                        : Norie2D(
                                            size: rect.width,
                                            liveSeconds: 2,
                                            action: reaction.action ??
                                                Norie2DAction.cheer))))),
                    if (reaction.line != null)
                      Positioned(
                          left: rect.center.dx <
                                  MediaQuery.sizeOf(context).width / 2
                              ? rect.width
                              : null,
                          right: rect.center.dx >=
                                  MediaQuery.sizeOf(context).width / 2
                              ? rect.width
                              : null,
                          top: 4,
                          child: IgnorePointer(
                              child: DecoratedBox(
                                  decoration: BoxDecoration(
                                      color: const Color(0xffe5f9ff),
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: Text(reaction.line!,
                                          style: const TextStyle(
                                              color: NorieColors.background,
                                              fontWeight: FontWeight.bold))))))
                  ]));
            })
    ]);
  }
}

class _StudyStreak extends StatelessWidget {
  const _StudyStreak();

  @override
  Widget build(BuildContext context) {
    final progress = NorieProgression.instance;
    return ListenableBuilder(
      listenable: progress,
      builder: (context, _) {
        final days = progress.currentStreak;
        final best = progress.bestStudyStreak;
        final bonus = NorieProgression.streakBuff(days);
        const tiers = NorieProgression.streakRewards;
        final next = tiers.where((tier) => tier.days > days).firstOrNull;
        final goal = tiers.last.days;
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(alignment: WrapAlignment.spaceBetween, children: [
                const Text('Study streak',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                Text('$days ${days == 1 ? 'day' : 'days'}',
                    style: const TextStyle(
                        color: NorieColors.orange,
                        fontSize: 18,
                        fontWeight: FontWeight.w900)),
              ]),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.local_fire_department_rounded,
                    color: NorieColors.orange),
                const SizedBox(width: 6),
                Expanded(
                    child: LinearProgressIndicator(
                  value: (days / goal).clamp(0.0, 1.0),
                  semanticsLabel: 'Study streak: $days days, goal $goal',
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(6),
                  color: NorieColors.orange,
                  backgroundColor: Colors.white12,
                )),
                const SizedBox(width: 8),
                Text('$goal days'),
              ]),
              const SizedBox(height: 6),
              if (best > 0 && days == 0)
                const Text(
                    'Comeback mission: study today and tomorrow. Your badges stay earned.')
              else if (best > days && days == 1)
                Text(progress.studiedToday
                    ? 'Comeback: 1 of 2 days. Study again tomorrow.'
                    : 'Comeback: 1 of 2 days. Study today to finish.')
              else
                Text([
                  progress.studiedToday ? 'Studied today' : 'Study today',
                  if (bonus > 0) '+$bonus XP per study day',
                ].join('  ·  ')),
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: const Text('Streak rewards'),
                subtitle: Text(next == null
                    ? 'Maximum daily bonus active'
                    : 'Day ${next.days}: ${progress.streakRewardEarned(next.days) ? '' : '${next.credits} credits and '}+${next.dailyXp} XP daily'),
                children: [
                  Text(
                      'Best: $best days. Earn credits once per milestone. Only the highest daily XP bonus applies. A broken streak resets the bonus.'),
                  for (final tier in tiers)
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(children: [
                          Semantics(
                              container: true,
                              label:
                                  '${tier.days} days, ${best >= tier.days ? 'earned' : 'locked'}',
                              child: Icon(
                                  best >= tier.days
                                      ? Icons.military_tech_rounded
                                      : Icons.lock_outline,
                                  color: best >= tier.days
                                      ? NorieColors.orange
                                      : NorieColors.textSecondary)),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                Text(
                                    'Day ${tier.days}  ·  +${tier.dailyXp} XP daily'),
                                Text(
                                    '${tier.credits} credits${progress.streakRewardEarned(tier.days) ? ' received' : ''}'),
                              ])),
                        ])),
                ],
              ),
            ]);
      },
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
          final compact = constraints.maxWidth < 290 ||
              MediaQuery.textScalerOf(context).scale(16) > 20;
          final phone = !compact && constraints.maxWidth < 400;
          final showTitle = constraints.maxWidth >= 520;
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
                    minimumSize: NorieTheme.touchSize,
                  ),
                  icon: const Icon(Icons.menu_rounded),
                ),
              ),
              if (phone)
                Expanded(
                    child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: _HomeBalancePill(
                          streak: NorieProgression.instance.currentStreak,
                          xp: progression.totalXp,
                          credits: NorieProgression.instance.credits,
                        )))
              else ...[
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
              ],
              const NorieTutorialReplayButton(
                definition: NorieTutorialCatalog.home,
              ),
              IconButton(
                tooltip: 'Norie Shop',
                color: const Color(0xFFFFCA58),
                icon: const Icon(Icons.storefront_rounded),
                onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                        builder: (_) => const NorieShopPlaceholderScreen())),
              ),
              if (!compact && !phone)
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

class _Greeting extends StatefulWidget {
  const _Greeting({super.key});

  @override
  State<_Greeting> createState() => _GreetingState();
}

class _HomeReaction {
  static const lines = ["Let's go!", 'Up we go!', 'Hi there!', 'Got a clue?'];
  final _random = math.Random();
  int count = 0;
  String? line;
  Norie2DAction? action;

  void play({bool ask = false}) {
    count++;
    const poses = [
      Norie2DAction.cheer,
      Norie2DAction.wave,
      Norie2DAction.idea,
      Norie2DAction.celebrate
    ];
    line = ask
        ? lines.first
        : _random.nextInt(3) == 0
            ? lines[_random.nextInt(lines.length)]
            : null;
    action = line != null ? Norie2DAction.talk : poses[count % poses.length];
  }
}

class _GreetingState extends State<_Greeting>
    with SingleTickerProviderStateMixin {
  final pairKey = GlobalKey();
  double actorSize = 96;
  late final flight =
      AnimationController(vsync: this, duration: const Duration(seconds: 7));
  Timer? rest;
  bool still = false;
  int visit = 0;
  var reaction = _HomeReaction();
  bool active = false;

  @override
  void dispose() {
    rest?.cancel();
    flight.dispose();
    super.dispose();
  }

  void fly() {
    if (!active || still || flight.isAnimating) return;
    final leg = flight.value == 1 ? flight.reverse() : flight.forward();
    leg.then((_) {
      if (mounted) rest = Timer(const Duration(seconds: 2), fly);
    });
  }

  void pause() {
    rest?.cancel();
    flight.stop();
  }

  void respond({bool ask = false}) {
    pause();
    setState(() => reaction.play(ask: ask));
    rest = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        reaction.line = null;
        reaction.action = Norie2DAction.idle;
      });
      fly();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final enabled = TickerMode.valuesOf(context).enabled;
    if (enabled && !active) {
      visit++;
      reaction = _HomeReaction();
    }
    final reduced = NorieMotion.reduced(context);
    if (active != enabled || still != reduced) {
      active = enabled;
      still = reduced;
      pause();
      if (still) flight.value = .5;
      fly();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        NorieProgression.instance,
        NorieLessonJourney.instance,
        NorieExamGoalStore.instance
      ]),
      builder: (context, _) {
        final progression = NorieProgression.instance;
        final studied = progression.studiedToday;
        final streak = progression.currentStreak;
        final days = progression.recentStudyDays;
        final saved = NorieLessonJourney.instance.scienceLesson;
        final resume = saved != null && !saved.finished && saved.step > 0;
        final line = studied
            ? 'Daily goal met! $streak-day streak.'
            : streak > 0
                ? 'Finish one study session to keep your $streak-day streak.'
                : 'Daily goal: finish one study session.';
        final goal = NorieExamGoalStore.instance.goal;
        final phase = goal == null
            ? null
            : NorieExamPlan.from(goal,
                    today: DateTime.now(),
                    lessonsLeft: norieLessonsLeftForGoal(goal, progression))
                .phase;
        final urgent =
            phase == NoriePacePhase.review || phase == NoriePacePhase.examDay;
        final milestone =
            NorieProgression.streakRewards.any((tier) => tier.days == streak);
        final reply = resume && reaction.line == "Let's go!"
            ? 'Place saved!'
            : reaction.line;
        final heading = studied
            ? 'Nice work!'
            : urgent
                ? 'Ready for review?'
                : resume
                    ? 'Welcome back!'
                    : "Hi, I'm Norie!";
        final action = reaction.action ??
            switch (true) {
              _ when studied && milestone => Norie2DAction.celebrate,
              _ when studied => Norie2DAction.cheer,
              _ when urgent => Norie2DAction.determined,
              _ when resume => Norie2DAction.point,
              _ => Norie2DAction.wave,
            };
        return LayoutBuilder(builder: (context, bounds) {
          final narrow = bounds.maxWidth < 380;
          final stacked = bounds.maxWidth < 240 ||
              (narrow && MediaQuery.textScalerOf(context).scale(14) > 18);
          final size =
              narrow ? 96.0 : (bounds.maxWidth * .32).clamp(120.0, 174.0);
          actorSize = size;
          final message = DecoratedBox(
              decoration: const BoxDecoration(
                  color: Color(0xffe5f9ff),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18),
                      bottomLeft: Radius.circular(18))),
              child: Padding(
                  padding: EdgeInsets.all(narrow ? 8 : 12),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Stack(children: [
                          for (final title in {
                            heading,
                            'Place saved!',
                            ..._HomeReaction.lines
                          })
                            Visibility(
                                visible: title == (reply ?? heading),
                                maintainSize: true,
                                maintainAnimation: true,
                                maintainState: true,
                                child: Text(title,
                                    style: const TextStyle(
                                        color: NorieColors.background,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w900)))
                        ]),
                        Text(line,
                            style: const TextStyle(
                                color: NorieColors.surface,
                                height: 1.25,
                                fontSize: 14)),
                        if (days > 0)
                          Text('Studied $days of the last 7 days',
                              style: const TextStyle(
                                  color: Color(0xff155575), fontSize: 12)),
                      ])));
          final bubble = Semantics(
              button: true,
              child: InkWell(
                  key: const ValueKey('home-speech'),
                  onTap: () => respond(ask: true),
                  child: message));
          final mascot = Semantics(
              button: true,
              label: 'Greet Norie',
              child: InkWell(
                  onTap: respond,
                  customBorder: const CircleBorder(),
                  child: RepaintBoundary(
                      key: ValueKey((visit, reaction.count)),
                      child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 1),
                          duration: still || reaction.count == 0
                              ? Duration.zero
                              : const Duration(milliseconds: 360),
                          builder: (context, phase, child) =>
                              Transform.translate(
                                offset: Offset(
                                    0,
                                    phase < .2
                                        ? 2 * phase / .2
                                        : 2 * (1 - phase) / .8 -
                                            5 *
                                                math.sin(math.pi *
                                                    (phase - .2) /
                                                    .8)),
                                child: child,
                              ),
                          child: Norie2D(
                              key: const ValueKey('home-norie'),
                              action: action,
                              liveSeconds: reply != null ? 2 : 5,
                              size: size)))));
          final width = stacked
              ? math.min(214.0, bounds.maxWidth - 28)
              : narrow
                  ? math.min(bounds.maxWidth - 28, 250.0)
                  : size + math.min(232.0, bounds.maxWidth - size - 48);
          final pair = SizedBox(
              width: width,
              child: stacked
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [SizedBox(width: width, child: bubble), mascot])
                  : Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Expanded(
                          child: Padding(
                              padding: EdgeInsets.only(
                                  bottom: narrow ? 30 : 38, right: 4),
                              child: bubble)),
                      mascot
                    ]));
          final travel = bounds.maxWidth - width;
          return AnimatedBuilder(
              animation: flight,
              child: LongPressDraggable<int>(
                  key: pairKey,
                  data: visit,
                  onDragStarted: pause,
                  onDragEnd: (_) {
                    if (mounted) fly();
                  },
                  feedback:
                      Material(type: MaterialType.transparency, child: pair),
                  childWhenDragging: Opacity(opacity: 0, child: pair),
                  child: pair),
              builder: (context, child) {
                final progress = Curves.easeInOut.transform(flight.value);
                final lift =
                    still ? 0.0 : math.sin(progress * math.pi * 3).abs() * 5;
                return Transform.translate(
                    offset: Offset(travel * (1 - progress), -lift),
                    child:
                        Align(alignment: Alignment.centerLeft, child: child));
              });
        });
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
