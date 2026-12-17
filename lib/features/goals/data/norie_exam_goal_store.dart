import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/progression/norie_progression.dart';
import '../../science/data/chemistry_catalog.dart';
import '../domain/norie_exam_goal.dart';

/// Stores the learner's exam goal and study reminder on this device.
class NorieExamGoalStore extends ChangeNotifier {
  NorieExamGoalStore._();

  static final instance = NorieExamGoalStore._();

  static const _goalKey = 'norie.examGoal.v1';
  static const _reminderKey = 'norie.studyReminder.v1';

  NorieExamGoal? _goal;
  NorieStudyReminder _reminder = const NorieStudyReminder();

  NorieExamGoal? get goal => _goal;
  NorieStudyReminder get reminder => _reminder;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _goal = _decode(prefs.getString(_goalKey), NorieExamGoal.fromJson);
    _reminder = _decode(prefs.getString(_reminderKey),
            (j) => NorieStudyReminder.fromJson(j)) ??
        const NorieStudyReminder();
    notifyListeners();
  }

  Future<void> setGoal(NorieExamGoal goal) async {
    _goal = goal;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_goalKey, jsonEncode(goal.toJson()));
  }

  Future<void> clearGoal() async {
    _goal = null;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_goalKey);
  }

  Future<void> setReminder(NorieStudyReminder reminder) async {
    _reminder = reminder;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_reminderKey, jsonEncode(reminder.toJson()));
  }

  @visibleForTesting
  void resetForTesting() {
    _goal = null;
    _reminder = const NorieStudyReminder();
  }

  static T? _decode<T>(String? raw, T? Function(Map<String, Object?>) read) {
    if (raw == null) return null;
    try {
      final json = jsonDecode(raw);
      return json is Map<String, Object?> ? read(json) : null;
    } on FormatException {
      return null;
    }
  }
}

/// The ready content a plan can count: today, Chemistry.
const norieReadyScope = 'Chemistry';

/// Ready Science lessons the learner has not finished yet.
int norieReadyLessonsLeft([NorieProgression? progression]) {
  final p = progression ?? NorieProgression.instance;
  return ChemistryCatalog.allLessons
      .where((lesson) => !p.isTopicCompleted(lesson.id))
      .length;
}
