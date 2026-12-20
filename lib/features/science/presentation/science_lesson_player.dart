import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../../core/progression/norie_lesson_journey.dart';
import '../../../core/account/curriculum_session_guard.dart';
import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../../learning/presentation/anatomy_lab_placeholder_screen.dart';
import '../../learning/presentation/anatomy_atlas_screen.dart';
import '../../learning/domain/anatomy_models.dart';
import '../data/science_review.dart';
import '../data/science_extensions.dart';
import 'science_case.dart';
import 'science_coach_screen.dart';
import '../domain/numeric_answer.dart';
import '../domain/science_lesson.dart';
import 'science_cheat_sheet.dart';
import 'science_identity.dart';
import 'science_figure.dart';
import 'science_visuals.dart';

enum _Kind {
  hook,
  goals,
  card,
  worked,
  yourTurn,
  mistakes,
  recap,
  practice,
  mastery,
  results
}

class _Step {
  const _Step(this.kind, [this.index = 0]);
  final _Kind kind;
  final int index;
}

/// Plays a [ScienceLesson] screen by screen.
class ScienceLessonPlayer extends StatefulWidget {
  const ScienceLessonPlayer({
    super.key,
    required this.lesson,
    required this.unitTitle,
    required this.accent,
    this.category = 'Chemistry',
    this.resume,
  });

  final ScienceLesson lesson;
  final String unitTitle;
  final Color accent;
  final String category;

  /// A saved bookmark to pick up from. Reading screens resume exactly; a
  /// bookmark inside practice or the mastery check restarts practice so the
  /// score covers a full attempt.
  final ScienceLessonBookmark? resume;

  @override
  State<ScienceLessonPlayer> createState() => _ScienceLessonPlayerState();
}

