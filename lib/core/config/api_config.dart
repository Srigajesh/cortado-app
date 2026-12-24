/// Environment/API configuration. Override with `--dart-define`.
abstract final class ApiConfig {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com/v1',
  );
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 20);

  /// Default dial code shown in the phone field.
  static const String defaultDialCode = '+973';
  static const int phoneMinDigits = 8;
  static const int phoneMaxDigits = 12;
}
