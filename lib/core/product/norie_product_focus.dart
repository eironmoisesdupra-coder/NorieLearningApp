/// Launch focus: science for Grade 11 STEM through board exam reviewees.
///
/// One compile-time switch. Store builds use the default (focused). Build
/// with `--dart-define=NORIE_SCIENCE_FOCUS=false` to bring back every
/// subject, grade and frozen feature for development. Nothing is deleted;
/// frozen screens and their data stay in the codebase.
abstract final class NorieProductFocus {
  static const scienceOnly =
      bool.fromEnvironment('NORIE_SCIENCE_FOCUS', defaultValue: true);

  static const _focusSubjects = {'science'};
  static const _focusGradeIds = {'g11', 'g12', 'college'};

  /// Subjects listed in Learn and onboarding.
  static bool showsSubject(String subject) =>
      !scienceOnly || _focusSubjects.contains(subject.toLowerCase());

  /// Grade levels offered inside a subject.
  static bool showsGrade(String gradeId) =>
      !scienceOnly || _focusGradeIds.contains(gradeId);

  // Frozen until after launch (see strategy decision 2026-11-30).
  static const showsLeagues = !scienceOnly;
  static const showsShop = !scienceOnly;
  static const showsMembership = !scienceOnly;
  static const showsSeasonal = !scienceOnly;
  static const showsClassroom = !scienceOnly;
  static const showsSubjectWorldMap = !scienceOnly;
}