class _ScienceLessonPlayerState extends State<ScienceLessonPlayer>
    with CurriculumSessionGuard {
  ScienceIdentity? get _identity =>
      ScienceIdentity.resolve(widget.category, _l.id);
  Color get _accent => _identity?.accent ?? widget.accent;

  static const _atlasTargets = {
    'bio2.systems.exchange': (
      AnatomySystemId.digestive,
      'bp-FJ2564',
      'stomach'
    ),
    'bio2.systems.circulation': (
      AnatomySystemId.arterial,
      'bp-FJ3411',
      'aortic arch'
    ),
    'bio2.regulation.kidney': (
      AnatomySystemId.urinary,
      'bp-FJ3145',
      'left kidney'
    ),
    'bio2.regulation.immunity': (
      AnatomySystemId.lymphatic,
      'bp-FJ2561',
      'spleen'
    ),
    'bio2.regulation.control': (
      AnatomySystemId.nervous,
      'bp-FJ1781',
      'cerebellum'
    ),
  };
  late final List<_Step> _steps;
  final _attemptId = const Uuid().v4();
  int _at = 0;
  final _answered = <int, bool>{};
  int _workedShown = 1;
  int _hintsShown = 0;
  bool _recorded = false;
  int _xp = 0;
  NorieLevelSnapshot? _newLevel;
  int? _guess;
  bool _revealed = false;
  int _streak = 0;
  int _bestStreak = 0;

  ScienceLesson get _l => widget.lesson;

  @override
  void initState() {
    super.initState();
    _steps = [
      const _Step(_Kind.hook),
      const _Step(_Kind.goals),
      for (var i = 0; i < _l.cards.length; i++) _Step(_Kind.card, i),
      const _Step(_Kind.worked),
      const _Step(_Kind.yourTurn),
      const _Step(_Kind.mistakes),
      const _Step(_Kind.recap),
      for (var i = 0; i < _l.practice.length; i++) _Step(_Kind.practice, i),
      for (var i = 0; i < _l.mastery.length; i++) _Step(_Kind.mastery, i),
      const _Step(_Kind.results),
    ];
    _at = _resumeIndex(widget.resume);
    _bookmark();
  }

  int _resumeIndex(ScienceLessonBookmark? saved) {
    if (saved == null ||
        saved.lessonId != _l.id ||
        saved.steps != _steps.length ||
        saved.step <= 0 ||
        saved.step >= _steps.length) {
      return 0;
    }
    return switch (_steps[saved.step].kind) {
      _Kind.practice ||
      _Kind.mastery =>
        _steps.indexWhere((s) => s.kind == _Kind.practice),
      _Kind.results => 0,
      _ => saved.step,
    };
  }

  void _bookmark() => NorieLessonJourney.instance
      .openScienceLesson(_l.id, step: _at, steps: _steps.length);

  _Step get _step => _steps[_at];

  int _correct(_Kind kind) => _steps
      .asMap()
      .entries
      .where((e) => e.value.kind == kind && _answered[e.key] == true)
      .length;

  bool get _canContinue => switch (_step.kind) {
        _Kind.hook => _l.guess == null || _guess != null,
        _Kind.worked => _workedShown >= _l.worked.steps.length,
        _Kind.yourTurn => _answered.containsKey(_at),
        _Kind.practice || _Kind.mastery => _answered.containsKey(_at),
        _ => true,
      };

  void _continue() {
    if (!curriculumSessionCurrent ||
        !_canContinue ||
        _at >= _steps.length - 1) {
      return;
    }
    setState(() {
      _at++;
      _workedShown = 1;
      _hintsShown = 0;
      _revealed = false;
    });
    _bookmark();
    if (_step.kind == _Kind.results) _record();
  }

  final _newAchievements = <String>[];

  void _record() {
    if (_recorded) return;
    _recorded = true;
    final practice = _correct(_Kind.practice);
    final mastery = _correct(_Kind.mastery);
    final progress = NorieProgression.instance;
    final unlocked = progress.achievements
        .where((badge) => badge.unlocked)
        .map((badge) => badge.id)
        .toSet();
    progress.recordLessonCompletion(
      quizScore: practice,
      challengeScore: mastery,
      category: widget.category,
      topic: _l.title,
      topicId: _l.id,
      quizAttempts: _l.practice.length,
      challengeAttempts: _l.mastery.length,
    );
    _xp = (practice + mastery) * 10;
    if (_xp > 0) {
      final award =
          progress.addXp(_xp, claimKey: 'science-lesson:${_l.id}:$_attemptId');
      if (award.leveledUp) _newLevel = award.after;
    }
    _newAchievements.addAll(progress.achievements
        .where((badge) => badge.unlocked && !unlocked.contains(badge.id))
        .map((badge) => badge.title));
  }

  void _graded(bool correct) {
    if (!curriculumSessionCurrent || _answered.containsKey(_at)) return;
    final pool = _step.kind == _Kind.yourTurn ? 'guided' : _step.kind.name;
    ScienceReview.instance.record('${_l.id}:$pool:${_step.index}', correct);
    setState(() {
      _answered[_at] = correct;
      if (_scored) {
        _streak = correct ? _streak + 1 : 0;
        if (_streak > _bestStreak) _bestStreak = _streak;
      }
    });
    if (_scored) {
      NorieProgression.instance.recordTopicAnswer(
          category: widget.category, topic: widget.unitTitle, correct: correct);
    }
  }

  bool get _scored =>
      _step.kind == _Kind.practice || _step.kind == _Kind.mastery;

  String get _section => switch (_step.kind) {
        _Kind.hook || _Kind.goals => 'Start',
        _Kind.card => 'Learn ${_step.index + 1}/${_l.cards.length}',
        _Kind.worked => 'Worked example',
        _Kind.yourTurn => 'Your turn',
        _Kind.mistakes => 'Watch out',
        _Kind.recap => 'Cheat sheet',
        _Kind.practice => 'Practice ${_step.index + 1}/${_l.practice.length}',
        _Kind.mastery =>
          'Mastery check ${_step.index + 1}/${_l.mastery.length}',
        _Kind.results => 'Done',
      };

  @override
  Widget build(BuildContext context) {
    if (!curriculumSessionCurrent) return changedCurriculumSession;
    final a = _accent;
    final last = _step.kind == _Kind.results;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 16, 0),
                child: Row(children: [
                  IconButton(
                      tooltip: 'Close lesson',
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.close_rounded)),
                  if (_step.kind == _Kind.card)
                    IconButton(
                        tooltip: 'Ask Norie',
                        icon: const Icon(Icons.school_outlined),
                        onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                                builder: (_) => ScienceCoachScreen(_l,
                                    card: _l.cards[_step.index])))),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: (_at + 1) / _steps.length,
                        semanticsLabel:
                            '${_l.title}, step ${_at + 1} of ${_steps.length}',
                        minHeight: 8,
                        color: a,
                        backgroundColor: Colors.white.withValues(alpha: .08),
                      ),
                    ),
                  ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                child: Row(children: [
                  Expanded(
                    child: Text(_section.toUpperCase(),
                        style: TextStyle(
                            color: a,
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0)),
                  ),
                  const SizedBox(width: 8),
                  if (_scored && _streak >= 2)
                    Flexible(
                      child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: _StreakChip(streak: _streak)),
                    )
                  else
                    Text('${_at + 1} / ${_steps.length}',
                        style: const TextStyle(
                            color: NorieColors.textSecondary, fontSize: 12)),
                ]),
              ),
              Expanded(
                child: SingleChildScrollView(
                  key: ValueKey('step:$_at'),
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                  child: NorieMotion.reduced(context)
                      ? _body(context)
                      : TweenAnimationBuilder<double>(
                          tween: Tween(begin: 8, end: 0),
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOutCubic,
                          builder: (context, offset, child) =>
                              Transform.translate(
                                  offset: Offset(0, offset), child: child),
                          child: _body(context),
                        ),
                ),
              ),
              if (!last)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: FilledButton(
                    onPressed: _canContinue ? _continue : null,
                    style: FilledButton.styleFrom(
                      backgroundColor: a,
                      foregroundColor: const Color(0xFF140A26),
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      textStyle: const TextStyle(
                          fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    child: Text(_step.kind == _Kind.recap
                        ? 'I’m ready: start practice'
                        : _step.kind == _Kind.hook && !_canContinue
                            ? 'Make a guess first'
                            : 'Continue'),
                  ),
                ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    final a = _accent;
    switch (_step.kind) {
      case _Kind.hook:
        return _Panel(
            accent: a,
            icon: _identity?.icon ?? Icons.school_rounded,
            title: _l.title,
            children: [
              Text(_l.hook,
                  style: const TextStyle(
                      fontSize: 18, height: 1.45, fontWeight: FontWeight.w600)),
              if (_l.guess case final guess?) ...[
                const SizedBox(height: 18),
                _GuessCard(
                  guess: guess,
                  accent: a,
                  picked: _guess,
                  onPick: (i) => setState(() => _guess = i),
                ),
              ],
            ]);
      case _Kind.goals:
        return _Panel(
            accent: a,
            icon: Icons.flag_rounded,
            title: 'You will be able to',
            children: [
              for (final g in _l.goals)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check_circle_rounded, color: a, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                            child: Text(g,
                                style: const TextStyle(
                                    fontSize: 16, height: 1.35))),
                      ]),
                ),
            ]);
      case _Kind.card:
        final card = _l.cards[_step.index];
        final target = _atlasTargets[_l.id];
        return _Panel(
            accent: a,
            icon: Icons.lightbulb_rounded,
            title: card.title,
            children: [
              for (final paragraph
                  in card.body.split(RegExp(r'\n\s*\n')).indexed)
                Padding(
                  padding: EdgeInsets.only(top: paragraph.$1 == 0 ? 0 : 12),
                  child: Text(paragraph.$2,
                      style: const TextStyle(fontSize: 17, height: 1.5)),
                ),
              if (_step.index == 0) ScienceDiagram(lessonId: _l.id, accent: a),
              if (_step.index == 0 && target != null)
                OutlinedButton.icon(
                  onPressed: () {
                    NorieProgression.instance
                        .recordSubjectExplored('3D Anatomy Lab');
                    Navigator.of(context).push(MaterialPageRoute<void>(
                      builder: (_) => AnatomyAtlasScreen(
                        initialSystems: {target.$1},
                        initialStructureId: target.$2,
                      ),
                    ));
                  },
                  icon: const Icon(Icons.view_in_ar_rounded),
                  label: Text('Explore the ${target.$3} in 3D'),
                ),
              if (card.diagram.isNotEmpty) ...[
                const SizedBox(height: 16),
                LayoutBuilder(builder: (context, constraints) {
                  final stacked = constraints.maxWidth <
                      23 * MediaQuery.textScalerOf(context).scale(16);
                  return Column(children: [
                    for (final (label, value) in card.diagram)
                      Container(
                        decoration: const BoxDecoration(
                          border: Border(
                              bottom: BorderSide(color: NorieColors.border)),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Flex(
                          direction: stacked ? Axis.vertical : Axis.horizontal,
                          crossAxisAlignment: stacked
                              ? CrossAxisAlignment.stretch
                              : CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width:
                                  stacked ? null : constraints.maxWidth * .36,
                              child: Text(label,
                                  style: TextStyle(
                                      color: a,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold)),
                            ),
                            SizedBox(width: 12, height: stacked ? 4 : 0),
                            if (stacked)
                              Text(value,
                                  style: const TextStyle(
                                      fontSize: 16, height: 1.45))
                            else
                              Expanded(
                                  child: Text(value,
                                      style: const TextStyle(
                                          fontSize: 16, height: 1.45))),
                          ],
                        ),
                      ),
                  ]);
                }),
              ],
              if (card.openAtlas)
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                          builder: (_) => const AnatomyLabPlaceholderScreen())),
                  icon: const Icon(Icons.accessibility_new_rounded),
                  label: const Text('Explore in 3D Anatomy Lab'),
                ),
              if (card.visual != null) ...[
                const SizedBox(height: 16),
                ScienceVisual(card.visual!, accent: a),
              ],
              if (card.figure case final figure?) ...[
                const SizedBox(height: 16),
                ScienceFigure(figure, accent: a),
              ],
              if (card.quickCheck case final check?) ...[
                const SizedBox(height: 16),
                _QuickCheckCard(
                  check: check,
                  accent: a,
                  revealed: _revealed,
                  onReveal: () => setState(() => _revealed = true),
                ),
              ],
              if (_step.index == _l.cards.length - 1) ...[
                if (lessonCase(_l.id) case final extension?)
                  ScienceCase(lessonId: _l.id, study: extension, accent: a)
                else
                  for (final model in ScienceModel.values)
                    if (model.lessonId == _l.id) ScienceSimulation(model: model),
              ],
            ]);
      case _Kind.worked:
        final w = _l.worked;
        return _Panel(
            accent: a,
            icon: Icons.calculate_rounded,
            title: 'Worked example',
            children: [
              Text(w.problem,
                  style: const TextStyle(
                      fontSize: 16, height: 1.45, fontWeight: FontWeight.w700)),
              const SizedBox(height: 14),
              for (var i = 0; i < _workedShown; i++)
                _StepLine(number: i + 1, text: w.steps[i], accent: a),
              if (_workedShown < w.steps.length)
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () => setState(() => _workedShown++),
                    icon: const Icon(Icons.keyboard_double_arrow_down_rounded),
                    label: const Text('Next step'),
                  ),
                )
              else
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: a.withValues(alpha: .14),
                      borderRadius: BorderRadius.circular(14)),
                  child: Text('Answer: ${w.answer}',
                      style: TextStyle(
                          color: a, fontWeight: FontWeight.w900, fontSize: 16)),
                ),
            ]);
      case _Kind.yourTurn:
        final g = _l.yourTurn;
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScienceQuestionView(
                key: ValueKey('item:$_at'),
                item: g.item,
                accent: a,
                seed: _l.id.hashCode,
                onGraded: _graded,
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < _hintsShown; i++)
                _StepLine(
                    number: i + 1, text: g.hints[i], accent: a, label: 'Hint'),
              if (_hintsShown < g.hints.length && !_answered.containsKey(_at))
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => setState(() => _hintsShown++),
                    icon: const Icon(Icons.tips_and_updates_rounded),
                    label: Text(_hintsShown == 0 ? 'Show a hint' : 'Next hint'),
                  ),
                ),
            ]);
      case _Kind.mistakes:
        return _Panel(
            accent: a,
            icon: Icons.warning_amber_rounded,
            title: 'Common mistakes',
            children: [
              for (final m in _l.mistakes)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: NorieColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: NorieColors.border),
                  ),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _MarkLine(
                            icon: Icons.close_rounded,
                            color: const Color(0xFFFB7185),
                            text: m.wrong),
                        const SizedBox(height: 6),
                        _MarkLine(
                            icon: Icons.check_rounded,
                            color: const Color(0xFF34D399),
                            text: m.right),
                      ]),
                ),
            ]);
      case _Kind.recap:
        return _Panel(
            accent: a,
            icon: Icons.bookmark_rounded,
            title: 'Your cheat sheet',
            children: [
              const Text(
                  'Everything from this lesson on one page. You can open it again anytime from the lesson list.',
                  style: TextStyle(color: NorieColors.textSecondary)),
              const SizedBox(height: 14),
              ScienceCheatSheet(lesson: _l, accent: a),
              const SizedBox(height: 4),
              Text(
                  'Next: ${_l.practice.length} practice questions, then a ${_l.mastery.length}-question mastery check. Each right answer is +10 XP.',
                  style: const TextStyle(color: NorieColors.textSecondary)),
            ]);
      case _Kind.practice:
        return ScienceQuestionView(
            key: ValueKey('item:$_at'),
            item: _l.practice[_step.index],
            accent: a,
            seed: _l.id.hashCode + _at,
            praiseIndex: _at,
            showXp: true,
            onGraded: _graded);
      case _Kind.mastery:
        return ScienceQuestionView(
            key: ValueKey('item:$_at'),
            item: _l.mastery[_step.index],
            accent: a,
            seed: _l.id.hashCode + _at,
            praiseIndex: _at,
            showXp: true,
            onGraded: _graded);
      case _Kind.results:
        final practice = _correct(_Kind.practice);
        final mastery = _correct(_Kind.mastery);
        final mastered = ScienceLesson.isMastered(mastery, _l.mastery.length);
        final missed = [
          for (final entry in _steps.asMap().entries)
            if (entry.value.kind == _Kind.mastery &&
                _answered[entry.key] == false)
              _l.mastery[entry.value.index],
        ];
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              if (_newLevel case final rank?)
                NoriePopIn(
                    child: Semantics(
                        liveRegion: true,
                        child: Column(children: [
                          const Norie2D(
                              action: Norie2DAction.celebrate, size: 104),
                          Text('Level up! ${rank.level} · ${rank.title}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  color: Color(0xFFFFCA58),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 22)),
                        ]))),
              _Stars(
                  count: mastery == _l.mastery.length
                      ? 3
                      : mastered
                          ? 2
                          : 1),
              const SizedBox(height: 4),
              if (_newLevel == null)
                NoriePopIn(
                    child: Norie2D(
                  action: mastered
                      ? Norie2DAction.celebrate
                      : Norie2DAction.determined,
                  size: 88,
                )),
              const SizedBox(height: 8),
              Text(mastered ? 'Lesson mastered!' : 'Lesson complete',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.w900)),
              const SizedBox(height: 4),
              Text(
                  mastered
                      ? 'You scored 80% or more on the mastery check.'
                      : 'Score 80% on the mastery check to master it.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: NorieColors.textSecondary)),
              const SizedBox(height: 18),
              LayoutBuilder(builder: (context, constraints) {
                final stats = [
                  _Stat(
                      label: 'Practice',
                      value: '$practice/${_l.practice.length}',
                      accent: a),
                  _Stat(
                      label: 'Mastery',
                      value: '$mastery/${_l.mastery.length}',
                      accent: a),
                  _Stat(
                      label: 'XP',
                      value: '+$_xp',
                      accent: const Color(0xFFFBBF24)),
                ];
                if (constraints.maxWidth <
                    MediaQuery.textScalerOf(context).scale(260)) {
                  return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 8,
                      children: stats);
                }
                return Row(spacing: 10, children: [
                  for (final stat in stats) Expanded(child: stat)
                ]);
              }),
              if (_bestStreak >= 2) ...[
                const SizedBox(height: 12),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Icon(Icons.local_fire_department_rounded,
                      color: Color(0xFFFB923C)),
                  const SizedBox(width: 6),
                  Flexible(
                      child: Text('Best streak: $_bestStreak in a row',
                          style: const TextStyle(fontWeight: FontWeight.w800))),
                ]),
              ],
              for (final title in _newAchievements)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Semantics(
                      liveRegion: true,
                      child: NoriePopIn(
                        child: Text('Achievement unlocked: $title',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: Color(0xFFFBBF24),
                                fontWeight: FontWeight.bold)),
                      )),
                ),
              if (missed.isNotEmpty) ...[
                const SizedBox(height: 16),
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: Text(
                      'Review missed mastery questions (${missed.length})'),
                  children: [
                    for (final item in missed)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(item.prompt,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              _Solution(item: item, accent: a),
                            ]),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 22),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                style: FilledButton.styleFrom(
                    backgroundColor: a,
                    foregroundColor: const Color(0xFF140A26),
                    minimumSize: const Size.fromHeight(52)),
                child: const Text('Back to lessons',
                    style: TextStyle(fontWeight: FontWeight.w900)),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                        builder: (_) => ScienceLessonPlayer(
                            lesson: _l,
                            unitTitle: widget.unitTitle,
                            accent: a,
                            category: widget.category))),
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48)),
                child: const Text('Try again'),
              ),
              if (_l.cheatSheet != null)
                TextButton.icon(
                  onPressed: () => showScienceCheatSheet(context, _l, a),
                  icon: const Icon(Icons.bookmark_rounded),
                  label: const Text('Open cheat sheet'),
                ),
            ]);
    }
  }
}

