import 'package:flutter/material.dart';

import '../../../core/account/curriculum_session_guard.dart';
import '../../../core/audio/norie_audio_manager.dart';
import '../../../core/sync/norie_economy_store.dart';
import '../../../core/widgets/weekly_dungeon.dart';
import '../../science/data/science_review.dart';
import '../../science/data/science_tutor.dart';
import '../../science/presentation/science_assessment.dart';

class WeeklyChallengeScreen extends StatefulWidget {
  const WeeklyChallengeScreen({super.key});

  @override
  State<WeeklyChallengeScreen> createState() => _WeeklyChallengeScreenState();
}

class _WeeklyChallengeScreenState extends State<WeeklyChallengeScreen>
    with CurriculumSessionGuard {
  bool? _intro;
  bool _playing = false;
  late final Object _soundtrack;

  @override
  void initState() {
    super.initState();
    _soundtrack = NorieAudioManager.instance.enterContext(NorieAudioContext.vault);
  }

  @override
  void dispose() {
    NorieAudioManager.instance.leaveContext(_soundtrack);
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _intro ??= !MediaQuery.disableAnimationsOf(context);
  }

  void _replay() {
    if (_playing || !curriculumSessionCurrent) return;
    NorieAudioManager.instance.playUiTap();
    setState(() => _intro = true);
  }

  Future<void> _start() async {
    if (_playing ||
        !curriculumSessionCurrent ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    _playing = true;
    final round = WeeklyScienceRound(DateTime.now());
    final reduced = MediaQuery.disableAnimationsOf(context);
    await Navigator.of(context).push(PageRouteBuilder<void>(
        transitionDuration: Duration.zero,
        pageBuilder: (_, animation, secondary) {
          final quiz = ScienceAssessment.weekly(round);
          return reduced
              ? quiz
              : VaultSequence(scene: VaultScene.fire, child: quiz);
        }));
    if (mounted) {
      setState(() {
        _intro = false;
        _playing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!curriculumSessionCurrent) return changedCurriculumSession;
    final intro = _intro == true;
    final scene = intro
        ? Scaffold(
            key: const ValueKey('vault-intro'),
            body: _VaultCutscene(onFinish: () => setState(() => _intro = false)))
        : _lobby();
    if (MediaQuery.disableAnimationsOf(context)) return scene;
    return ColoredBox(
      color: const Color(0xff100b20),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 850),
        switchInCurve: const Interval(.36, 1, curve: Curves.easeOutCubic),
        switchOutCurve: const Interval(.64, 1, curve: Curves.easeInOut),
        transitionBuilder: _transition,
        child: scene,
      ),
    );
  }

  static Widget _transition(Widget child, Animation<double> opacity) {
    return AnimatedBuilder(
      animation: opacity,
      child: FadeTransition(
        opacity: opacity,
        child: ScaleTransition(
          scale: Tween(begin: 1.035, end: 1.0).animate(opacity),
          alignment: const Alignment(0, -.45),
          child: child,
        ),
      ),
      builder: (context, scene) {
        final blocked = !opacity.isCompleted;
        return IgnorePointer(
          ignoring: blocked,
          child: ExcludeFocus(
            excluding: blocked,
            child: ExcludeSemantics(excluding: blocked, child: scene!),
          ),
        );
      },
    );
  }

  Widget _lobby() {
    final key = WeeklyScienceRound.keyFor(DateTime.now());
    final last = ScienceReview.instance.latest(key);
    final claimed = NorieEconomyStore.instance.hasClaim(key);
    return Scaffold(
      appBar: AppBar(title: const Text('Weekly Challenge'), actions: [
        IconButton(
            tooltip: 'Play cutscene',
            onPressed: _replay,
            icon: const Icon(Icons.replay_rounded))
      ]),
      body: DungeonWall(
          child: SafeArea(
              child: Center(
                  child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 510),
        child: ListView(
            padding: const EdgeInsets.fromLTRB(32, 36, 32, 32),
            children: [
              const FittedBox(
                  fit: BoxFit.scaleDown,
                  child: DungeonDragon(size: 226, wings: true)),
              const SizedBox(height: 12),
              const Text('Vesper’s Vault',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.w900)),
              const Text('WEEKLY BOSS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: dungeonViolet, fontWeight: FontWeight.w900)),
              const SizedBox(height: 18),
              Text(
                  claimed
                      ? 'Reward claimed · Resets Monday'
                      : '+500 XP · +100 credits',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: dungeonGold,
                      fontSize: 18,
                      fontWeight: FontWeight.w900)),
              if (!claimed)
                const Text('First completion each week',
                    textAlign: TextAlign.center),
              if (last != null)
                Text(
                    'Last: ${last.correct}/20 · ${WeeklyScienceRound.medal(last.correct)}',
                    textAlign: TextAlign.center),
              const SizedBox(height: 14),
              FilledButton.icon(
                  style: FilledButton.styleFrom(
                      backgroundColor: dungeonViolet,
                      foregroundColor: const Color(0xff1a0e31),
                      minimumSize: const Size(0, 52)),
                  onPressed: _start,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(claimed ? 'Play again' : 'Enter dungeon')),
              const SizedBox(height: 18),
              const Text('20 questions from both grades',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const Text(
                  '3 each from Chemistry, Physics, Biology and Earth & Space. 4 Anatomy questions and 4 mock exam problems.',
                  style: TextStyle(height: 1.45)),
              const Divider(height: 28),
              const Text('Bronze: 10 · Silver: 15 · Gold: 20',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: dungeonGold)),
            ]),
      )))),
    );
  }
}

