import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../../core/account/norie_account_service.dart';
import '../../../core/audio/norie_audio_manager.dart';
import '../../../core/quiz/quiz_result_summary.dart';
import '../../../core/quiz/norie_quiz_outro.dart';
import '../../../core/progression/norie_progression.dart';
import '../../../core/theme/norie_theme.dart';
import '../domain/anatomy_atlas_catalog.dart';
import '../domain/anatomy_atlas_quiz_policy.dart';
import '../domain/anatomy_models.dart';
import '../domain/anatomy_hint_library.dart';
import 'anatomy_atlas_hint_panel.dart';
import 'anatomy_atlas_controller.dart';
import 'anatomy_atlas_model_view.dart';
import '../domain/anatomy_system_clues.dart';
import 'anatomy_quiz_fun.dart';

class AnatomyAtlasQuizScreen extends StatefulWidget {
  const AnatomyAtlasQuizScreen(
      {required this.catalog,
      required this.reference,
      required this.systems,
      this.hints,
      this.requestedCount = AtlasQuizSession.questionCount,
      this.difficulty = AtlasQuizDifficulty.standard,
      this.kinds = const {AtlasQuestionKind.identify},
      super.key});
  final AnatomyAtlasCatalog catalog;
  // Only trusted application configuration may provide this library.
  // No authored drafts or approval registry are loaded in this release.
  final AnatomyHintLibrary? hints;
  final String reference;
  final Set<String> systems;
  final int requestedCount;
  final AtlasQuizDifficulty difficulty;
  final Set<AtlasQuestionKind> kinds;
  @override
  State<AnatomyAtlasQuizScreen> createState() => _AnatomyAtlasQuizScreenState();
}

class _AnatomyAtlasQuizScreenState extends State<AnatomyAtlasQuizScreen> {
  final _controller = AnatomyAtlasController();
  final _questionScroll = ScrollController();
  late final AtlasQuizSession _quiz;
  late final bool Function() _stillCurrent;
  String? _choice;
  bool _modelReady = false;
  bool _revealing = false;
  AnatomyHintResult? _assistance(AtlasQuizQuestion question) {
    if (!_modelReady || question.kind != AtlasQuestionKind.identify) {
      return null;
    }
    final library = widget.hints;
    final part = widget.catalog.hintGeometry?.parts[question.target.id];
    if (library == null ||
        part == null ||
        part.identity.reference != question.target.reference ||
        part.identity.assetId != question.target.asset ||
        part.canonicalName != question.answer ||
        !part.systems.containsAll(question.target.systems) ||
        !question.target.systems.containsAll(part.systems)) {
      return null;
    }
    return library.lookupQuestion(
      displayed: part.identity,
      selectedPartId: question.target.id,
      questionStructureId: question.target.id,
      correctAnswer: question.answer,
    );
  }

  /// Hint reveals the answer: free for guests, 5 Norie Credits when signed in.
  /// A revealed item scores no point.
  Future<void> _reveal() async {
    if (_revealing ||
        !_stillCurrent() ||
        _quiz.finished ||
        _quiz.checked ||
        _quiz.revealed ||
        !_modelReady) {
      return;
    }
    _revealing = true;
    try {
      final progress = NorieProgression.instance;
      final balance = progress.credits;
      final outcome = AtlasHint.charge(
          signedIn: NorieAccountService.instance.isSignedIn,
          spend: progress.spendCredits);
      if (outcome == AtlasHintOutcome.insufficient) {
        NorieAudioManager.instance.playWrong();
        await showNotEnoughCredits(context,
            balance: balance,
            cost: AtlasHint.cost,
            syncIssue: balance >= AtlasHint.cost);
        return;
      }
      if (!mounted || !_quiz.reveal()) return;
      NorieAudioManager.instance.playQuizSelect();
      setState(() => _choice = _quiz.current.answer);
    } finally {
      _revealing = false;
    }
  }

