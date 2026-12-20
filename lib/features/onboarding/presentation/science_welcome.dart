import 'package:flutter/material.dart';

import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../../core/widgets/science_scene.dart';
import '../../science/data/chemistry_catalog.dart';
import '../../science/data/science_tutor.dart';
import '../../science/presentation/science_assessment.dart';
import '../../science/presentation/science_plan_screen.dart';

class ScienceWelcome extends StatefulWidget {
  const ScienceWelcome({required this.onEnter, super.key});
  final ValueChanged<bool> onEnter;

  @override
  State<ScienceWelcome> createState() => _ScienceWelcomeState();
}

class _ScienceWelcomeState extends State<ScienceWelcome> {
  final nickname = TextEditingController();
  int scene = 0;
  String grade = ScienceCatalog.levels.first;
  String field = ScienceCatalog.branches.keys.first;
  String pace = 'Regular';
  static const minutes = {'Casual': 5, 'Regular': 10, 'Intensive': 20};
  static const poses = [
    Norie2DAction.wave,
    Norie2DAction.talk,
    Norie2DAction.point,
    Norie2DAction.idea,
    Norie2DAction.determined,
    Norie2DAction.think,
    Norie2DAction.celebrate
  ];
  static const subjects = {
    'Chemistry': Icons.science_rounded,
    'Biology': Icons.eco_rounded,
    'Physics': Icons.bolt_rounded,
    'Earth & Space': Icons.public_rounded
  };

  @override
  void dispose() {
    nickname.dispose();
    super.dispose();
  }

  void finish({bool tour = false}) {
    final progress = NorieProgression.instance;
    if (scene == 6 && !progress.onboardingComplete) {
      progress.addXp(50, claimKey: 'onboarding');
    }
    progress.markOnboardingComplete();
    widget.onEnter(tour);
  }

  void go(int target) {
    FocusScope.of(context).unfocus();
    setState(() => scene = target);
  }

