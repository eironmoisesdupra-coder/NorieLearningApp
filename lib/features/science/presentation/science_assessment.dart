import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/account/curriculum_session_guard.dart';
import '../../../core/audio/norie_audio_manager.dart';
import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/sync/norie_economy_store.dart';
import '../../../core/theme/norie_theme.dart';
import '../../learning/presentation/learn_continue_card.dart';
import '../data/chemistry_catalog.dart';
import '../data/science_extensions.dart';
import '../data/science_review.dart';
import '../data/science_tutor.dart';
import '../domain/science_lesson.dart';
import 'science_lesson_player.dart';
import '../../../core/widgets/science_scene.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../../core/widgets/weekly_dungeon.dart';

class _VaultVictory extends StatelessWidget {
  const _VaultVictory({required this.score, required this.awarded});
  final int score;
  final bool awarded;

  @override
  Widget build(BuildContext context) {
    final reduced = NorieMotion.reduced(context);
    final medal = WeeklyScienceRound.medal(score);
    final metal = switch (medal) {
      'Gold' => dungeonGold,
      'Silver' => const Color(0xffdcdeff),
      'Bronze' => const Color(0xffffa16d),
      _ => dungeonViolet
    };
    return TweenAnimationBuilder<double>(
        tween: Tween(begin: reduced ? 1.0 : 0.0, end: 1.0),
        duration: reduced ? Duration.zero : const Duration(milliseconds: 2200),
        child: Norie2D(
            size: 92, action: Norie2DAction.celebrate, reduceMotion: reduced),
        builder: (context, progress, mascot) {
          final reveal =
              Curves.easeOut.transform((progress * 2).clamp(0.0, 1.0));
          final count = Curves.easeOut
              .transform(((progress - .48) / .52).clamp(0.0, 1.0));
          return Column(children: [
            SizedBox(
              height: 146,
              width: double.infinity,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: DungeonWall(
                      phase: .25 + .15 * reveal,
                      child: DecoratedBox(
                          decoration: BoxDecoration(
                              gradient: RadialGradient(radius: .85, colors: [
                            dungeonGold.withValues(alpha: .9 * reveal),
                            Colors.transparent
                          ])),
                          child: Opacity(
                              opacity: reveal,
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    mascot!,
                                    Transform.scale(
                                        scale: Curves.easeOutBack
                                            .transform(reveal),
                                        child: Icon(
                                            awarded
                                                ? Icons.monetization_on_rounded
                                                : Icons
                                                    .workspace_premium_rounded,
                                            size: 54,
                                            color:
                                                awarded ? dungeonGold : metal)),
                                  ]))))),
            ),
            Opacity(
                opacity: reveal,
                child: Text(medal,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: metal))),
            Text(
                score >= WeeklyScienceRound.winningScore
                    ? 'Vesper: “Well played!”'
                    : 'Vesper: “Come back for another round.”',
                textAlign: TextAlign.center),
            if (awarded)
              Semantics(
                  label:
                      '+${WeeklyScienceRound.xp} XP · +${WeeklyScienceRound.credits} credits',
                  excludeSemantics: true,
                  child: Text(
                      '+${(WeeklyScienceRound.xp * count).round()} XP · +${(WeeklyScienceRound.credits * count).round()} credits',
                      style: const TextStyle(
                          color: dungeonGold, fontWeight: FontWeight.bold))),
          ]);
        });
  }
}

class ScienceAssessment extends StatefulWidget {
  const ScienceAssessment.weekly(WeeklyScienceRound this.round, {super.key})
      : mode = TutorMode.weekly,
        plan = null,
        unit = null;
  const ScienceAssessment.mock(SciencePlan this.plan, {super.key})
      : mode = TutorMode.mock,
        round = null,
        unit = null;
  const ScienceAssessment.exam(ScienceUnit this.unit, {super.key})
      : mode = TutorMode.exam,
        round = null,
        plan = null;
  const ScienceAssessment.diagnostic(SciencePlan this.plan, {super.key})
      : mode = TutorMode.diagnostic,
        round = null,
        unit = null;
  const ScienceAssessment.adaptive(SciencePlan this.plan, {super.key})
      : mode = TutorMode.adaptive,
        round = null,
        unit = null;

  final TutorMode mode;
  final WeeklyScienceRound? round;
  final SciencePlan? plan;
  final ScienceUnit? unit;

