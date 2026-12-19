import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/norie_app.dart';
import 'core/account/norie_account_service.dart';
import 'core/account/norie_demo_access_service.dart';
import 'core/cloud/norie_cloud_sync.dart';
import 'core/cloud/supabase_config.dart';
import 'core/diagnostics/norie_diagnostics.dart';
import 'core/progression/norie_progression.dart';
import 'core/progression/norie_lesson_journey.dart';
import 'core/progression/norie_adventure_progress.dart';
import 'core/progression/norie_startup_collections.dart';
import 'features/goals/data/norie_exam_goal_store.dart';
import 'features/goals/data/norie_study_reminders.dart';
import 'features/science/data/science_review.dart';
import 'features/profile/data/norie_profile_appearance_store.dart';
import 'features/profile/data/norie_profile_photo_store.dart';
import 'features/study/data/norie_study_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final diagnostics = NorieDiagnosticsStore.instance;
  NorieDiagnosticsHandlers.install(diagnostics);
  // Diagnostics storage is optional and must not delay offline learning startup.
  unawaited(diagnostics.load());

  await NorieProgression.instance.load();
  ScienceReview.instance.initialize(await SharedPreferences.getInstance());
  await NorieLessonJourney.instance.load();
  await NorieAdventureProgress.instance.load();
  await NorieProfileAppearanceStore.instance.load();
  await NorieExamGoalStore.instance.load();
  unawaited(NorieProfilePhotoStore.instance.load());
  await prepareNorieStartupCollections();
  NorieLessonJourney.instance
      .addListener(NorieProgression.instance.recordJourneyChange);
  NorieAdventureProgress.instance
      .addListener(NorieProgression.instance.recordJourneyChange);
  NorieProfileAppearanceStore.instance
      .addListener(NorieProgression.instance.recordJourneyChange);

  // Lessons and local progress must be available before any network work.
  runApp(const NorieApp());
  // Plans study reminders (Android only); never blocks learning.
  NorieStudyReminders.instance.start();
  unawaited(_initializeServices());
}

Future<void> _initializeServices() async {
  try {
    // Before initializing authentication, only an unowned installation may
    // replay guest rewards. Account outboxes drain after cloud owner alignment.
    final preferences = await SharedPreferences.getInstance();
    if (preferences.getString('norie.cloudOwnerUserId') == null) {
      await NorieStudyService.instance.drainPendingRewards();
    }
  } catch (error) {
    NorieDiagnosticsStore.instance
        .capture(error, source: DiagnosticSource.startup);
  }
  await _initializeCloud();
}

Future<void> _initializeCloud() async {
  try {
    final cloudReady = await NorieSupabase.initialize();
    if (cloudReady) {
      var previousIdentity = NorieAccountService.instance.user?.id;
      NorieAccountService.instance.addListener(() {
        final identity = NorieAccountService.instance.user?.id;
        if (identity != previousIdentity) {
          previousIdentity = identity;
          // Never retain a previous learner's local diagnostic timeline.
          unawaited(NorieDiagnosticsStore.instance.clear());
        }
      });
      await NorieAccountService.instance.initialize();
      NorieAccountService.instance.addListener(() {
        unawaited(NorieStudyService.instance.syncPendingAttempts());
      });
      unawaited(NorieStudyService.instance.syncPendingAttempts());
      await NorieDemoAccessService.instance.initialize();
      await NorieCloudSync.instance.initialize();
    }
  } catch (error, stack) {
    NorieDiagnosticsStore.instance
        .capture(error, stack: stack, source: DiagnosticSource.startup);
    // Cloud recovery is optional. Local learning keeps running if it fails.
  }
}