  Widget choices(Iterable<String> options, String selected,
          ValueChanged<String> choose) =>
      Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            for (final option in options)
              ChoiceChip(
                avatar: subjects[option] == null
                    ? null
                    : Icon(subjects[option], size: 19),
                label: Text(minutes.containsKey(option)
                    ? '$option · ${minutes[option]} min'
                    : option),
                selected: selected == option,
                onSelected: (_) => setState(() => choose(option)),
              )
          ]);

  Widget content() {
    final name = nickname.text.trim();
    final title = [
      "Hi, I'm Norie!",
      'What should I call you?',
      'Which grade are you in?',
      'Pick a first mission',
      'Set your daily pace',
      'Ready for a warm-up?',
      'Welcome${name.isEmpty ? '' : ', $name'}!'
    ][scene];
    return NoriePopIn(
        key: ValueKey(scene),
        child: Column(children: [
          Semantics(
              header: true,
              liveRegion: true,
              child: Text(title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: scene == 0 ? 32 : 26,
                      fontWeight: FontWeight.w900))),
          const SizedBox(height: 14),
          switch (scene) {
            0 => const Text(
                'Welcome to Norie Learning. What do you want to discover first?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, height: 1.4)),
            1 => TextField(
                controller: nickname,
                maxLength: 18,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => go(2),
                decoration: const InputDecoration(
                    labelText: 'Nickname (optional)',
                    helperText: 'Just for this welcome. No real name needed.',
                    helperMaxLines: 3,
                    border: OutlineInputBorder())),
            2 =>
              choices(ScienceCatalog.levels, grade, (value) => grade = value),
            3 => choices(
                ScienceCatalog.branches.keys, field, (value) => field = value),
            4 => choices(minutes.keys, pace, (value) => pace = value),
            5 => Column(children: [
                Text(
                    '$grade · $field\nTry a starting check to find topics to review. You can also do it later.',
                    textAlign: TextAlign.center),
                OutlinedButton.icon(
                    icon: const Icon(Icons.quiz_outlined),
                    label: const Text('Try starting check'),
                    onPressed: () async {
                      await Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                              builder: (_) => ScienceAssessment.diagnostic(
                                  SciencePlan.current(field, grade))));
                      if (mounted) go(6);
                    })
              ]),
            _ => Column(children: [
                const Icon(Icons.workspace_premium_rounded,
                    size: 44, color: Color(0xffffcc60)),
                const Text('Science starter · +50 XP',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Color(0xffffdc88))),
                const SizedBox(height: 8),
                Text('$grade · $field · ${minutes[pace]} min a day',
                    textAlign: TextAlign.center),
                TextButton(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                            builder: (_) =>
                                SciencePlanScreen(field: field, grade: grade))),
                    child: const Text('Explore my science plan')),
                TextButton(
                    onPressed: () => finish(),
                    child: const Text('Go straight to Home')),
              ]),
          },
        ]));
  }

  @override
  Widget build(BuildContext context) {
    final still = NorieMotion.reduced(context);
    final compact = scene != 0 || MediaQuery.sizeOf(context).height < 560;
    return Scaffold(
        body: ScienceScene(
            sky: scene < 3 ? ScienceSky.discovery : ScienceSky.forField(field),
            subtle: true,
            child: SafeArea(
                child: Center(
                    child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: Column(children: [
                          Row(children: [
                            if (scene > 0)
                              IconButton(
                                  tooltip: 'Back',
                                  onPressed: () => go(scene - 1),
                                  icon: const Icon(Icons.arrow_back_rounded))
                            else
                              const SizedBox(width: 20),
                            Expanded(
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: TweenAnimationBuilder<double>(
                                        tween: Tween(
                                            end: (scene + 1) / poses.length),
                                        duration: still
                                            ? Duration.zero
                                            : const Duration(milliseconds: 280),
                                        builder: (_, value, __) =>
                                            LinearProgressIndicator(
                                                semanticsLabel:
                                                    'Welcome, step ${scene + 1} of ${poses.length}',
                                                value: value,
                                                minHeight: 6,
                                                color: const Color(0xff51e7be),
                                                backgroundColor:
                                                    Colors.white12)))),
                            if (scene < 6)
                              TextButton(
                                  onPressed: () => finish(),
                                  child: const Text('Skip'))
                            else
                              const SizedBox(width: 20),
                          ]),
                          Expanded(
                              child: Center(
                                  child: SingleChildScrollView(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 22),
                                      child: Column(children: [
                                        AnimatedContainer(
                                            duration: still
                                                ? Duration.zero
                                                : const Duration(
                                                    milliseconds: 380),
                                            curve: Curves.easeOutCubic,
                                            height: compact ? 140 : 230,
                                            child: FittedBox(
                                                child: TweenAnimationBuilder<
                                                        double>(
                                                    key: ValueKey(scene),
                                                    tween: Tween(
                                                        begin: still ? 1 : 0,
                                                        end: 1),
                                                    duration: still
                                                        ? Duration.zero
                                                        : const Duration(
                                                            milliseconds: 900),
                                                    curve: Curves.easeOutBack,
                                                    builder:
                                                        (context, value,
                                                                child) =>
                                                            SizedBox(
                                                                height: 230,
                                                                width: 320,
                                                                child: Stack(
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    children: [
                                                                      for (final (
                                                                            side,
                                                                            icon,
                                                                            color
                                                                          ) in [
                                                                        (
                                                                          -1,
                                                                          scene == 6
                                                                              ? Icons.star_rounded
                                                                              : subjects[field]!,
                                                                          const Color(
                                                                              0xff51e7be)
                                                                        ),
                                                                        (
                                                                          1,
                                                                          scene == 6
                                                                              ? Icons.star_rounded
                                                                              : Icons.rocket_launch_rounded,
                                                                          const Color(
                                                                              0xffffc75d)
                                                                        )
                                                                      ])
                                                                        Transform.translate(
                                                                            offset:
                                                                                Offset(side * 104 * value, -60 * value),
                                                                            child: Transform.rotate(angle: side * value * .3, child: Icon(icon, color: color, size: 40))),
                                                                      Transform.translate(
                                                                          offset: Offset(
                                                                              0,
                                                                              140 * (1 - value)),
                                                                          child: child),
                                                                    ])),
                                                    child: Norie2D(
                                                        action: poses[scene],
                                                        size: 205)))),
                                        content(),
                                      ])))),
                          Padding(
                              padding: const EdgeInsets.all(16),
                              child: SizedBox(
                                  width: double.infinity,
                                  child: FilledButton.icon(
                                      style: FilledButton.styleFrom(
                                          backgroundColor:
                                              const Color(0xff51e7be),
                                          foregroundColor:
                                              const Color(0xff08213b),
                                          minimumSize: const Size(0, 54)),
                                      onPressed: () => scene == 6
                                          ? finish(tour: true)
                                          : go(scene + 1),
                                      icon: const Icon(
                                          Icons.arrow_forward_rounded),
                                      label: Text(switch (scene) {
                                        0 => 'Get started',
                                        5 => 'Maybe later',
                                        6 => 'Tour my dashboard',
                                        _ => 'Continue'
                                      })))),
                        ]))))));
  }
}
