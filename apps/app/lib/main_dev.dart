import 'package:app/app.dart';
import 'package:app/bootstrap.dart';
import 'package:app/core/config/app_config.dart';
import 'package:app/core/config/environment.dart';

void main() {
  AppConfig.initialize(
    const AppConfig(
      environment: Environment.dev,
      appName: 'MyApp Dev',
      baseUrl: 'https://api-dev.example.com',
    ),
  );
  bootstrap(() => const App());
}
