/// Launch focus: science for Grade 11 STEM through board exam reviewees.
///
/// The app is Science only. The old Grade 1–12 curriculum, Classroom and
/// Seasonal Learning were removed on 2026-12-04; the last version with them
/// is on the `archive/legacy-curriculum-final` branch.
///
/// One compile-time switch remains for features that are frozen until after
/// launch: store builds use the default (focused). Build with
/// `--dart-define=NORIE_SCIENCE_FOCUS=false` to show them for development.
abstract final class NorieProductFocus {
  static const scienceOnly =
      bool.fromEnvironment('NORIE_SCIENCE_FOCUS', defaultValue: true);

  // Frozen until after launch (see strategy decision 2026-11-30).
  static const showsLeagues = !scienceOnly;
  static const showsShop = !scienceOnly;
  static const showsMembership = !scienceOnly;
}
