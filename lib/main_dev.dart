import 'main_common.dart';
import 'core/config/flavor_config.dart';
import 'core/utils/logger.dart';

void main() async {
  final flavorConfig = FlavorConfig(
    environment: Environment.development,
    appName: 'Outsmart Safety Dev',
    baseUrl: 'https://dev-api.outsmartsafety.com',
    websocketUrl: 'wss://dev-api.outsmartsafety.com/ws',
    logLevel: LogLevel.debug,
    enableFileLogging: true,
    enableCrashlytics: false,
    enableAnalytics: false,
    apiTimeout: const Duration(seconds: 30),
    enableMockData: true,
    showPerformanceOverlay: true,
    sentryDsn: 'YOUR_SENTRY_DSN_FOR_DEV', // Replace with actual Sentry DSN
    sentryTracesSampleRate: 1.0,
    enableSentryDebug: true,
  );

  await mainCommon(flavorConfig);
}
