import 'dart:async';

import 'package:flutter/material.dart';
import '../core/audio/norie_audio_navigation.dart';
import '../core/diagnostics/norie_diagnostics.dart';

import '../core/audio/norie_audio_host.dart';
import '../core/mascot/help/norie_help_models.dart';
import '../core/mascot/norie_mascot_host.dart';
import '../core/theme/norie_theme.dart';
import '../features/accessibility/presentation/norie_accessibility_scope.dart';
import '../features/learning/presentation/anatomy_lab_placeholder_screen.dart';
import '../features/navigation/presentation/main_shell.dart';
import '../features/navigation/presentation/norie_tutorial_navigation.dart';
import '../features/onboarding/presentation/onboarding_flow.dart';
import '../features/study/presentation/study_generator_screen.dart';
import '../features/settings/presentation/norie_settings_screen.dart';
import '../features/account/presentation/account_screen.dart';

class NorieApp extends StatefulWidget {
  const NorieApp({super.key});

  @override
  State<NorieApp> createState() => _NorieAppState();
}

class _NorieAppState extends State<NorieApp> with WidgetsBindingObserver {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final _audioNavigation = NorieAudioNavigation();
  final _diagnosticsNavigation =
      NorieDiagnosticsRouteObserver(NorieDiagnosticsStore.instance);
  late final _tutorialNavigation = NorieTutorialNavigation(_navigatorKey);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      unawaited(NorieDiagnosticsStore.instance.flush());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _navigateFromHelp(NorieHelpDestination destination) {
    final navigator = _navigatorKey.currentState;
    if (navigator == null) return;

    switch (destination) {
      case NorieHelpDestination.aiStudy:
        navigator.push(
          MaterialPageRoute<void>(
            builder: (_) => const StudyGeneratorScreen(),
          ),
        );
      case NorieHelpDestination.anatomy:
        navigator.push(
          MaterialPageRoute<void>(
            builder: (_) => const AnatomyLabPlaceholderScreen(),
          ),
        );
      case NorieHelpDestination.challenges:
      case NorieHelpDestination.learn:
      case NorieHelpDestination.home:
      case NorieHelpDestination.progress:
      case NorieHelpDestination.profile:
        navigator.push(
          MaterialPageRoute<void>(
            builder: (_) => MainShell(initialIndex: destination.tab!),
          ),
        );
      case NorieHelpDestination.settings:
        navigator.push(MaterialPageRoute<void>(
            builder: (_) => const NorieSettingsScreen()));
      case NorieHelpDestination.account:
        navigator.push(
            MaterialPageRoute<void>(builder: (_) => const AccountScreen()));
      case NorieHelpDestination.replayTutorial:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      navigatorObservers: [_audioNavigation, _diagnosticsNavigation],
      title: 'Norie Learning',
      debugShowCheckedModeBanner: false,
      theme: NorieTheme.dark,
      builder: (context, child) => NorieAccessibilityHost(
          child: NorieAudioHost(
              child: NorieMascotHost(
        onNavigate: _navigateFromHelp,
        onTutorialStep: _tutorialNavigation.showStep,
        child: child ?? const SizedBox.shrink(),
      ))),
      home: const SplashScreen(),
    );
  }
}
