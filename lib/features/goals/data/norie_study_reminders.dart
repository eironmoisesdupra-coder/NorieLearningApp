import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/progression/norie_progression.dart';
import '../domain/norie_exam_goal.dart';
import 'norie_exam_goal_store.dart';

/// Where reminders are actually scheduled. The Android app uses local
/// notifications; everywhere else (web, Windows, tests) there is nothing to
/// schedule.
abstract class NorieReminderScheduler {
  bool get supported;

  /// Asks for permission to post notifications. True when allowed.
  Future<bool> requestPermission();

  /// Replaces every planned reminder with [slots].
  Future<void> replace(List<NorieReminderSlot> slots);
}

class NorieNoReminders implements NorieReminderScheduler {
  const NorieNoReminders();
  @override
  bool get supported => false;
  @override
  Future<bool> requestPermission() async => false;
  @override
  Future<void> replace(List<NorieReminderSlot> slots) async {}
}

class NorieLocalReminders implements NorieReminderScheduler {
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'study_reminders',
      'Study reminders',
      channelDescription:
          'One reminder a day, only on days you have not studied yet.',
    ),
  );

  @override
  bool get supported => true;

  Future<void> _init() async {
    if (_ready) return;
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/norie_launcher_icon'),
      ),
    );
    _ready = true;
  }

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  @override
  Future<bool> requestPermission() async {
    await _init();
    return await _android?.requestNotificationsPermission() ?? false;
  }

  @override
  Future<void> replace(List<NorieReminderSlot> slots) async {
    await _init();
    for (var i = 0; i < NorieReminderPlanner.days; i++) {
      await _plugin.cancel(id: NorieReminderPlanner.baseId + i);
    }
    for (final slot in slots) {
      await _plugin.zonedSchedule(
        id: slot.id,
        // An absolute instant: each reminder is one-shot and re-planned, so
        // no time-zone database is needed.
        scheduledDate: tz.TZDateTime.from(slot.at, tz.UTC),
        notificationDetails: _details,
        // Inexact keeps the app off the exact-alarm permission; a reminder a
        // few minutes late is fine.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: slot.title,
        body: slot.body,
      );
    }
  }
}

/// Keeps the planned reminders in step with the learner: after they study,
/// change the time or set an exam date, the next week is planned again.
class NorieStudyReminders {
  NorieStudyReminders._();

  static final instance = NorieStudyReminders._();

  NorieReminderScheduler scheduler =
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android
          ? NorieLocalReminders()
          : const NorieNoReminders();

  String? _lastSignature;
  bool _listening = false;

  bool get supported => scheduler.supported;

  /// Starts following progress and goal changes. Safe to call twice.
  void start() {
    if (_listening) return;
    _listening = true;
    NorieProgression.instance.addListener(sync);
    NorieExamGoalStore.instance.addListener(sync);
    sync();
  }

  /// Turns the reminder on, asking for permission first. False when the
  /// learner did not allow notifications.
  Future<bool> enable(NorieStudyReminder reminder) async {
    if (!scheduler.supported || !await scheduler.requestPermission()) {
      return false;
    }
    await NorieExamGoalStore.instance
        .setReminder(reminder.copyWith(enabled: true));
    await sync();
    return true;
  }

  Future<void> sync() async {
    final store = NorieExamGoalStore.instance;
    final progression = NorieProgression.instance;
    final slots = NorieReminderPlanner.plan(
      reminder: store.reminder,
      now: DateTime.now(),
      studiedToday: progression.studiedToday,
      streak: progression.currentStreak,
      goal: store.goal,
    );
    final signature = slots
        .map((s) => '${s.id}@${s.at.toIso8601String()}:${s.body}')
        .join('|');
    if (signature == _lastSignature) return;
    _lastSignature = signature;
    try {
      await scheduler.replace(slots);
    } catch (error) {
      // Reminders are a convenience; a failure must never touch learning.
      _lastSignature = null;
      debugPrint('Study reminders could not be scheduled: $error');
    }
  }

  @visibleForTesting
  void resetForTesting(NorieReminderScheduler next) {
    scheduler = next;
    _lastSignature = null;
  }
}
