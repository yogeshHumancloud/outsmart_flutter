import 'flavor_config.dart';

/// Global app configuration
class AppConfig {
  static FlavorConfig? _flavorConfig;

  /// Set the current flavor configuration
  static void setFlavor(FlavorConfig config) {
    _flavorConfig = config;
  }

  /// Get the current flavor configuration
  static FlavorConfig get current {
    if (_flavorConfig == null) {
      throw StateError(
        'FlavorConfig has not been set. Call AppConfig.setFlavor() first.',
      );
    }
    return _flavorConfig!;
  }

  /// Get app name from current flavor
  static String get appName => current.appName;

  /// Get base URL from current flavor
  static String get baseUrl => current.baseUrl;

  /// Get WebSocket URL from current flavor
  static String get websocketUrl => current.websocketUrl;

  /// Check if app is in debug mode
  static bool get isDebugMode => current.isDevelopment;

  /// Check if app is in production
  static bool get isProduction => current.isProduction;

  /// Check if app is in staging
  static bool get isStaging => current.isStaging;

  /// Get current environment
  static Environment get environment => current.environment;

  /// Get API timeout duration
  static Duration get apiTimeout => current.apiTimeout;

  /// Check if mock data is enabled
  static bool get enableMockData => current.enableMockData;

  /// Check if performance overlay should be shown
  static bool get showPerformanceOverlay => current.showPerformanceOverlay;

  /// Check if analytics is enabled
  static bool get enableAnalytics => current.enableAnalytics;

  /// Check if Crashlytics is enabled
  static bool get enableCrashlytics => current.enableCrashlytics;

  /// Check if Sentry is enabled
  static bool get enableSentry => current.enableSentry;

  /// Get Sentry DSN
  static String? get sentryDsn => current.sentryDsn;
}