class _Panel extends StatelessWidget {
  const _Panel(
      {required this.accent,
      required this.icon,
      required this.title,
      required this.children});
  final Color accent;
  final IconData icon;
  final String title;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Semantics(
            header: true,
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(icon, color: accent, size: 26),
              const SizedBox(width: 10),
              Expanded(
                  child: Text(title,
                      style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          height: 1.22))),
            ])),
        const SizedBox(height: 14),
        ...children,
      ]);
}

class _StepLine extends StatelessWidget {
  const _StepLine(
      {required this.number,
      required this.text,
      required this.accent,
      this.label = 'Step'});
  final int number;
  final String text;
  final Color accent;
  final String label;
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: NorieColors.surface,
          border: Border(left: BorderSide(color: accent, width: 3)),
        ),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('$label $number',
              style: TextStyle(
                  color: accent, fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 4),
          Text(text, style: const TextStyle(fontSize: 16, height: 1.45)),
        ]),
      );
}

class _MarkLine extends StatelessWidget {
  const _MarkLine(
      {required this.icon, required this.color, required this.text});
  final IconData icon;
  final Color color;
  final String text;
  @override
  Widget build(BuildContext context) =>
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Expanded(
            child:
                Text(text, style: const TextStyle(fontSize: 15, height: 1.35))),
      ]);
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, required this.accent});
  final String label;
  final String value;
  final Color accent;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: NorieColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withValues(alpha: .35)),
        ),
        child: Column(children: [
          FittedBox(
              child: Text(value,
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: accent))),
          Text(label,
              style: const TextStyle(
                  color: NorieColors.textSecondary, fontSize: 12)),
        ]),
      );
}

