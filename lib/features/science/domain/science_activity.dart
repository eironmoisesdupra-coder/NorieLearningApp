typedef AnswerTotals = ({int correct, int attempts});

/// Local calendar days, not 24-hour blocks. Keep the last two report windows.
class ScienceActivity {
  final _days = <DateTime, Map<String, AnswerTotals>>{};

  static DateTime _date(DateTime at, [int offset = 0]) =>
      DateTime(at.year, at.month, at.day + offset);

  void add(String lessonId, bool correct, DateTime now) {
    final day = _days.putIfAbsent(_date(now), () => {});
    final old = day[lessonId];
    day[lessonId] = (
      correct: (old?.correct ?? 0) + (correct ? 1 : 0),
      attempts: (old?.attempts ?? 0) + 1,
    );
    _days.removeWhere((date, _) => date.isBefore(_date(now, -13)));
  }

  int correctOn(DateTime date, Set<String> lessons) {
    final day = _days[_date(date)];
    if (day == null) return 0;
    return lessons.fold<int>(0, (sum, id) => sum + (day[id]?.correct ?? 0));
  }

  Map<String, AnswerTotals> week(DateTime now, {bool previous = false}) {
    final totals = <String, AnswerTotals>{};
    for (var i = 0; i < 7; i++) {
      final day = _days[_date(now, -i - (previous ? 7 : 0))];
      if (day == null) continue;
      for (final e in day.entries) {
        final old = totals[e.key];
        totals[e.key] = (
          correct: (old?.correct ?? 0) + e.value.correct,
          attempts: (old?.attempts ?? 0) + e.value.attempts,
        );
      }
    }
    return totals;
  }

  List<String> encode() => [
        for (final day in _days.entries)
          for (final e in day.value.entries)
            '${day.key.toIso8601String()}|${e.key}|${e.value.correct}|${e.value.attempts}',
      ];

  void restore(List<String> rows) {
    _days.clear();
    for (final row in rows) {
      final parts = row.split('|');
      if (parts.length != 4) {
        throw const FormatException('Invalid activity row');
      }
      final date = DateTime.parse(parts.first);
      final correct = int.parse(parts[2]);
      final attempts = int.parse(parts[3]);
      if (attempts < 1 || correct < 0 || correct > attempts) {
        throw const FormatException('Invalid activity totals');
      }
      (_days[_date(date)] ??= {})[parts[1]] =
          (correct: correct, attempts: attempts);
    }
  }
}
