import 'package:flutter/material.dart';

import '../../../core/account/curriculum_session_guard.dart';
import '../../../core/mascot/norie2d/norie_2d.dart';
import '../../learning/presentation/learn_continue_card.dart';
import '../../study/data/norie_study_service.dart';
import '../data/science_tutor.dart';
import '../domain/science_coach.dart';
import '../domain/science_lesson.dart';
import 'science_assessment.dart';

class ScienceCoachScreen extends StatefulWidget {
  const ScienceCoachScreen(this.lesson,
      {super.key, this.card, this.plan, this.askOnline});
  final Future<String> Function(String, List<String>)? askOnline;
  final ScienceLesson lesson;
  final LearnCard? card;
  final SciencePlan? plan;

  @override
  State<ScienceCoachScreen> createState() => _ScienceCoachScreenState();
}

class _ScienceCoachScreenState extends State<ScienceCoachScreen>
    with CurriculumSessionGuard {
  late final coach = ScienceCoach(widget.lesson);
  late final missed = widget.plan?.focusMistakes.firstOrNull;
  late LearnCard? evidence = widget.card ??
      (missed == null ? null : coach.match(missed!.item.prompt)) ??
      widget.lesson.cards.first;
  int hints = 0;
  int steps = 0;
  final questionField = TextEditingController();
  bool busy = false;
  String? status;

  @override
  void dispose() {
    questionField.dispose();
    super.dispose();
  }

  Future<void> _online() async {
    final question = questionField.text.trim();
    if (busy || !curriculumSessionCurrent) return;
    if (question.length < 2) {
      setState(() => status = 'Enter a science question first.');
      return;
    }
    final approved = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
              scrollable: true,
              title: const Text('Ask online?'),
              content: const Text(
                  'Send your question and the lesson reading cards to Norie and its AI provider. Leave out personal details. Requires sign-in and uses one Ask Norie credit. AI can choose the wrong passage.'),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(dialog, false),
                    child: const Text('Stay offline')),
                FilledButton(
                    onPressed: () => Navigator.pop(dialog, true),
                    child: const Text('Send once'))
              ],
            ));
    if (!mounted || !curriculumSessionCurrent || approved != true) return;
    setState(() {
      busy = true;
      status = null;
    });
    try {
      final ask =
          widget.askOnline ?? NorieStudyService.instance.askScienceLesson;
      final reply = await ask(
          question, widget.lesson.cards.map((card) => card.body).toList());
      if (!mounted || !curriculumSessionCurrent) return;
      final match = coach.verify(reply);
      setState(() {
        evidence = match?.card;
        status = match == null
            ? 'No supporting passage found.'
            : 'AI selection · Check against the full card below.\n${match.quote}';
      });
    } catch (_) {
      if (!mounted || !curriculumSessionCurrent) return;
      setState(() {
        evidence = coach.match(question);
        status = 'Online answer unavailable. Showing offline results.';
      });
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  void _ask(String question) {
    if (!curriculumSessionCurrent || question.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() {
      status = null;
      evidence = coach.match(question);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!curriculumSessionCurrent) return changedCurriculumSession;
    final lesson = widget.lesson;
    final guided = lesson.yourTurn;
    final example = lesson.worked;
    final heading = Theme.of(context).textTheme.titleMedium;
    return Scaffold(
      appBar: AppBar(title: const Text('Ask Norie')),
      body: SafeArea(
          child: Center(
              child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: ListView(padding: const EdgeInsets.all(16), children: [
          Row(children: [
            const Norie2D(action: Norie2DAction.point, size: 60),
            Expanded(child: Text(lesson.title, style: heading)),
          ]),
          const Text(
              'Search stays on this device unless you choose to send a question online.'),
          if (missed case final problem?) ...[
            const Divider(),
            Text('Let’s revisit a question you missed', style: heading),
            Text(problem.item.prompt),
            ExpansionTile(
                title: const Text('Review the reasoning'),
                children: [Text(problem.item.explanation)]),
          ],
          const SizedBox(height: 12),
          TextField(
              controller: questionField,
              enabled: !busy,
              maxLength: 240,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                  labelText: 'Ask about this lesson',
                  suffixIcon: IconButton(
                      tooltip: 'Search offline',
                      icon: const Icon(Icons.search),
                      onPressed: busy ? null : () => _ask(questionField.text))),
              onSubmitted: _ask),
          OutlinedButton.icon(
              onPressed: busy ? null : _online,
              icon: const Icon(Icons.cloud_outlined),
              label: Text(busy ? 'Finding a passage…' : 'Ask AI online')),
          Semantics(
              liveRegion: true,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (status case final message?) Text(message),
                    if (evidence case final source?) ...[
                      Text(source.title, style: heading),
                      Text(source.body),
                      if (source.quickCheck case final check?)
                        ExpansionTile(
                            title: Text(check.question),
                            children: [Text(check.answer)]),
                    ] else
                      const Text(
                          'I couldn’t find a close match. Choose a topic below or ask your teacher.'),
                  ])),
          Wrap(spacing: 6, children: [
            for (final card in lesson.cards)
              ActionChip(
                  label: Text(card.title, softWrap: true),
                  onPressed: busy
                      ? null
                      : () => setState(() {
                            status = null;
                            evidence = card;
                          }))
          ]),
          const Divider(),
          Text('Try it with Norie', style: heading),
          Text(guided.item.prompt),
          for (final hint in guided.hints.take(hints)) Text(hint),
          if (hints < guided.hints.length)
            OutlinedButton(
                onPressed: () => setState(() => hints++),
                child: const Text('Next hint'))
          else
            ExpansionTile(
                title: const Text('Check my reasoning'),
                children: [Text(guided.item.explanation)]),
          const Divider(),
          Text('Worked example', style: heading),
          Text(example.problem),
          for (final (index, step) in example.steps.take(steps).indexed)
            Text('${index + 1}. $step'),
          if (steps < example.steps.length)
            OutlinedButton(
                onPressed: () => setState(() => steps++),
                child: const Text('Next step'))
          else
            Text(example.answer, style: heading),
          ExpansionTile(title: const Text('Common mistakes'), children: [
            for (final mistake in lesson.mistakes)
              ListTile(
                  title: Text(mistake.wrong), subtitle: Text(mistake.right)),
          ]),
          if (widget.plan case final plan?) ...[
            if (plan.foundation case final foundation?)
              ListTile(
                  title: Text('Foundation: ${foundation.lesson.title}'),
                  onTap: () => openScienceLesson(context, foundation)),
            FilledButton(
                onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                        builder: (_) => ScienceAssessment.adaptive(
                            SciencePlan.current(plan.field, plan.grade)))),
                child: const Text('Try adaptive practice')),
          ],
        ]),
      ))),
    );
  }
}
