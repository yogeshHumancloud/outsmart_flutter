import 'main_common.dart';
import 'core/config/flavor_config.dart';
import 'core/utils/logger.dart';

void main() async {
  final flavorConfig = FlavorConfig(
    environment: Environment.production,
    appName: 'Outsmart Safety',
    baseUrl: 'https://api.outsmartsafety.com',
    websocketUrl: 'wss://api.outsmartsafety.com/ws',
    logLevel: LogLevel.warning,
    enableFileLogging: false,
    enableCrashlytics: true,
    enableAnalytics: true,
    apiTimeout: const Duration(seconds: 30),
    enableMockData: false,
    showPerformanceOverlay: false,
    sentryDsn: 'YOUR_SENTRY_DSN_FOR_PROD', // Replace with actual Sentry DSN
    sentryTracesSampleRate: 0.1,
    enableSentryDebug: false,
  );

  await mainCommon(flavorConfig);
}
