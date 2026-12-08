import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:vanglish/core/constants/env_keys.dart';

enum AppEnvironment { dev, staging, prod }

/// Typed access to values from the `.env` file.
/// Call [EnvConfig.load] once in `main()` before `runApp`.
abstract final class EnvConfig {
  static Future<void> load() => dotenv.load(fileName: EnvKeys.fileName);

  static AppEnvironment get environment {
    final value = dotenv.get(EnvKeys.appEnv, fallback: AppEnvironment.dev.name);
    return AppEnvironment.values.firstWhere(
      (env) => env.name == value,
      orElse: () => AppEnvironment.dev,
    );
  }

  static bool get isDev => environment == AppEnvironment.dev;

  static String get baseUrl => dotenv.get(EnvKeys.baseUrl);

  static Duration get connectTimeout => Duration(
    milliseconds:
        int.tryParse(dotenv.get(EnvKeys.connectTimeoutMs, fallback: '')) ?? _defaultTimeoutMs,
  );

  static Duration get receiveTimeout => Duration(
    milliseconds:
        int.tryParse(dotenv.get(EnvKeys.receiveTimeoutMs, fallback: '')) ?? _defaultTimeoutMs,
  );

  /// When true, services return dummy data instead of calling the API.
  static bool get useMockData =>
      dotenv.get(EnvKeys.useMockData, fallback: 'false').toLowerCase() == 'true';

  static const int _defaultTimeoutMs = 20000;
}
