import 'dart:developer' as developer;
import 'package:logging/logging.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// Log levels for the application
enum LogLevel { debug, info, warning, error }

/// Application logger using Sentry for crash reporting and logging
class AppLogger {
  static late Logger _logger;
  static LogLevel _currentLogLevel = LogLevel.info;
  static bool _enableFileLogging = false;
  static bool _isInitialized = false;

  /// Initialize the logger with Sentry integration
  static Future<void> init({
    required LogLevel level,
    bool enableFileLogging = false,
    String? sentryDsn,
  }) async {
    _currentLogLevel = level;
    _enableFileLogging = enableFileLogging;

    // Initialize standard logging
    Logger.root.level = _mapLogLevel(level);
    Logger.root.onRecord.listen(_handleLogRecord);

    _logger = Logger('AppLogger');
    _isInitialized = true;

    info('Logger initialized with level: ${level.name}');
  }

  /// Log debug messages
  static void debug(String message, [Object? error, StackTrace? stackTrace]) {
    if (!_isInitialized) return;

    if (_shouldLog(LogLevel.debug)) {
      _logger.fine(message);
      _logToDeveloperConsole('DEBUG', message, error, stackTrace);

      // Add breadcrumb to Sentry for debugging context
      Sentry.addBreadcrumb(
        Breadcrumb(
          message: message,
          level: SentryLevel.debug,
          category: 'debug',
          timestamp: DateTime.now(),
        ),
      );
    }
  }

  /// Log info messages
  static void info(String message, [Object? error, StackTrace? stackTrace]) {
    if (!_isInitialized) return;

    if (_shouldLog(LogLevel.info)) {
      _logger.info(message);
      _logToDeveloperConsole('INFO', message, error, stackTrace);

      // Add breadcrumb to Sentry
      Sentry.addBreadcrumb(
        Breadcrumb(
          message: message,
          level: SentryLevel.info,
          category: 'info',
          timestamp: DateTime.now(),
        ),
      );
    }
  }

  /// Log warning messages
  static void warning(String message, [Object? error, StackTrace? stackTrace]) {
    if (!_isInitialized) return;

    if (_shouldLog(LogLevel.warning)) {
      _logger.warning(message);
      _logToDeveloperConsole('WARNING', message, error, stackTrace);

      // Send warning to Sentry
      Sentry.captureMessage(message, level: SentryLevel.warning);
    }
  }

  /// Log error messages and send to Sentry
  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    if (!_isInitialized) return;

    if (_shouldLog(LogLevel.error)) {
      _logger.severe(message);
      _logToDeveloperConsole('ERROR', message, error, stackTrace);

      // Send error to Sentry for crash reporting
      if (error != null) {
        Sentry.captureException(
          error,
          stackTrace: stackTrace,
          withScope: (scope) {
            scope.setTag('logger', 'AppLogger');
            scope.setContext('error_message', {'message': message});
          },
        );
      } else {
        Sentry.captureMessage(message, level: SentryLevel.error);
      }
    }
  }

  /// Log fatal errors (crashes) to Sentry
  static void fatal(String message, [Object? error, StackTrace? stackTrace]) {
    if (!_isInitialized) return;

    _logger.shout(message);
    _logToDeveloperConsole('FATAL', message, error, stackTrace);

    // Always send fatal errors to Sentry regardless of log level
    if (error != null) {
      Sentry.captureException(
        error,
        stackTrace: stackTrace,
        withScope: (scope) {
          scope.setTag('logger', 'AppLogger');
          scope.setTag('severity', 'fatal');
          scope.setContext('fatal_error', {'message': message});
        },
      );
    } else {
      Sentry.captureMessage(message, level: SentryLevel.fatal);
    }
  }

  /// Capture user feedback for Sentry
  static void captureUserFeedback({
    required String name,
    required String email,
    required String comments,
  }) {
    final user = SentryUser(name: name, email: email);

    Sentry.captureUserFeedback(
      SentryUserFeedback(
        eventId: SentryId.newId(),
        name: name,
        email: email,
        comments: comments,
      ),
    );
  }

  /// Set user context for Sentry
  static void setUser({
    String? id,
    String? email,
    String? username,
    Map<String, dynamic>? extras,
  }) {
    Sentry.configureScope((scope) {
      scope.setUser(
        SentryUser(id: id, email: email, username: username, extras: extras),
      );
    });
  }

  /// Set custom context for debugging
  static void setContext(String key, Map<String, dynamic> context) {
    Sentry.configureScope((scope) {
      scope.setContext(key, context);
    });
  }

  /// Add custom tag for filtering in Sentry
  static void setTag(String key, String value) {
    Sentry.configureScope((scope) {
      scope.setTag(key, value);
    });
  }

  // Private helper methods

  static bool _shouldLog(LogLevel level) {
    return level.index >= _currentLogLevel.index;
  }

  static Level _mapLogLevel(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return Level.FINE;
      case LogLevel.info:
        return Level.INFO;
      case LogLevel.warning:
        return Level.WARNING;
      case LogLevel.error:
        return Level.SEVERE;
    }
  }

  static void _handleLogRecord(LogRecord record) {
    // Handle file logging if enabled
    if (_enableFileLogging) {
      // File logging implementation can be added here if needed
      // For now, we rely on Sentry for persistent logging
    }
  }

  static void _logToDeveloperConsole(
    String level,
    String message,
    Object? error,
    StackTrace? stackTrace,
  ) {
    final timestamp = DateTime.now().toIso8601String();
    final logMessage = '[$timestamp] $level: $message';

    developer.log(
      logMessage,
      name: 'AppLogger',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
