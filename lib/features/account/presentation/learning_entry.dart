import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/account/norie_account_service.dart';
import '../../../core/mascot/tutorial/norie_tutorial_models.dart';
import '../../../core/mascot/tutorial/norie_tutorial_overlay.dart';
import '../../../core/progression/norie_progression.dart';
import '../../onboarding/presentation/science_welcome.dart';
import '../../navigation/presentation/main_shell.dart';
import 'reset_password_screen.dart';

/// Cloud authentication is optional for bundled and locally saved learning.
/// Password recovery still takes precedence when opened from an email link.
class NorieLearningEntry extends StatefulWidget {
  const NorieLearningEntry({super.key});

  @override
  State<NorieLearningEntry> createState() => _EntryState();
}

class _EntryState extends State<NorieLearningEntry> {
  late final firstVisit = _firstVisit();
  bool entered = false;
  bool tour = false;

  Future<bool> _firstVisit() async {
    final prefs = await SharedPreferences.getInstance();
    final progress = NorieProgression.instance;
    return !progress.onboardingComplete &&
        progress.totalXp == 0 &&
        prefs.getBool('norie.onboardingComplete') != true &&
        (prefs.getString('norie.cloudOwnerUserId') ?? '').isEmpty &&
        !prefs.getKeys().any((key) =>
            key.startsWith('norie.tutorial.') &&
            key.endsWith('.complete') &&
            prefs.get(key) == true);
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: NorieAccountService.instance,
        builder: (context, _) => NorieAccountService.instance.isPasswordRecovery
            ? const ResetPasswordScreen()
            : FutureBuilder<bool>(
                future: firstVisit,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Scaffold(
                        body: Center(child: CircularProgressIndicator()));
                  }
                  if (!entered &&
                      snapshot.data == true &&
                      NorieAccountService.instance.user == null) {
                    return ScienceWelcome(
                        onEnter: (startTour) => setState(() {
                              entered = true;
                              tour = startTour;
                            }));
                  }
                  if (tour) {
                    return NorieTutorialEntry(
                        definition: NorieTutorialCatalog.complete,
                        child: const MainShell());
                  }
                  return const MainShell();
                }),
      );
}