  bool _outroShown = false;
  final _attemptId = const Uuid().v4();
  final _answers = <QuizAnswerRecord>[];
  late final Object _audioContext;
  @override
  void initState() {
    super.initState();
    _stillCurrent = NorieAccountService.instance.captureLearnerGuard();
    _quiz = AtlasQuizSession.generate(
        widget.catalog, widget.reference, widget.systems,
        requestedCount: widget.requestedCount,
        difficulty: widget.difficulty,
        kinds: widget.kinds,
        stillCurrent: _stillCurrent);
    NorieAccountService.instance.addListener(_learnerChanged);
    _audioContext =
        NorieAudioManager.instance.enterContext(NorieAudioContext.quiz);
  }

  @override
  void dispose() {
    NorieAccountService.instance.removeListener(_learnerChanged);
    NorieAudioManager.instance.leaveContext(_audioContext);
    _controller.dispose();
    _questionScroll.dispose();
    super.dispose();
  }

  void _learnerChanged() {
    if (mounted && !_stillCurrent()) setState(() {});
  }

  void _check() {
    if (!_stillCurrent() || _choice == null || !_modelReady) return;
    final correct = _quiz.answer(_choice!);
    if (correct == null) return;
    final target = _quiz.current.target;
    final system = AnatomyCatalog.systems
        .where((s) => target.systems.contains(s.id.name))
        .firstOrNull;
    final topic = system?.label ?? 'Atlas structures';
    _answers.add(QuizAnswerRecord(
        questionId: target.id,
        prompt: _quiz.current.prompt,
        response: _choice!,
        correctAnswer: _quiz.current.answer,
        explanation: _quiz.current.explanation,
        correct: correct,
        conceptId: system?.id.name ?? target.systems.first,
        conceptLabel: topic));
    if (correct) {
      NorieAudioManager.instance.playCorrect();
    } else {
      NorieAudioManager.instance.playWrong();
    }
    NorieProgression.instance
        .recordTopicAnswer(category: 'Anatomy', topic: topic, correct: correct);
    setState(() {});
  }