  @override
  State<ScienceAssessment> createState() => _ScienceAssessmentState();
}

class _ScienceAssessmentState extends State<ScienceAssessment>
    with CurriculumSessionGuard {
  final _random = Random();
  final _answers = <String, bool>{};
  late final _adaptive = widget.mode == TutorMode.adaptive
      ? AdaptivePractice(widget.plan!, _random)
      : null;
  late final _cards = switch (widget.mode) {
    TutorMode.weekly => widget.round!.cards,
    TutorMode.mock => widget.plan!.mockExam(_random),
    TutorMode.exam => unitExam(widget.unit!, _random),
    TutorMode.diagnostic => widget.plan!.diagnostic(_random),
    TutorMode.adaptive => [_adaptive!.next()],
  };
  int get _total => _adaptive == null ? _cards.length : 6;
  int _index = 0;
  final _choices = <String, int>{};
  bool _saving = false;
  bool _saveFailed = false;
  int? _previousScore;
  bool _awarded = false;
  late final _seed = _random.nextInt(1 << 30);
  Object? _soundtrack;

  @override
  void initState() {
    super.initState();
    if (widget.round != null) {
      _soundtrack = NorieAudioManager.instance.enterContext(NorieAudioContext.vaultQuiz);
    }
  }

  void _leaveStudyMusic() {
    if (_soundtrack case final token?) {
      NorieAudioManager.instance.leaveContext(token);
      _soundtrack = null;
    }
  }

  @override
  void dispose() {
    _leaveStudyMusic();
    super.dispose();
  }

  Future<void> _advance() async {
    if (_saving || !curriculumSessionCurrent || _index >= _total) return;
    final correct = _answers[_cards[_index].id];
    if (correct == null) return;
    if (widget.round != null) NorieAudioManager.instance.playUiTap();
    if (_index + 1 < _total) {
      if (_adaptive case final session?) {
        _cards.add(session.next(lastCorrect: correct));
      }
      setState(() => _index++);
      return;
    }
    setState(() => _saving = true);
    final key = switch (widget.mode) {
      TutorMode.weekly => widget.round!.key,
      TutorMode.mock => widget.plan!.mockKey,
      TutorMode.exam => unitExamKey(widget.unit!),
      TutorMode.diagnostic => widget.plan!.diagnosticKey,
      TutorMode.adaptive => null,
    };
    try {
      if (widget.round case final round?) {
        _previousScore = ScienceReview.instance.latest(round.key)?.correct;
      }
      await ScienceReview.instance.recordBatch(_answers, assessment: key);
      if (!mounted || !curriculumSessionCurrent) return;
      if (widget.round case final round?) {
        _awarded = NorieProgression.instance.reward(round.key,
            xp: WeeklyScienceRound.xp, credits: WeeklyScienceRound.credits);
      }
    } on StateError catch (error) {
      debugPrint('Assessment storage error: $error');
      _saveFailed = true;
    } on PlatformException catch (error) {
      debugPrint('Assessment storage unavailable: ${error.code}');
      _saveFailed = true;
    }
    _leaveStudyMusic();
    if (curriculumSessionCurrent) setState(() => _index++);
  }

  @override
  Widget build(BuildContext context) {
    if (!curriculumSessionCurrent) return changedCurriculumSession;
    final done = _index == _total;
    if (widget.mode == TutorMode.diagnostic) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.mode.title)),
        body: ScienceScene(
            sky: ScienceSky.forField(widget.plan!.field),
            child: SafeArea(
                child: Center(
                    child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: SingleChildScrollView(
                key: ValueKey(_index),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 34),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ScienceFrame(children: [
                        Row(children: [
                          Norie2D(
                              size: 62,
                              action: done
                                  ? Norie2DAction.cheer
                                  : Norie2DAction.point),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                Text(
                                    '${widget.plan!.field} · ${widget.plan!.grade}',
                                    style: const TextStyle(
                                        color: NorieColors.cyan,
                                        fontWeight: FontWeight.bold)),
                                Text(
                                    done
                                        ? 'Your results'
                                        : 'Question ${_index + 1} of $_total',
                                    style:
                                        Theme.of(context).textTheme.titleLarge),
                              ])),
                        ]),
                        const SizedBox(height: 8),
                        Row(children: [
                          for (var step = 0; step < _total; step++)
                            Expanded(
                                child: Container(
                                    height: 7,
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 2),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      color: step < _answers.length
                                          ? const Color(0xff57e7b8)
                                          : step == _index
                                              ? const Color(0xffffce61)
                                              : Colors.white24,
                                    ))),
                        ]),
                        if (_index == 0) ...[
                          const SizedBox(height: 12),
                          const Text(
                              'Pick one answer per question. Submit to see your feedback. Leaving early discards your answers. No XP or mastery changes.',
                              style: TextStyle(height: 1.4)),
                        ],
                      ]),
                      const SizedBox(height: 26),
                      if (done)
                        ..._results()
                      else
                        ScienceFrame(
                            accent: const Color(0xffbfaaff),
                            children: _question(_cards[_index])),
                    ]),
              ),
            )))),
      );
    }
    if (widget.round case final round?) {
      final won = _answers.values.where((correct) => correct).length >=
          WeeklyScienceRound.winningScore;
      final assessment = Scaffold(
        appBar: AppBar(title: const Text('Vesper’s Vault')),
        body: DungeonWall(
            child: SafeArea(
                child: Center(
                    child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(children: [
            Padding(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
                child: DungeonProgress(
                    completed: _answers.length,
                    total: _total,
                    section: done
                        ? (won ? 'Vault cleared' : 'Round complete')
                        : round.sections[_cards[_index].id]!)),
            Expanded(
                child: SingleChildScrollView(
              key: ValueKey(_index),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ScienceFrame(accent: dungeonViolet, children: [
                if (done) ..._results() else ..._question(_cards[_index]),
              ]),
            ))
          ]),
        )))),
      );
      if (!done || _saveFailed) return assessment;
      return VaultSequence(
          awarded: _awarded,
          scene: won ? VaultScene.victory : VaultScene.defeat,
          child: assessment);
    }
    return Scaffold(
      appBar: AppBar(title: Text(widget.mode.title)),
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: SingleChildScrollView(
          key: ValueKey(_index),
          padding: const EdgeInsets.all(18),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(
                widget.unit?.title ??
                    '${widget.plan!.field} · ${widget.plan!.grade}',
                style: const TextStyle(
                    color: NorieColors.cyan, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            LinearProgressIndicator(value: _index / _total),
            const SizedBox(height: 14),
            if (done) ..._results() else ..._question(_cards[_index]),
          ]),
        ),
      ))),
    );
  }

  List<Widget> _question(ReviewCard card) {
    final answer = _answers[card.id];
    final level = _adaptive?.level;
    return [
      if (widget.mode != TutorMode.diagnostic)
        Text(
            'Question ${_index + 1} of $_total${level == null ? '' : ' · ${level.name}'}'),
      if (_index == 0 && widget.mode != TutorMode.diagnostic)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(widget.round != null
              ? 'Choose once per seal. Submit all 20 for feedback. Leaving early discards this run.'
              : level == null
                  ? 'Choose once per question. Submit at the end for feedback. Leaving early discards this attempt. No XP or mastery changes.'
                  : 'Correct answers increase difficulty. A miss brings a simpler question when available. Finish to save your practice.'),
        ),
      if (widget.mode != TutorMode.diagnostic) const SizedBox(height: 12),
      ScienceQuestionView(
          item: card.item,
          accent: widget.round == null ? NorieColors.cyan : dungeonViolet,
          seed: _seed + _index,
          deferFeedback: level == null,
          onChoice: (option) {
            _choices[card.id] = option;
            if (widget.round != null) NorieAudioManager.instance.playQuizSelect();
          },
          onGraded: (correct) {
            if (!curriculumSessionCurrent || _answers.containsKey(card.id)) {
              return;
            }
            setState(() => _answers[card.id] = correct);
          }),
      if (answer == false && level != null) _coach(card),
      if (answer != null) ...[
        const SizedBox(height: 16),
        FilledButton(
            style: widget.round == null
                ? null
                : FilledButton.styleFrom(
                    backgroundColor: dungeonViolet,
                    foregroundColor: const Color(0xff1a0e31),
                    minimumSize: const Size(0, 48)),
            onPressed: _saving ? null : _advance,
            child: Text(
                _index + 1 == _total ? 'Submit answers' : 'Next question')),
      ],
    ];
  }

  Widget _coach(ReviewCard card) {
    final lesson = card.place.lesson;
    final prerequisite = lessonCase(lesson.id)?.prerequisite;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 10),
      Text('Norie suggests: ${lessonSkill(lesson)}',
          style: const TextStyle(color: NorieColors.cyan)),
      if (prerequisite != null)
        _link(ScienceCatalog.locate(prerequisite)!, 'Foundation'),
      _link(card.place, 'Revisit'),
    ]);
  }

  Widget _link(ScienceLessonPlace p, String label) => TextButton(
        onPressed: () => openScienceLesson(context, p),
        child: Text('$label: ${p.lesson.title}'),
      );

  List<Widget> _results() {
    final score = _answers.values.where((v) => v).length;
    final misses = _cards.where((card) => _answers[card.id] == false);
    return [
      if (widget.mode == TutorMode.diagnostic) ...[
        ScienceFrame(accent: const Color(0xff57e7b8), children: [
          Text('$score of $_total correct',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text(
              'This is a sample, not a grade. Your plan uses these answers to recommend what to study.'),
          if (_saveFailed)
            const Text(
                'Could not save on this device. This report may not survive a restart.'),
          const SizedBox(height: 12),
          FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.map_outlined),
              label: const Text('Back to my plan')),
        ]),
        const SizedBox(height: 16),
        if (misses.isNotEmpty)
          ScienceFrame(children: [
            const Text('Review missed questions'),
            _coach(misses.first)
          ]),
      ] else ...[
        Text('$score of $_total correct',
            style: Theme.of(context).textTheme.headlineSmall),
        if (_saveFailed)
          const Text(
              'Could not save on this device. This report may not survive a restart.'),
        if (widget.mode == TutorMode.weekly) ...[
          _VaultVictory(score: score, awarded: _awarded && !_saveFailed),
          if (!_saveFailed && !_awarded)
            Text(NorieEconomyStore.instance.hasClaim(widget.round!.key)
                ? 'Weekly reward already claimed'
                : 'Weekly reward unavailable'),
          if (_previousScore case final previous?)
            Text(
                'Previous: $previous/$_total · Change: ${score > previous ? '+' : ''}${score - previous}'),
        ] else if (widget.mode == TutorMode.mock) ...[
          const Text('Practice score only. Each lesson is sampled once.'),
          for (final course in _cards.map((card) => card.place.course).toSet())
            Builder(builder: (context) {
              final group = _cards.where((card) => card.place.course == course);
              final hits =
                  group.where((card) => _answers[card.id] == true).length;
              return Text('${course.title}: $hits of ${group.length}');
            }),
        ] else if (widget.mode == TutorMode.exam)
          Text(ScienceLesson.isMastered(score, _total)
              ? 'Unit target reached (80% or higher).'
              : 'Below the 80% unit target. Review the explanations before retrying.'),
        const SizedBox(height: 12),
        FilledButton(
            onPressed: () => Navigator.pop(context),
            child: Text(widget.round != null
                ? 'Back to Weekly Challenge'
                : widget.unit == null
                    ? 'Back to my plan'
                    : 'Back to unit')),
        if (misses.isNotEmpty) const Text('Review missed questions'),
        if (misses.isNotEmpty) _coach(misses.first),
      ],
      for (final c in [
        ...misses,
        ..._cards.where((c) => _answers[c.id] == true)
      ])
        Card(
            child: ExpansionTile(
          initiallyExpanded: c == misses.firstOrNull,
          title: Text(c.item.prompt),
          subtitle: Text(_answers[c.id]! ? 'Correct' : 'Review needed'),
          childrenPadding: const EdgeInsets.all(12),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (c.item case final ChoiceItem item) ...[
              if (!_answers[c.id]! && _choices[c.id] != null) ...[
                Text('Your answer: ${item.options[_choices[c.id]!]}'),
                if (item.corrections[_choices[c.id]] case final correction?)
                  Text(correction,
                      style: const TextStyle(color: NorieColors.cyan)),
              ],
              Text('Answer: ${item.options[item.correct]}'),
            ],
            Text(c.item.explanation, style: const TextStyle(height: 1.45)),
            if (!_answers[c.id]!) _coach(c),
          ],
        )),
    ];
  }
}
