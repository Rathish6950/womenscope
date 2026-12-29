import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppEnvironment { dev, staging, prod }

class AppConfig {
  const AppConfig({
    required this.appName,
    required this.environment,
    required this.appId,
  });

  factory AppConfig.fromEnvironment() {
    const rawEnv = String.fromEnvironment('ENV', defaultValue: 'dev');
    final environment = switch (rawEnv) {
      'prod' => AppEnvironment.prod,
      'staging' => AppEnvironment.staging,
      _ => AppEnvironment.dev,
    };

    return AppConfig(
      appName: 'WomenScope',
      environment: environment,
      appId: 'com.womenscope.app',
    );
  }

  final String appName;
  final AppEnvironment environment;
  final String appId;

  bool get isDebugBannerVisible => environment == AppEnvironment.dev;
}

final appConfigProvider = Provider<AppConfig>(
  (ref) => AppConfig.fromEnvironment(),
);
