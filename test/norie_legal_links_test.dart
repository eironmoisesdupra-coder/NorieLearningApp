import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:norie_learning/core/release/norie_app_info.dart';

void main() {
  test('legal URLs point at pages shipped in branding/web/legal', () {
    for (final uri in [
      NorieAppInfo.privacyPolicy,
      NorieAppInfo.deleteAccountHelp,
    ]) {
      expect(uri.scheme, 'https');
      expect(File('branding/web/legal/${uri.pathSegments.last}').existsSync(),
          isTrue,
          reason: '$uri has no source page');
    }
  });

  test('legal pages use the same support address as the app', () {
    for (final name in ['privacy.html', 'delete-account.html']) {
      expect(File('branding/web/legal/$name').readAsStringSync(),
          contains(NorieAppInfo.supportEmail));
    }
  });
}