/// One question: multiple choice or a typed number.
class ScienceQuestionView extends StatefulWidget {
  const ScienceQuestionView(
      {super.key,
      required this.item,
      required this.accent,
      required this.seed,
      required this.onGraded,
      this.onChoice,
      this.deferFeedback = false,
      this.praiseIndex = 0,
      this.showXp = false});
  final PracticeItem item;
  final Color accent;
  final int seed;
  final ValueChanged<bool> onGraded;
  final ValueChanged<int>? onChoice;
  final int praiseIndex;
  final bool showXp;
  final bool deferFeedback;

  static const _praise = [
    'Nailed it.',
    'Sharp eyes!',
    'Lab-ready.',
    'Clean work.',
    'That’s the way.',
    'Big brain moment.',
  ];
  static const _comfort = [
    'Every scientist misses sometimes. See why:',
    'Close! Here’s the trick:',
    'Good try. Check the steps:',
  ];
  @override
  State<ScienceQuestionView> createState() => _ItemViewState();
}

class _ItemViewState extends State<ScienceQuestionView> {
  final _field = TextEditingController();
  late final List<int> _order;
  int? _picked;
  bool? _correct;
  String? _note;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _order = item is ChoiceItem
        ? (List<int>.generate(item.options.length, (i) => i)
          ..shuffle(math.Random(widget.seed)))
        : const [];
  }

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  void _choose(int option) {
    if (_correct != null) return;
    final item = widget.item as ChoiceItem;
    final ok = option == item.correct;
    setState(() {
      _picked = option;
      _correct = ok;
    });
    widget.onChoice?.call(option);
    widget.onGraded(ok);
  }

  void _checkNumber() {
    if (_correct != null) return;
    final item = widget.item as NumericItem;
    final verdict = item.key.check(_field.text);
    switch (verdict) {
      case NumericVerdict.unreadable:
        setState(() => _note = 'Type a number, like 2.5 or 2.5 x 10^3.');
        return;
      case NumericVerdict.wrongForm:
        setState(() => _note = item.key.form == NumberForm.scientific
            ? 'Write it as a × 10ⁿ with a between 1 and 10, like 4.2 x 10^-5.'
            : 'Write it in standard form, without “× 10”.');
        return;
      case NumericVerdict.wrongSigFigs:
        setState(() {
          _correct = false;
          _note = 'Right value, but the number of significant figures is off.';
        });
      case NumericVerdict.wrongValue:
        setState(() {
          _correct = false;
          _note = null;
        });
      case NumericVerdict.correct:
        setState(() {
          _correct = true;
          _note = null;
        });
    }
    widget.onGraded(_correct!);
  }

  void _insert(String text) {
    final value = _field.value;
    final start =
        value.selection.isValid ? value.selection.start : value.text.length;
    final end =
        value.selection.isValid ? value.selection.end : value.text.length;
    final next = value.text.replaceRange(start, end, text);
    _field.value = TextEditingValue(
        text: next,
        selection: TextSelection.collapsed(offset: start + text.length));
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.accent;
    final item = widget.item;
    final reveal = !widget.deferFeedback && _correct != null;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(item.prompt,
          style: const TextStyle(
              fontSize: 18, height: 1.4, fontWeight: FontWeight.w700)),
      const SizedBox(height: 16),
      if (item is ChoiceItem)
        for (final i in _order)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: OutlinedButton(
              onPressed: _correct == null ? () => _choose(i) : null,
              style: OutlinedButton.styleFrom(
                alignment: Alignment.centerLeft,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                foregroundColor: NorieColors.textPrimary,
                disabledForegroundColor: NorieColors.textPrimary,
                backgroundColor: !widget.deferFeedback &&
                        _correct != null &&
                        i == item.correct
                    ? const Color(0xFF34D399).withValues(alpha: .2)
                    : _picked == i
                        ? (widget.deferFeedback ? a : const Color(0xFFFB7185))
                            .withValues(alpha: .2)
                        : null,
                side: BorderSide(
                  width: 1.6,
                  color: !widget.deferFeedback &&
                          _correct != null &&
                          i == item.correct
                      ? const Color(0xFF34D399)
                      : _picked == i
                          ? widget.deferFeedback
                              ? a
                              : const Color(0xFFFB7185)
                          : Colors.white.withValues(alpha: .16),
                ),
              ),
              child: Row(children: [
                Semantics(
                  selected: _picked == i,
                  label: reveal && i == item.correct
                      ? 'Correct answer'
                      : reveal && _picked == i
                          ? 'Your answer, incorrect'
                          : null,
                  child: AnimatedSwitcher(
                    duration: NorieMotion.reduced(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 180),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Icon(
                      reveal && i == item.correct
                          ? Icons.check_circle_rounded
                          : reveal && _picked == i
                              ? Icons.cancel_rounded
                              : _picked == i
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_unchecked,
                      key: ValueKey((reveal, _picked == i)),
                      size: 19,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(item.options[i],
                        style: const TextStyle(
                            fontSize: 16,
                            height: 1.4,
                            fontWeight: FontWeight.w600))),
              ]),
            ),
          ),
      if (item is NumericItem) ...[
        Row(children: [
          Expanded(
            child: TextField(
              key: const ValueKey('numeric-answer'),
              controller: _field,
              enabled: _correct == null,
              keyboardType: TextInputType.text,
              autocorrect: false,
              enableSuggestions: false,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              decoration: InputDecoration(
                hintText: 'Your answer',
                suffixText: item.unit.isEmpty ? null : item.unit,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onSubmitted: (_) => _checkNumber(),
            ),
          ),
        ]),
        const SizedBox(height: 8),
        if (_correct == null)
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final (label, text) in const [
              ('× 10^', ' x 10^'),
              ('−', '-'),
              ('.', '.')
            ])
              ActionChip(label: Text(label), onPressed: () => _insert(text)),
          ]),
        const SizedBox(height: 12),
        if (_correct == null)
          FilledButton(
            onPressed: _checkNumber,
            style: FilledButton.styleFrom(
                backgroundColor: a.withValues(alpha: .2),
                foregroundColor: a,
                minimumSize: const Size.fromHeight(48)),
            child: const Text('Check',
                style: TextStyle(fontWeight: FontWeight.w900)),
          ),
      ],
      if (_note != null && _correct == null)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Semantics(
              liveRegion: true,
              child: Text(_note!,
                  style: const TextStyle(color: Color(0xFFFBBF24)))),
        ),
      if (_correct != null && !widget.deferFeedback)
        Semantics(
            liveRegion: true,
            child: NoriePopIn(
                child: Container(
              margin: const EdgeInsets.only(top: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: (_correct!
                        ? const Color(0xFF34D399)
                        : const Color(0xFFFB7185))
                    .withValues(alpha: .12),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: _correct!
                        ? const Color(0xFF34D399)
                        : const Color(0xFFFB7185)),
              ),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      // Norie reacts to the answer: a hop for right, a wince for wrong.
                      Norie2D(
                          key: const ValueKey('lesson-check-norie'),
                          action: _correct!
                              ? Norie2DAction.cheer
                              : Norie2DAction.oops,
                          size: 64),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(spacing: 8, runSpacing: 4, children: [
                                Text(_correct! ? 'Correct!' : 'Not quite',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 16,
                                        color: _correct!
                                            ? const Color(0xFF34D399)
                                            : const Color(0xFFFB7185))),
                                if (_correct! && widget.showXp) const _XpPop(),
                              ]),
                              const SizedBox(height: 2),
                              Text(
                                  _correct!
                                      ? ScienceQuestionView._praise[widget
                                              .praiseIndex %
                                          ScienceQuestionView._praise.length]
                                      : ScienceQuestionView._comfort[widget
                                              .praiseIndex %
                                          ScienceQuestionView._comfort.length],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: NorieColors.textSecondary)),
                            ]),
                      ),
                    ]),
                    if (_note != null) ...[
                      const SizedBox(height: 4),
                      Text(_note!)
                    ],
                    const SizedBox(height: 12),
                    Text(_correct! ? 'Why it works' : 'How to solve it',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    _Solution(item: item, accent: a),
                  ]),
            ))),
    ]);
  }
}

