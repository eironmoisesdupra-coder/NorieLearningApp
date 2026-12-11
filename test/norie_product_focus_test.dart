import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/product/norie_product_focus.dart';

// Store builds are science-focused by default. These assertions run against
// the default build; CI also runs the suite with NORIE_SCIENCE_FOCUS=false.
void main() {
  test('store build shows only science for SHS STEM and college', () {
    if (!NorieProductFocus.scienceOnly) return;
    expect(NorieProductFocus.showsSubject('Science'), isTrue);
    for (final subject in [
      'Mathematics',
      'English',
      'Filipino',
      'Araling Panlipunan',
    ]) {
      expect(NorieProductFocus.showsSubject(subject), isFalse,
          reason: subject);
    }
    for (final grade in ['g11', 'g12', 'college']) {
      expect(NorieProductFocus.showsGrade(grade), isTrue, reason: grade);
    }
    for (final grade in ['g1', 'g6', 'g7', 'g10']) {
      expect(NorieProductFocus.showsGrade(grade), isFalse, reason: grade);
    }
  });

  test('frozen features are hidden in the store build', () {
    if (!NorieProductFocus.scienceOnly) return;
    expect(NorieProductFocus.showsLeagues, isFalse);
    expect(NorieProductFocus.showsShop, isFalse);
    expect(NorieProductFocus.showsMembership, isFalse);
    expect(NorieProductFocus.showsSeasonal, isFalse);
    expect(NorieProductFocus.showsClassroom, isFalse);
  });

  test('development build shows everything', () {
    if (NorieProductFocus.scienceOnly) return;
    expect(NorieProductFocus.showsSubject('Mathematics'), isTrue);
    expect(NorieProductFocus.showsGrade('g1'), isTrue);
    expect(NorieProductFocus.showsLeagues, isTrue);
  });
}
