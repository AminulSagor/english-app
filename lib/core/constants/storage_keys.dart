/// Keys for secure storage and shared preferences.
abstract final class StorageKeys {
  // Secure storage (sensitive)
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';

  // Shared preferences (non-sensitive)
  static const String languageCode = 'language_code';
  static const String themeMode = 'theme_mode';
  static const String onboardingSeen = 'onboarding_seen';
  static const String rememberMe = 'remember_me';
}
