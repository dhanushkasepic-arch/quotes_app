class EnvironmentConfig {
  static const String environment = String.fromEnvironment('ENV');

  static bool get isDev => environment == 'dev';

  static bool get isProd => environment == 'prod';

  static const String devBaseUrl = 'https://dummyjson.com';
  static const String prodBaseUrl = 'https://dummyjson.com';

  static String get baseUrl {
    if (isDev) return devBaseUrl;
    if (isProd) return prodBaseUrl;

    throw StateError('Invalid environment: $environment');
  }
}
