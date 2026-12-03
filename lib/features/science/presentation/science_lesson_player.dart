import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../../core/progression/norie_lesson_journey.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../domain/numeric_answer.dart';
import '../domain/science_lesson.dart';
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

class _ScienceLessonPlayerState extends State<ScienceLessonPlayer> {
  late final List<_Step> _steps;
  final _attemptId = const Uuid().v4();
  int _at = 0;
  final _answered = <int, bool>{};
  int _workedShown = 1;
  int _hintsShown = 0;
  bool _recorded = false;
  int _xp = 0;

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
        _Kind.worked => _workedShown >= _l.worked.steps.length,
        _Kind.yourTurn => _answered.containsKey(_at),
        _Kind.practice || _Kind.mastery => _answered.containsKey(_at),
        _ => true,
      };

  void _continue() {
    if (!_canContinue || _at >= _steps.length - 1) return;
    setState(() {
      _at++;
      _workedShown = 1;
      _hintsShown = 0;
    });
    _bookmark();
    if (_step.kind == _Kind.results) _record();
  }

  void _record() {
    if (_recorded) return;
    _recorded = true;
    final practice = _correct(_Kind.practice);
    final mastery = _correct(_Kind.mastery);
    final progress = NorieProgression.instance;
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
      progress.addXp(_xp, claimKey: 'science-lesson:${_l.id}:$_attemptId');
    }
  }

  void _graded(bool correct) {
    if (_answered.containsKey(_at)) return;
    setState(() => _answered[_at] = correct);
    if (_step.kind == _Kind.practice || _step.kind == _Kind.mastery) {
      NorieProgression.instance.recordTopicAnswer(
          category: widget.category, topic: widget.unitTitle, correct: correct);
    }
  }

  String get _section => switch (_step.kind) {
        _Kind.hook || _Kind.goals => 'Start',
        _Kind.card => 'Learn ${_step.index + 1}/${_l.cards.length}',
        _Kind.worked => 'Worked example',
        _Kind.yourTurn => 'Your turn',
        _Kind.mistakes => 'Watch out',
        _Kind.recap => 'Recap',
        _Kind.practice => 'Practice ${_step.index + 1}/${_l.practice.length}',
        _Kind.mastery =>
          'Mastery check ${_step.index + 1}/${_l.mastery.length}',
        _Kind.results => 'Done',
      };

  @override
  Widget build(BuildContext context) {
    final a = widget.accent;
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
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: (_at + 1) / _steps.length,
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
                  Text(_section.toUpperCase(),
                      style: TextStyle(
                          color: a,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          letterSpacing: .8)),
                  const Spacer(),
                  Flexible(
                    child: Text(_l.title,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: NorieColors.textSecondary, fontSize: 12)),
                  ),
                ]),
              ),
              Expanded(
                child: SingleChildScrollView(
                  key: ValueKey('step:$_at'),
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                  child: _body(context),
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
                    child: const Text('Continue'),
                  ),
                ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    final a = widget.accent;
    switch (_step.kind) {
      case _Kind.hook:
        return _Panel(
            accent: a,
            icon: Icons.bolt_rounded,
            title: _l.title,
            children: [
              Text(_l.hook,
                  style: const TextStyle(
                      fontSize: 18, height: 1.45, fontWeight: FontWeight.w600)),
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
        return _Panel(
            accent: a,
            icon: Icons.lightbulb_rounded,
            title: card.title,
            children: [
              Text(card.body,
                  style: const TextStyle(fontSize: 16, height: 1.5)),
              if (card.visual != null) ...[
                const SizedBox(height: 16),
                ScienceVisual(card.visual!, accent: a),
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
              _ItemView(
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
            title: 'Recap',
            children: [
              Text(_l.recap,
                  style: const TextStyle(fontSize: 16, height: 1.55)),
              const SizedBox(height: 16),
              Text(
                  'Next: ${_l.practice.length} practice questions, then a ${_l.mastery.length}-question mastery check.',
                  style: const TextStyle(color: NorieColors.textSecondary)),
            ]);
      case _Kind.practice:
        return _ItemView(
            key: ValueKey('item:$_at'),
            item: _l.practice[_step.index],
            accent: a,
            seed: _l.id.hashCode + _at,
            onGraded: _graded);
      case _Kind.mastery:
        return _ItemView(
            key: ValueKey('item:$_at'),
            item: _l.mastery[_step.index],
            accent: a,
            seed: _l.id.hashCode + _at,
            onGraded: _graded);
      case _Kind.results:
        final practice = _correct(_Kind.practice);
        final mastery = _correct(_Kind.mastery);
        final mastered = ScienceLesson.isMastered(mastery, _l.mastery.length);
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Icon(
                  mastered
                      ? Icons.workspace_premium_rounded
                      : Icons.replay_circle_filled_rounded,
                  size: 72,
                  color: mastered ? const Color(0xFFFBBF24) : a),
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
              Row(children: [
                Expanded(
                    child: _Stat(
                        label: 'Practice',
                        value: '$practice/${_l.practice.length}',
                        accent: a)),
                const SizedBox(width: 10),
                Expanded(
                    child: _Stat(
                        label: 'Mastery',
                        value: '$mastery/${_l.mastery.length}',
                        accent: a)),
                const SizedBox(width: 10),
                Expanded(
                    child: _Stat(
                        label: 'XP',
                        value: '+$_xp',
                        accent: const Color(0xFFFBBF24))),
              ]),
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
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
              color: accent.withValues(alpha: .16),
              borderRadius: BorderRadius.circular(14)),
          child: Icon(icon, color: accent),
        ),
        const SizedBox(height: 12),
        Text(title,
            style: const TextStyle(
                fontSize: 24, fontWeight: FontWeight.w900, height: 1.15)),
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
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withValues(alpha: .3)),
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('$label $number',
              style: TextStyle(
                  color: accent, fontWeight: FontWeight.w900, fontSize: 12)),
          const SizedBox(width: 10),
          Expanded(
              child: Text(text,
                  style: const TextStyle(fontSize: 15, height: 1.4))),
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
class _ItemView extends StatefulWidget {
  const _ItemView(
      {super.key,
      required this.item,
      required this.accent,
      required this.seed,
      required this.onGraded});
  final PracticeItem item;
  final Color accent;
  final int seed;
  final ValueChanged<bool> onGraded;
  @override
  State<_ItemView> createState() => _ItemViewState();
}

class _ItemViewState extends State<_ItemView> {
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
                backgroundColor: _correct != null && i == item.correct
                    ? const Color(0xFF34D399).withValues(alpha: .2)
                    : _picked == i
                        ? const Color(0xFFFB7185).withValues(alpha: .2)
                        : null,
                side: BorderSide(
                  width: 1.6,
                  color: _correct != null && i == item.correct
                      ? const Color(0xFF34D399)
                      : _picked == i
                          ? const Color(0xFFFB7185)
                          : Colors.white.withValues(alpha: .16),
                ),
              ),
              child: Text(item.options[i],
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600)),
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
          child: Text(_note!, style: const TextStyle(color: Color(0xFFFBBF24))),
        ),
      if (_correct != null)
        Container(
          margin: const EdgeInsets.only(top: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color:
                (_correct! ? const Color(0xFF34D399) : const Color(0xFFFB7185))
                    .withValues(alpha: .12),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: _correct!
                    ? const Color(0xFF34D399)
                    : const Color(0xFFFB7185)),
          ),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(_correct! ? 'Correct!' : 'Not quite',
                style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: _correct!
                        ? const Color(0xFF34D399)
                        : const Color(0xFFFB7185))),
            if (_note != null) ...[const SizedBox(height: 4), Text(_note!)],
            const SizedBox(height: 4),
            Text(item.explanation, style: const TextStyle(height: 1.4)),
          ]),
        ),
    ]);
  }
}
