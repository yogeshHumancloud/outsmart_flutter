import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'core/config/app_config.dart';
import 'core/config/firebase_config.dart';
import 'core/config/flavor_config.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/logger.dart';
import 'services/firebase/firebase_service.dart';
import 'services/notification/local_notification_service.dart';
import 'services/background/background_service.dart';

/// Common main function shared across all environments
Future<void> mainCommon(FlavorConfig flavorConfig) async {
  // Initialize Sentry first for crash reporting during app initialization
  if (flavorConfig.enableSentry) {
    await SentryFlutter.init((options) {
      options.dsn = flavorConfig.sentryDsn;
      options.tracesSampleRate = flavorConfig.sentryTracesRate;
      options.debug = flavorConfig.enableSentryDebug;
      options.environment = flavorConfig.environmentName;
      options.release = flavorConfig.appName;

      // Configure additional Sentry options
      options.attachStacktrace = true;
      options.enableAutoSessionTracking = true;
      options.autoSessionTrackingInterval = Duration(seconds: 10);

      // Add custom tags for filtering
      options.beforeSend = (event, hint) {
        event = event.copyWith(
          tags: {
            ...?event.tags,
            'flavor': flavorConfig.environmentName,
            'app_name': flavorConfig.appName,
          },
        );
        return event;
      };
    }, appRunner: () => _runApp(flavorConfig));
  } else {
    await _runApp(flavorConfig);
  }
}

/// Internal app runner
Future<void> _runApp(FlavorConfig flavorConfig) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set flavor configuration
  AppConfig.setFlavor(flavorConfig);

  // Initialize logger with Sentry integration
  await AppLogger.init(
    level: flavorConfig.logLevel,
    enableFileLogging: flavorConfig.enableFileLogging,
    sentryDsn: flavorConfig.sentryDsn,
  );

  // Lock orientation to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Firebase
  await Firebase.initializeApp(options: FirebaseConfig.getFirebaseOptions());

  // Initialize services
  await _initializeServices();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  AppLogger.info('Starting app in ${flavorConfig.environmentName} environment');

  runApp(ProviderScope(child: OutsmartSafetyApp()));
}

/// Initialize all required services
Future<void> _initializeServices() async {
  try {
    // Initialize Firebase services
    await FirebaseService.instance.initialize();

    // Initialize local notifications
    await LocalNotificationService.instance.initialize();

    // Initialize background services
    await BackgroundService.instance.initialize();

    AppLogger.info('All services initialized successfully');
  } catch (e, stackTrace) {
    AppLogger.error('Failed to initialize services', e, stackTrace);
    rethrow;
  }
}

class OutsmartSafetyApp extends ConsumerWidget {
  const OutsmartSafetyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final theme = ref.watch(appThemeProvider);

    return MaterialApp.router(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: AppConfig.isDebugMode,
      theme: theme.lightTheme,
      darkTheme: theme.darkTheme,
      themeMode: theme.themeMode,
      routerConfig: router,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(1.0), // Disable text scaling
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
