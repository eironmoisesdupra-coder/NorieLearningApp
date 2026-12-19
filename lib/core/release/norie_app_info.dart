abstract final class NorieAppInfo {
  static final privacyPolicy = publicLink(
    const String.fromEnvironment('NORIE_PRIVACY_URL'),
  );
  static final deletionRequest = publicLink(
    const String.fromEnvironment('NORIE_DELETION_URL'),
  );

  static Uri? publicLink(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      return null;
    }
    return uri;
  }

  static const version = String.fromEnvironment(
    'FLUTTER_BUILD_NAME',
    defaultValue: '0.20.0',
  );
  static const build = String.fromEnvironment(
    'FLUTTER_BUILD_NUMBER',
    defaultValue: '26',
  );
  static final downloads = Uri.parse(
    'https://eironmoisesdupra-coder.github.io/NorieLearningApp/downloads.html',
  );
}
