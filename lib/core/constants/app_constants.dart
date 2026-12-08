/// App-wide constant values.
abstract final class AppConstants {
  static const String appName = 'Banglish';
  static const String defaultLanguageCode = 'en';

  /// Simulated network delay for dummy-data services.
  static const Duration mockDelay = Duration(milliseconds: 600);

  static const Duration snackbarDuration = Duration(seconds: 3);
  static const Duration splashDuration = Duration(seconds: 2);

  static const int passwordMinLength = 8;
  static const int otpLength = 4;
  static const Duration otpResendCooldown = Duration(seconds: 30);
  static const int defaultPageSize = 20;

  static const int roomNameMinLength = 3;
  static const int roomNameMaxLength = 40;
}

/// HTTP header names and values.
abstract final class ApiHeaders {
  static const String accept = 'Accept';
  static const String contentType = 'Content-Type';
  static const String acceptLanguage = 'Accept-Language';
  static const String authorization = 'Authorization';
  static const String applicationJson = 'application/json';
  static const String bearer = 'Bearer';
}