class _VaultCutscene extends StatefulWidget {
  const _VaultCutscene({required this.onFinish});
  final VoidCallback onFinish;

  @override
  State<_VaultCutscene> createState() => _VaultCutsceneState();
}

class _VaultCutsceneState extends State<_VaultCutscene>
    with SingleTickerProviderStateMixin {
  late final _timeline = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
    animationBehavior: AnimationBehavior.preserve,
  );
  bool? _reduced;

  @override
  void initState() {
    super.initState();
    NorieAudioManager.instance.playVault(VaultCue.gate);
    _timeline.addListener(_soundBeats);
    _timeline.forward().then((_) {
      if (mounted) widget.onFinish();
    });
  }

  double _previousPhase = 0;

  void _soundBeats() {
    final phase = _timeline.value;
    if (phase >= .425 && _previousPhase < .425 && phase < .58) {
      NorieAudioManager.instance.playVault(VaultCue.roar);
    } else if (phase >= .25 && _previousPhase < .25 && phase < .375) {
      NorieAudioManager.instance.playVault(VaultCue.gate);
    }
    _previousPhase = phase;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduced = MediaQuery.disableAnimationsOf(context);
    if (_reduced == false && reduced) {
                      NorieAudioManager.instance.stopVaultEffects();
                      _timeline.stop(canceled: false);
    }
    _reduced = reduced;
  }

  @override
  void dispose() {
    _timeline.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _timeline,
      builder: (context, _) => _scene(_timeline.value),
    );
  }

  Widget _scene(double phase) {
    final seconds = phase * 12;
    final dialogue = switch (seconds) {
      < 1.5 => 'A low rumble echoes through the vault.',
      < 3 => 'Twenty seals hold the doors shut.',
      < 4.5 => 'The stone doors slide apart.',
      < 6 => 'Two amber eyes open in the dark.',
      < 8 => 'The keeper spreads his wings.',
      < 10 => '“I am Vesper. I guard this vault.”',
      _ => '“Twenty seals. Twenty questions. Can you open my vault?”',
    };
    return DungeonWall(
      phase: phase,
      child: SafeArea(
        child: Column(children: [
          SizedBox(
              height: 56,
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {
                    NorieAudioManager.instance.skipVaultScene();
                    _timeline.stop(canceled: false);
                  },
                  icon: const Icon(Icons.skip_next_rounded),
                  label: const Text('Skip intro'),
                ),
              )),
          Expanded(
              child: Center(
                  child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
                width: 456,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(
                      phase < .65
                          ? 'THE VAULT OPENS'
                          : 'KEEPER OF THE 20 SEALS',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: dungeonGold,
                          fontSize: 22,
                          fontWeight: FontWeight.w900)),
                  const SizedBox(height: 32),
                  DungeonDragon(size: 246, wings: true, phase: phase),
                  const SizedBox(height: 26),
                  Opacity(
                      opacity: ((phase - .65) * 12).clamp(0.0, 1.0),
                      child: const Text('Vesper',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.w900))),
                ])),
          ))),
          Container(
            width: double.infinity,
            color: const Color(0xee0e0b1a),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(children: [
              Semantics(
                  liveRegion: true,
                  child: Text(
                    dialogue,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 18, height: 1.3),
                  )),
              const SizedBox(height: 12),
              SizedBox(
                  width: 340,
                  height: 24,
                  child: seconds < 10
                      ? null
                      : VaultSeals(
                          value: ((seconds - 10) * 10).clamp(0.0, 20.0),
                          total: 20)),
              SizedBox(
                  height: 52,
                  child: Center(
                      child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 340),
                          child: LinearProgressIndicator(
                              value: phase,
                              color: dungeonViolet,
                              backgroundColor: const Color(0xff332947))))),
            ]),
          ),
        ]),
      ),
    );
  }
}
