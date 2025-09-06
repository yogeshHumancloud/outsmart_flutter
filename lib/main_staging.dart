import 'main_common.dart';
import 'core/config/flavor_config.dart';
import 'core/utils/logger.dart';

void main() async {
  final flavorConfig = FlavorConfig(
    environment: Environment.staging,
    appName: 'Outsmart Safety Staging',
    baseUrl: 'https://staging-api.outsmartsafety.com',
    websocketUrl: 'wss://staging-api.outsmartsafety.com/ws',
    logLevel: LogLevel.info,
    enableFileLogging: true,
    enableCrashlytics: true,
    enableAnalytics: true,
    apiTimeout: const Duration(seconds: 30),
    enableMockData: false,
    showPerformanceOverlay: false,
    sentryDsn: 'YOUR_SENTRY_DSN_FOR_STAGING', // Replace with actual Sentry DSN
    sentryTracesSampleRate: 0.3,
    enableSentryDebug: false,
  );

  await mainCommon(flavorConfig);
}
