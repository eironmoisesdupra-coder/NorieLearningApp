import 'package:flutter/material.dart';
import '../../../core/audio/norie_audio_manager.dart';

import '../../../core/mascot/norie_app_context.dart';
import '../../../core/mascot/norie_mascot_scope.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_fun.dart';
import '../../challenge/presentation/challenge_screen.dart';
import '../../home/presentation/home_screen.dart';
import '../../learning/presentation/learn_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../progress/presentation/progress_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    this.initialIndex = 0,
  });

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index;
  bool _reportedInitialContext = false;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, 4).toInt();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_reportedInitialContext) return;
    _reportedInitialContext = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _reportContext(_index);
    });
  }

  void _selectTab(int index) {
    final safeIndex = index.clamp(0, 4).toInt();
    if (_index == safeIndex) return;
    NorieAudioManager.instance.playUiSelect();
    setState(() => _index = safeIndex);
    _reportContext(safeIndex);
  }

  void _reportContext(int index) {
    final scope = NorieMascotScope.maybeOf(context);
    if (scope == null) return;
    scope.setContext(_contextForTab(index));
  }

  NorieContextSnapshot _contextForTab(int index) {
    return switch (index) {
      0 => const NorieContextSnapshot(
          area: NorieAppArea.home,
          title: 'Home',
        ),
      1 => const NorieContextSnapshot(
          area: NorieAppArea.learn,
          title: 'Learn',
        ),
      2 => const NorieContextSnapshot(
          area: NorieAppArea.challenge,
          title: 'Challenge',
        ),
      3 => const NorieContextSnapshot(
          area: NorieAppArea.progress,
          title: 'Progress',
        ),
      4 => const NorieContextSnapshot(
          area: NorieAppArea.profile,
          title: 'Profile',
        ),
      _ => const NorieContextSnapshot(area: NorieAppArea.unknown),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: [
          for (final (index, screen) in <Widget>[
            HomeScreen(embedded: true, onTabSelected: _selectTab),
            LearnScreen(embedded: true, onTabSelected: _selectTab),
            ChallengeScreen(onTabSelected: _selectTab),
            ProgressScreen(embedded: true, onTabSelected: _selectTab),
            ProfileScreen(embedded: true, onTabSelected: _selectTab),
          ].indexed)
            TickerMode(
                enabled: _index == index,
                child: AnimatedSlide(
                  duration: _index == index && !NorieMotion.reduced(context)
                      ? const Duration(milliseconds: 200)
                      : Duration.zero,
                  curve: Curves.easeOutCubic,
                  offset: _index == index || NorieMotion.reduced(context)
                      ? Offset.zero
                      : const Offset(0, .008),
                  child: screen,
                )),
        ],
      ),
      bottomNavigationBar: _NorieDock(
        selectedIndex: _index,
        onSelected: _selectTab,
      ),
    );
  }
}

class _NorieDock extends StatelessWidget {
  const _NorieDock({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    (Icons.home_rounded, 'Home', NorieColors.cyan),
    (Icons.auto_stories_rounded, 'Learn', Color(0xFF66E6BA)),
    (Icons.emoji_events_rounded, 'Challenge', Color(0xFFFFCA58)),
    (Icons.insights_rounded, 'Progress', Color(0xFFFF9082)),
    (Icons.account_circle_rounded, 'Profile', Color(0xFFC6A6FF)),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Container(
            height: MediaQuery.textScalerOf(context).scale(10) > 12 ? 80 : 70,
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: const Color(0xF20D1730),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: .08),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .28),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
                BoxShadow(
                  color: NorieColors.primary.withValues(alpha: .08),
                  blurRadius: 25,
                ),
              ],
            ),
            child: Row(
              children: [
                for (var index = 0; index < _items.length; index++)
                  Expanded(
                    flex: index == 2
                        ? 13
                        : index == 3
                            ? 11
                            : 10,
                    child: _DockItem(
                      icon: _items[index].$1,
                      label: _items[index].$2,
                      accent: _items[index].$3,
                      selected: selectedIndex == index,
                      onTap: () => onSelected(index),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  const _DockItem({
    required this.icon,
    required this.accent,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final Color accent;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduced = NorieMotion.reduced(context);
    final duration =
        reduced ? Duration.zero : const Duration(milliseconds: 180);
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          highlightColor: accent.withValues(alpha: .22),
          splashColor: accent.withValues(alpha: .28),
          focusColor: Colors.white.withValues(alpha: .24),
          borderRadius: BorderRadius.circular(18),
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: accent.withValues(alpha: selected ? .14 : 0),
              border: Border.all(color: selected ? accent : Colors.transparent),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: duration,
                  curve: Curves.easeOutCubic,
                  width: selected ? 40 : 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: selected ? accent : Colors.transparent,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(icon,
                      size: 21,
                      color: selected
                          ? NorieColors.background
                          : NorieColors.textSecondary),
                ),
                const SizedBox(height: 3),
                Flexible(
                    child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 0,
                            fontWeight:
                                selected ? FontWeight.w900 : FontWeight.w700,
                            color: selected
                                ? NorieColors.textPrimary
                                : NorieColors.textSecondary,
                          ),
                        ))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
