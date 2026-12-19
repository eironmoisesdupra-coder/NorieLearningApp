import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/account/curriculum_session_guard.dart';
import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../../core/theme/norie_theme.dart';
import '../../learning/presentation/learn_continue_card.dart';
import '../data/chemistry_catalog.dart';
import '../data/science_extensions.dart';
import '../data/science_review.dart';
import '../data/science_tutor.dart';
import '../domain/science_lesson.dart';
import 'science_lesson_player.dart';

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
  late final _seed = _random.nextInt(1 << 30);

  Future<void> _advance() async {
    if (_saving || !curriculumSessionCurrent || _index >= _total) return;
    final correct = _answers[_cards[_index].id];
    if (correct == null) return;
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
    } on StateError catch (error) {
      debugPrint('Assessment storage error: $error');
      _saveFailed = true;
    } on PlatformException catch (error) {
      debugPrint('Assessment storage unavailable: ${error.code}');
      _saveFailed = true;
    }
    if (curriculumSessionCurrent) setState(() => _index++);
  }

  @override
  Widget build(BuildContext context) {
    if (!curriculumSessionCurrent) return changedCurriculumSession;
    final done = _index == _total;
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
                widget.round?.grade ??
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
      Text(
          'Question ${_index + 1} of $_total${level == null ? '' : ' · ${level.name}'}'),
      if (_index == 0)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(level == null
              ? 'Choose once per question. Submit at the end for feedback. Leaving early discards this attempt. No XP or mastery changes.'
              : 'Correct answers increase difficulty. A miss brings a simpler question when available. Finish to save your practice.'),
        ),
      const SizedBox(height: 12),
      ScienceQuestionView(
          item: card.item,
          accent: NorieColors.cyan,
          seed: _seed + _index,
          deferFeedback: level == null,
          onChoice: (option) => _choices[card.id] = option,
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
            onPressed: _saving ? null : _advance,
            child: Text(
                _index + 1 == _total ? 'Submit answers' : 'Next question')),
      ],
    ];
  }

  Widget _coach(ReviewCard card) {
    final study = scienceExtensions[card.place.lesson.id]!;
    final prerequisite = study.prerequisite;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 10),
      Text('Norie suggests: ${study.skill}',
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
      Text('$score of $_total correct',
          style: Theme.of(context).textTheme.headlineSmall),
      if (_saveFailed)
        const Text(
            'Could not save on this device. This report may not survive a restart.'),
      if (widget.mode == TutorMode.weekly) ...[
        Center(
            child: Norie2D(
                size: 80,
                action: score == _total
                    ? Norie2DAction.celebrate
                    : Norie2DAction.cheer)),
        Text(WeeklyScienceRound.medal(score),
            style: Theme.of(context).textTheme.titleLarge),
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
            : 'Below the 80% unit target. Review the explanations before retrying.')
      else if (widget.mode == TutorMode.diagnostic)
        const Text(
            'This is a sample, not a grade. Your plan uses these answers to recommend what to study.'),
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
