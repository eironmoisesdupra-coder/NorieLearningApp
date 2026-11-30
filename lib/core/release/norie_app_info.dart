abstract final class NorieAppInfo {
  static const version = String.fromEnvironment(
    'FLUTTER_BUILD_NAME',
    defaultValue: '0.20.0',
  );
  static const build = String.fromEnvironment(
    'FLUTTER_BUILD_NUMBER',
    defaultValue: '26',
  );
  static const _site =
      'https://eironmoisesdupra-coder.github.io/NorieLearningApp/';
  static final downloads = Uri.parse('${_site}downloads.html');
  static final privacyPolicy = Uri.parse('${_site}privacy.html');
  static final deleteAccountHelp = Uri.parse('${_site}delete-account.html');

  // TODO(launch): replace with the real support inbox before Play submission.
  static const supportEmail = 'support@norielearning.ph';
}