class _Solution extends StatelessWidget {
  const _Solution({required this.item, required this.accent});
  final PracticeItem item;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final steps = item.explanation
        .split('\n')
        .where((line) => line.trim().isNotEmpty)
        .toList();
    if (steps.length < 2) {
      return Text(item.explanation,
          style: const TextStyle(fontSize: 16, height: 1.5));
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final step in steps.indexed)
        _StepLine(number: step.$1 + 1, text: step.$2, accent: accent),
    ]);
  }
}

class _GuessCard extends StatelessWidget {
  const _GuessCard(
      {required this.guess,
      required this.accent,
      required this.picked,
      required this.onPick});

  final HookGuess guess;
  final Color accent;
  final int? picked;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: .08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: accent.withValues(alpha: .4)),
        ),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Icon(Icons.psychology_alt_rounded, color: accent),
            const SizedBox(width: 8),
            Flexible(
              child: Text('What’s your guess?',
                  style: TextStyle(color: accent, fontWeight: FontWeight.w900)),
            ),
          ]),
          const SizedBox(height: 8),
          Text(guess.question,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          for (final i
              in (List.generate(guess.options.length, (i) => i)
                ..shuffle(math.Random(guess.question.hashCode))))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: OutlinedButton(
                onPressed: picked == null ? () => onPick(i) : null,
                style: OutlinedButton.styleFrom(
                  alignment: Alignment.centerLeft,
                  minimumSize: const Size.fromHeight(46),
                  foregroundColor: NorieColors.textPrimary,
                  disabledForegroundColor: NorieColors.textPrimary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  backgroundColor: picked != null && i == guess.correct
                      ? const Color(0xFF34D399).withValues(alpha: .18)
                      : picked == i
                          ? accent.withValues(alpha: .16)
                          : null,
                  side: BorderSide(
                      width: 1.5,
                      color: picked != null && i == guess.correct
                          ? const Color(0xFF34D399)
                          : picked == i
                              ? accent
                              : Colors.white.withValues(alpha: .16)),
                ),
                child: Text(guess.options[i],
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          if (picked != null) ...[
            const SizedBox(height: 4),
            Text(picked == guess.correct ? 'Good instinct!' : 'Plot twist!',
                style: const TextStyle(
                    fontWeight: FontWeight.w900, color: Color(0xFFFBBF24))),
            const SizedBox(height: 4),
            Text(guess.reveal, style: const TextStyle(height: 1.45)),
          ],
        ]),
      );
}

