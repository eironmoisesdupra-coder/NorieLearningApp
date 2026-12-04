import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/product/norie_product_focus.dart';
import '../../../core/theme/norie_theme.dart';
import '../../../core/widgets/norie_fun.dart';

/// Optional first-use guidance; the complete guide remains in the help button.
class NorieWelcomeCard extends StatefulWidget {
  const NorieWelcomeCard({required this.onLearnTap, super.key});
  final VoidCallback onLearnTap;
  static const dismissedKey = 'norie.welcome.dismissed.v1';

  @override
  State<NorieWelcomeCard> createState() => _NorieWelcomeCardState();
}

class _NorieWelcomeCardState extends State<NorieWelcomeCard> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() =>
          _visible = !(prefs.getBool(NorieWelcomeCard.dismissedKey) ?? false));
    }
  }

  Future<void> _dismiss() async {
    setState(() => _visible = false);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(NorieWelcomeCard.dismissedKey, true);
  }

  static const _steps = NorieProductFocus.scienceOnly
      ? [
          (Icons.science_rounded, 'Pick a Science field'),
          (Icons.school_rounded, 'Choose Grade 11, Grade 12 or College'),
          (Icons.play_arrow_rounded, 'Start a lesson, then try its practice'),
        ]
      : [
          (Icons.menu_book_rounded, 'Choose a subject'),
          (Icons.school_rounded, 'Pick your grade'),
          (Icons.play_arrow_rounded, 'Open a lesson, then try its practice'),
        ];

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: NoriePopIn(
        child: NorieChunkyCard(
          accent: NorieColors.green,
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Expanded(
                  child: Text('Start in three steps',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w900))),
              IconButton(
                  onPressed: _dismiss,
                  tooltip: 'Dismiss welcome',
                  icon: const Icon(Icons.close)),
            ]),
            const SizedBox(height: 4),
            for (var i = 0; i < _steps.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8, right: 8),
                child: Row(children: [
                  Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: NorieColors.green,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: NorieMotion.shade(NorieColors.green),
                            offset: const Offset(0, 2)),
                      ],
                    ),
                    child: Text('${i + 1}',
                        style: const TextStyle(
                            color: NorieColors.background,
                            fontWeight: FontWeight.w900)),
                  ),
                  const SizedBox(width: 10),
                  Icon(_steps[i].$1, size: 18, color: NorieColors.green),
                  const SizedBox(width: 6),
                  Expanded(
                      child: Text(_steps[i].$2,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, height: 1.3))),
                ]),
              ),
            const SizedBox(height: 4),
            const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Text(
                  'Core lessons work offline and save your place automatically. Tap the ? button anytime for a full tour.',
                  style:
                      TextStyle(color: NorieColors.textSecondary, height: 1.4)),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
                onPressed: widget.onLearnTap,
                icon: const Icon(Icons.explore_outlined),
                label: const Text('Explore subjects')),
          ]),
        ),
      ),
    );
  }
}
