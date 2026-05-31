import 'package:app/core/config/environment.dart';

class AppConfig {
  const AppConfig({
    required this.environment,
    required this.appName,
    required this.baseUrl,
  });

  final Environment environment;
  final String appName;
  final String baseUrl;

  bool get isDev => environment == Environment.dev;
  bool get isProd => environment == Environment.prod;

  static AppConfig? _instance;
  static AppConfig get instance {
    assert(_instance != null, 'AppConfig.initialize() must be called first.');
    return _instance!;
  }

  static void initialize(AppConfig config) => _instance = config;
}