class _QuickCheckCard extends StatelessWidget {
  const _QuickCheckCard(
      {required this.check,
      required this.accent,
      required this.revealed,
      required this.onReveal});

  final QuickCheck check;
  final Color accent;
  final bool revealed;
  final VoidCallback onReveal;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: NorieColors.surface,
          borderRadius: BorderRadius.circular(18),
          border:
              Border.all(color: const Color(0xFFFBBF24).withValues(alpha: .5)),
        ),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Row(children: [
            Icon(Icons.quiz_rounded, color: Color(0xFFFBBF24), size: 20),
            SizedBox(width: 8),
            Flexible(
              child: Text('Quick check',
                  style: TextStyle(
                      color: Color(0xFFFBBF24), fontWeight: FontWeight.w900)),
            ),
          ]),
          const SizedBox(height: 8),
          Text(check.question,
              style:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          AnimatedSwitcher(
            duration: NorieMotion.reduced(context)
                ? Duration.zero
                : const Duration(milliseconds: 220),
            child: revealed
                ? Text(check.answer,
                    key: const ValueKey('answer'),
                    style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.w800,
                        height: 1.4))
                : Align(
                    key: const ValueKey('button'),
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
                      onPressed: onReveal,
                      icon: const Icon(Icons.visibility_rounded),
                      label: const Text('Think, then reveal'),
                    ),
                  ),
          ),
        ]),
      );
}

