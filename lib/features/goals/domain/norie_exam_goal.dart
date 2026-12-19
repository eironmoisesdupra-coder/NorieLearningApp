import 'dart:math' as math;

/// What the learner is preparing for.
enum NorieExamKind {
  board('Board exam', 'a PRC board exam such as the LET or the Chemist board'),
  entrance('Entrance test', 'a college entrance test'),
  school('School exams', 'your school exams');

  const NorieExamKind(this.label, this.description);
  final String label;
  final String description;
}

/// The learner's exam target. The date is typed by the learner: exam
/// schedules change, so the app never ships dates of its own.
class NorieExamGoal {
  const NorieExamGoal({
    required this.kind,
    required this.date,
    required this.setOn,
    required this.lessonsLeftWhenSet,
    this.lessonIds,
    this.name = '',
  });

  final NorieExamKind kind;

  /// Optional short name, such as "LET" or "Chemist board".
  final String name;

  /// The exam day (date only).
  final DateTime date;

  /// When the goal was set, and how many ready lessons were left then. Pace
  /// ("on track", "behind") is measured from this starting point.
  final DateTime setOn;
  final int lessonsLeftWhenSet;

  /// Freeze the plan so a new catalog release does not put a learner behind.
  final List<String>? lessonIds;

  /// "LET", or the kind's label when no name was given.
  String get title => name.trim().isEmpty ? kind.label : name.trim();

  Map<String, Object> toJson() => {
        'kind': kind.name,
        'name': name,
        'date': _day(date).toIso8601String(),
        'setOn': _day(setOn).toIso8601String(),
        'lessonsLeftWhenSet': lessonsLeftWhenSet,
        if (lessonIds != null) 'lessonIds': lessonIds!,
      };

  static NorieExamGoal? fromJson(Map<String, Object?> json) {
    final kind =
        NorieExamKind.values.where((k) => k.name == json['kind']).firstOrNull;
    final date = DateTime.tryParse('${json['date']}');
    final setOn = DateTime.tryParse('${json['setOn']}');
    final ids = json['lessonIds'];
    if (kind == null ||
        date == null ||
        setOn == null ||
        (ids != null && (ids is! List || ids.any((id) => id is! String)))) {
      return null;
    }
    return NorieExamGoal(
      kind: kind,
      name: '${json['name'] ?? ''}',
      date: _day(date),
      setOn: _day(setOn),
      lessonsLeftWhenSet: (json['lessonsLeftWhenSet'] as num?)?.toInt() ?? 0,
      lessonIds: ids is List ? ids.whereType<String>().toSet().toList() : null,
    );
  }
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Where the learner stands against their exam date.
enum NoriePacePhase { noLessons, learning, review, examDay, passed }

/// The countdown and pace, worked out from the goal, today and the number of
/// ready lessons still to finish. Pure, so it is easy to test.
class NorieExamPlan {
  const NorieExamPlan._({
    required this.daysLeft,
    required this.phase,
    required this.lessonsLeft,
    required this.lessonsPerDay,
    required this.paceDelta,
  });

  /// The last two weeks before the exam are for review, not new lessons.
  static const reviewDays = 14;

  factory NorieExamPlan.from(
    NorieExamGoal goal, {
    required DateTime today,
    required int lessonsLeft,
  }) {
    final now = _day(today);
    final daysLeft = _day(goal.date).difference(now).inDays;
    final studyDays = daysLeft - reviewDays;
    final phase = daysLeft < 0
        ? NoriePacePhase.passed
        : daysLeft == 0
            ? NoriePacePhase.examDay
            : lessonsLeft <= 0
                ? NoriePacePhase.noLessons
                : studyDays <= 0
                    ? NoriePacePhase.review
                    : NoriePacePhase.learning;
    final perDay =
        phase == NoriePacePhase.learning ? (lessonsLeft / studyDays).ceil() : 0;

    // Expected lessons done by today on a straight line from when the goal
    // was set to the start of review; positive means ahead.
    var delta = 0;
    final start = goal.lessonsLeftWhenSet;
    final planDays = _day(goal.date).difference(goal.setOn).inDays - reviewDays;
    if (phase == NoriePacePhase.learning && start > 0 && planDays > 0) {
      final elapsed = now.difference(goal.setOn).inDays.clamp(0, planDays);
      final expected = start * elapsed / planDays;
      final done = start - lessonsLeft;
      delta = (done - expected).round();
    }
    return NorieExamPlan._(
      daysLeft: daysLeft,
      phase: phase,
      lessonsLeft: math.max(0, lessonsLeft),
      lessonsPerDay: perDay,
      paceDelta: delta,
    );
  }

