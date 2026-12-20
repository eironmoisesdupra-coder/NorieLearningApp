import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/product/norie_product_focus.dart';

// Store builds are science-focused by default. These assertions run against
// the default build; CI also runs the suite with NORIE_SCIENCE_FOCUS=false.
void main() {
  test('store build exposes shop previews but keeps leagues hidden', () {
    if (!NorieProductFocus.scienceOnly) return;
    expect(NorieProductFocus.showsLeagues, isFalse);
    expect(NorieProductFocus.showsShop, isTrue);
    expect(NorieProductFocus.showsMembership, isTrue);
  });

  test('development build shows frozen features', () {
    if (NorieProductFocus.scienceOnly) return;
    expect(NorieProductFocus.showsLeagues, isTrue);
    expect(NorieProductFocus.showsShop, isTrue);
    expect(NorieProductFocus.showsMembership, isTrue);
  });

  test('retired curriculum, Classroom and Seasonal code stays removed', () {
    for (final path in [
      'lib/features/content',
      'lib/features/curriculum',
      'lib/features/classroom',
      'lib/features/seasonal',
    ]) {
      expect(Directory(path).existsSync(), isFalse, reason: path);
    }
    final offenders = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .where((f) => RegExp(
                r"features/(content|curriculum|classroom|seasonal)/|NorieFoundationCurriculum|NorieContentCatalog")
            .hasMatch(f.readAsStringSync()))
        .map((f) => f.path)
        .toList();
    expect(offenders, isEmpty);
  });
}
