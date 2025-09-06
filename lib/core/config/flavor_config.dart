import '../utils/logger.dart';

/// Application environments
enum Environment { development, staging, production }

/// Configuration class for different app flavors/environments
class FlavorConfig {
  final Environment environment;
  final String appName;
  final String baseUrl;
  final String websocketUrl;
  final LogLevel logLevel;
  final bool enableFileLogging;
  final bool enableCrashlytics;
  final bool enableAnalytics;
  final Duration apiTimeout;
  final bool enableMockData;
  final bool showPerformanceOverlay;
  final String? sentryDsn;
  final double? sentryTracesSampleRate;
  final bool enableSentryDebug;

  const FlavorConfig({
    required this.environment,
    required this.appName,
    required this.baseUrl,
    required this.websocketUrl,
    required this.logLevel,
    required this.enableFileLogging,
    required this.enableCrashlytics,
    required this.enableAnalytics,
    required this.apiTimeout,
    required this.enableMockData,
    required this.showPerformanceOverlay,
    this.sentryDsn,
    this.sentryTracesSampleRate,
    this.enableSentryDebug = false,
  });

  /// Check if current environment is development
  bool get isDevelopment => environment == Environment.development;

  /// Check if current environment is staging
  bool get isStaging => environment == Environment.staging;

  /// Check if current environment is production
  bool get isProduction => environment == Environment.production;

  /// Get environment name as string
  String get environmentName => environment.name;

  /// Check if Sentry should be enabled
  bool get enableSentry => sentryDsn != null && sentryDsn!.isNotEmpty;

  /// Get Sentry traces sample rate (default 1.0 for dev, 0.1 for prod)
  double get sentryTracesRate {
    if (sentryTracesSampleRate != null) {
      return sentryTracesSampleRate!;
    }

    // Default sample rates
    switch (environment) {
      case Environment.development:
        return 1.0; // 100% sampling for development
      case Environment.staging:
        return 0.3; // 30% sampling for staging
      case Environment.production:
        return 0.1; // 10% sampling for production
    }
  }

  @override
  String toString() {
    return 'FlavorConfig{environment: $environment, appName: $appName}';
  }
}