  final int daysLeft;
  final NoriePacePhase phase;
  final int lessonsLeft;
  final int lessonsPerDay;

  /// Lessons ahead of (positive) or behind (negative) a steady pace.
  final int paceDelta;

  /// "87 days to your LET"
  String headline(NorieExamGoal goal) => switch (phase) {
        NoriePacePhase.passed => 'Your ${goal.title} date has passed',
        NoriePacePhase.examDay =>
          'Today is your ${goal.title}. You’ve got this',
        _ => daysLeft == 1
            ? '1 day to your ${goal.title}'
            : '$daysLeft days to your ${goal.title}',
      };

  /// What to do today. [scope] names the ready content, such as "Chemistry".
  String advice(String scope) => switch (phase) {
        NoriePacePhase.passed => 'Set your next exam date to keep a plan.',
        NoriePacePhase.examDay => 'Rest, eat well and trust your review.',
        NoriePacePhase.noLessons =>
          'Every ready $scope lesson is done. Review your weak topics.',
        NoriePacePhase.review =>
          'Review time: weak topics and mixed practice, not new lessons.',
        NoriePacePhase.learning => [
            lessonsPerDay == 1
                ? 'About 1 lesson a day finishes $scope in time.'
                : 'About $lessonsPerDay lessons a day finish $scope in time.',
            if (paceDelta >= 2)
              'You’re $paceDelta ahead.'
            else if (paceDelta <= -2)
              'You’re ${-paceDelta} behind.'
            else
              'On track.',
          ].join(' '),
      };
}

/// The learner's daily study reminder. Off until they turn it on.
class NorieStudyReminder {
  const NorieStudyReminder({
    this.enabled = false,
    this.hour = 20,
    this.minute = 0,
  });

  final bool enabled;
  final int hour;
  final int minute;

  NorieStudyReminder copyWith({bool? enabled, int? hour, int? minute}) =>
      NorieStudyReminder(
        enabled: enabled ?? this.enabled,
        hour: hour ?? this.hour,
        minute: minute ?? this.minute,
      );

  Map<String, Object> toJson() =>
      {'enabled': enabled, 'hour': hour, 'minute': minute};

  static NorieStudyReminder fromJson(Map<String, Object?> json) =>
      NorieStudyReminder(
        enabled: json['enabled'] == true,
        hour: ((json['hour'] as num?)?.toInt() ?? 20).clamp(0, 23),
        minute: ((json['minute'] as num?)?.toInt() ?? 0).clamp(0, 59),
      );
}

/// One reminder to schedule.
class NorieReminderSlot {
  const NorieReminderSlot(this.id, this.at, this.title, this.body);
  final int id;
  final DateTime at;
  final String title;
  final String body;
}

/// Plans the next week of reminders. A day the learner has already studied
/// gets none, and there is never more than one a day. Re-planned whenever
/// they study or change the time, so a missed day only ever gets one nudge.
abstract final class NorieReminderPlanner {
  static const baseId = 7100;
  static const days = 7;

  static List<NorieReminderSlot> plan({
    required NorieStudyReminder reminder,
    required DateTime now,
    required bool studiedToday,
    required int streak,
    NorieExamGoal? goal,
  }) {
    if (!reminder.enabled) return const [];
    final today = _day(now);
    final slots = <NorieReminderSlot>[];
    for (var i = 0; i < days; i++) {
      final day = today.add(Duration(days: i));
      final at = DateTime(
          day.year, day.month, day.day, reminder.hour, reminder.minute);
      if (i == 0 && (studiedToday || !at.isAfter(now))) continue;
      // A streak still alive tonight is today's; on later days it has lapsed
      // unless they study, so later nudges invite rather than warn.
      final keep = i == 0 && streak > 0;
      final title = keep ? 'Keep your $streak-day streak' : 'Time for Norie';
      var body = keep
          ? 'It ends at midnight. One 5-minute lesson keeps it.'
          : 'A 5-minute lesson is ready when you are.';
      if (goal != null) {
        final left = _day(goal.date).difference(day).inDays;
        if (left > 0) {
          body += left == 1
              ? ' 1 day to your ${goal.title}.'
              : ' $left days to your ${goal.title}.';
        }
      }
      slots.add(NorieReminderSlot(baseId + i, at, title, body));
    }
    return slots;
  }
}