class _StreakChip extends StatelessWidget {
  const _StreakChip({required this.streak});
  final int streak;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        key: ValueKey(streak),
        tween: Tween(begin: .9, end: 1),
        duration: NorieMotion.reduced(context)
            ? Duration.zero
            : const Duration(milliseconds: 200),
        curve: Curves.easeOutBack,
        builder: (context, scale, child) =>
            Transform.scale(scale: scale, child: child),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: const Color(0xFFFB923C).withValues(alpha: .18),
            borderRadius: BorderRadius.circular(99),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.local_fire_department_rounded,
                size: 16, color: Color(0xFFFB923C)),
            const SizedBox(width: 4),
            Text('$streak in a row',
                style: const TextStyle(
                    color: Color(0xFFFB923C),
                    fontWeight: FontWeight.w900,
                    fontSize: 12)),
          ]),
        ),
      );
}

class _XpPop extends StatelessWidget {
  const _XpPop();

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: NorieMotion.reduced(context)
            ? Duration.zero
            : const Duration(milliseconds: 240),
        curve: Curves.easeOutBack,
        builder: (context, t, child) => Opacity(
          opacity: t.clamp(0, 1),
          child:
              Transform.translate(offset: Offset(0, 8 * (1 - t)), child: child),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: const Color(0xFFFBBF24).withValues(alpha: .2),
            borderRadius: BorderRadius.circular(99),
          ),
          child: const Text('+10 XP',
              style: TextStyle(
                  color: Color(0xFFFBBF24),
                  fontWeight: FontWeight.w900,
                  fontSize: 12)),
        ),
      );
}

class _Stars extends StatelessWidget {
  const _Stars({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) => Semantics(
        key: ValueKey('stars-$count'),
        label: '$count of 3 stars',
        child: ExcludeSemantics(
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (var i = 0; i < 3; i++)
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: NorieMotion.reduced(context)
                    ? Duration.zero
                    : Duration(milliseconds: 240 + i * 80),
                curve: Curves.easeOutBack,
                builder: (context, t, child) =>
                    Transform.scale(scale: t, child: child),
                child: Icon(Icons.star_rounded,
                    size: i == 1 ? 54 : 42,
                    color: i < count
                        ? const Color(0xFFFBBF24)
                        : Colors.white.withValues(alpha: .15)),
              ),
          ]),
        ),
      );
}