  Future<void> _next() async {
    if (!_stillCurrent()) return;
    if (!_quiz.next()) return;
    final reward = _quiz.takeReward();
    if (reward != null) {
      NorieProgression.instance
          .addXp(reward, claimKey: 'anatomy-atlas:$_attemptId');
    }
    setState(() {
      _choice = null;
      _modelReady = false;
    });
    if (_questionScroll.hasClients) _questionScroll.jumpTo(0);
    if (_quiz.finished && !_outroShown) {
      _outroShown = true;
      final legacyMode = widget.difficulty == AtlasQuizDifficulty.standard &&
          widget.kinds.length == 1 &&
          widget.kinds.contains(AtlasQuestionKind.identify);
      final action = await NorieQuizOutro.show(context,
          stillCurrent: _stillCurrent,
          summary: QuizResultSummary(
              attemptId: _attemptId,
              historyKey: quizHistoryKey(
                  legacyMode
                      ? 'atlas:${widget.reference}'
                      : 'atlas:${widget.reference}:${widget.difficulty.name}:'
                          '${(widget.kinds.map((kind) => kind.name).toList()..sort()).join(",")}',
                  _quiz.questions.map((q) => q.target.id)),
              title: 'Anatomy Atlas',
              correctCount: _quiz.score,
              totalCount: _quiz.questions.length,
              xpEarned: reward ?? 0,
              answers: _answers), reviewVisualBuilder: (_, answer) {
        final target = widget.catalog.structures
            .firstWhere((structure) => structure.id == answer.questionId);
        return _AtlasReviewModel(target: target, reference: target.reference);
      });
      if (!mounted || !_stillCurrent()) return;
      if (action == QuizOutroAction.retry) {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute<void>(
                builder: (_) => AnatomyAtlasQuizScreen(
                    catalog: widget.catalog,
                    hints: widget.hints,
                    reference: widget.reference,
                    systems: widget.systems,
                    requestedCount: widget.requestedCount,
                    difficulty: widget.difficulty,
                    kinds: widget.kinds)));
      } else {
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_stillCurrent()) {
      return Scaffold(
        appBar: AppBar(title: const Text('Atlas quiz')),
        body: ListView(padding: const EdgeInsets.all(24), children: [
          const Text(
              'The learner changed during this quiz. Start a new quiz for the current learner.'),
          const SizedBox(height: 16),
          FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Anatomy Lab')),
        ]),
      );
    }
    if (_quiz.finished) {
      return Scaffold(
          appBar: AppBar(title: const Text('Atlas quiz complete')),
          body: Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.workspace_premium,
                color: NorieColors.cyan, size: 64),
            Text('${_quiz.score} / ${_quiz.questions.length}',
                style:
                    const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            Text('+${_quiz.score * 10} XP'),
            const SizedBox(height: 20),
            FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to Anatomy Lab')),
          ])));
    }
    final question = _quiz.current;
    final questionIndex = _quiz.index;
    final audio = NorieAudioManager.instance;
    final identify = question.kind == AtlasQuestionKind.identify;
    final signedIn = NorieAccountService.instance.isSignedIn;
    final checked = _quiz.checked;
    final revealed = _quiz.revealed;
    QuizOptionState stateOf(String option) {
      if (checked) {
        if (option == question.answer) {
          return revealed ? QuizOptionState.revealed : QuizOptionState.correct;
        }
        return option == _choice ? QuizOptionState.wrong : QuizOptionState.idle;
      }
      if (revealed && option == question.answer) {
        return QuizOptionState.revealed;
      }
      return option == _choice ? QuizOptionState.chosen : QuizOptionState.idle;
    }

    final feedback = !checked
        ? null
        : revealed
            ? (
                'Revealed: ${question.answer}',
                'No point this time. You\'ve got the next one!',
                QuizFun.sun
              )
            : _choice == question.answer
                ? (
                    'Correct: ${question.answer}',
                    'Nice spotting! +10 XP',
                    QuizFun.mint
                  )
                : (
                    'Answer: ${question.answer}',
                    'So close. Remember the glow for next time!',
                    QuizFun.coral
                  );
    return Scaffold(
        backgroundColor: const Color(0xFF0B1433),
        appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Text(
                '${identify ? 'Identify' : 'System'} · ${_quiz.index + 1}/${_quiz.questions.length}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w900)),
            actions: [
              IconButton(
                  tooltip: 'Recenter structure',
                  icon: const Icon(Icons.center_focus_strong),
                  onPressed: !_modelReady
                      ? null
                      : () => _controller
                          .send('focus', {'id': question.target.id})),
              ListenableBuilder(
                  listenable: audio,
                  builder: (context, _) => IconButton(
                      tooltip: audio.musicEnabled ? 'Mute music' : 'Play music',
                      icon: Icon(audio.musicEnabled
                          ? Icons.music_note
                          : Icons.music_off),
                      onPressed: () async {
                        await audio.unlock();
                        await audio.setMusicEnabled(!audio.musicEnabled);
                      })),
            ]),
        body: SafeArea(
            child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: QuizBubbleProgress(
                index: _quiz.index,
                total: _quiz.questions.length,
                score: _quiz.score),
          ),
          Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E1C3F),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                        color: QuizFun.sky.withValues(alpha: .55), width: 2),
                    boxShadow: [
                      BoxShadow(
                          color: QuizFun.sky.withValues(alpha: .28),
                          offset: const Offset(0, 5)),
                    ],
                  ),
                  child: Stack(children: [
                    Positioned.fill(
                      child: AnatomyAtlasModelView(
                          controller: _controller,
                          reference: question.target.reference,
                          systems: question.target.systems,
                          target: question.target.id,
                          onLoaded: (ready) {
                            if (mounted &&
                                _stillCurrent() &&
                                _quiz.index == questionIndex &&
                                _modelReady != ready) {
                              setState(() => _modelReady = ready);
                            }
                          },
                          quiz: true),
                    ),
                    if (identify)
                      Positioned(
                        left: 10,
                        top: 10,
                        child: IgnorePointer(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                                color: QuizFun.sun,
                                borderRadius: BorderRadius.circular(99)),
                            child: const Text('Spot the glowing part',
                                style: TextStyle(
                                    color: QuizFun.ink,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900)),
                          ),
                        ),
                      ),
                  ]),
                ),
              )),
          Expanded(
              flex: 6,
              child: SingleChildScrollView(
                  controller: _questionScroll,
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        QuizClueBubble(
                          key: ValueKey('clue:${_quiz.index}'),
                          prompt: question.prompt,
                          clue: AnatomySystemClue.forQuestion(question),
                        ),
                        if (widget.hints != null) ...[
                          const SizedBox(height: 10),
                          KeyedSubtree(
                              key: const ValueKey('atlas-quiz-hint'),
                              child: AnatomyAtlasHintPanel(
                                key: ValueKey(
                                    'hint:${_quiz.index}:${question.target.id}'),
                                assistance: _assistance(question),
                                showSourceAfterAnswer: checked,
                                generalGuidance: question.hint,
                                stillCurrent: _stillCurrent,
                                offerDetailed: false,
                              )),
                        ],
                        const SizedBox(height: 12),
                        for (var i = 0; i < question.options.length; i++)
                          Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: QuizOptionButton(
                                index: i,
                                label: question.options[i],
                                state: stateOf(question.options[i]),
                                onPressed: checked || !_modelReady || revealed
                                    ? null
                                    : () {
                                        NorieAudioManager.instance
                                            .playQuizSelect();
                                        setState(() =>
                                            _choice = question.options[i]);
                                      },
                              )),
                        if (feedback != null)
                          Container(
                            margin: const EdgeInsets.only(bottom: 10, top: 2),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: feedback.$3.withValues(alpha: .16),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: feedback.$3, width: 2),
                            ),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(feedback.$1,
                                      style: TextStyle(
                                          color: feedback.$3,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 15)),
                                  const SizedBox(height: 2),
                                  Text(feedback.$2),
                                  if (!identify) ...[
                                    const SizedBox(height: 6),
                                    Text(question.explanation,
                                        style: const TextStyle(
                                            color: NorieColors.textSecondary,
                                            fontSize: 12)),
                                  ],
                                ]),
                          ),
                        Row(children: [
                          Flexible(
                              child: QuizHintPill(
                            signedIn: signedIn,
                            cost: AtlasHint.cost,
                            onPressed: checked || revealed || !_modelReady
                                ? null
                                : _reveal,
                          )),
                        ]),
                        const SizedBox(height: 12),
                        FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor:
                                  checked ? QuizFun.mint : QuizFun.grape,
                              foregroundColor:
                                  checked ? QuizFun.ink : Colors.white,
                              minimumSize: const Size.fromHeight(54),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18)),
                              textStyle: const TextStyle(
                                  fontWeight: FontWeight.w900, fontSize: 16),
                            ),
                            onPressed: checked
                                ? _next
                                : _choice == null || !_modelReady
                                    ? null
                                    : _check,
                            child: Text(checked
                                ? (_quiz.index + 1 == _quiz.questions.length
                                    ? 'Finish quiz'
                                    : 'Next structure')
                                : 'Check answer')),
                      ]))),
        ])));
  }
}

class _AtlasReviewModel extends StatefulWidget {
  const _AtlasReviewModel({required this.target, required this.reference});
  final AtlasStructure target;
  final String reference;
  @override
  State<_AtlasReviewModel> createState() => _AtlasReviewModelState();
}

class _AtlasReviewModelState extends State<_AtlasReviewModel> {
  final _controller = AnatomyAtlasController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
      height: 220,
      child: AnatomyAtlasModelView(
          controller: _controller,
          reference: widget.reference,
          systems: widget.target.systems,
          target: widget.target.id,
          quiz: true));
}
