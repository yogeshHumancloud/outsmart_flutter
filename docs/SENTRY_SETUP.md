# Sentry Integration Setup

This project has been configured to use Sentry for crash reporting and error monitoring instead of the previous AppLogger implementation.

## What's Changed

- **AppLogger**: Now uses Sentry for crash reporting while maintaining the same API
- **Crash Reporting**: All errors and crashes are automatically sent to Sentry
- **Environment Support**: Different Sentry configurations for dev, staging, and production
- **API Monitoring**: API errors are logged with detailed context to Sentry

## Setup Instructions

### 1. Create Sentry Project

1. Go to [sentry.io](https://sentry.io) and create an account
2. Create a new project for Flutter
3. Get your DSN (Data Source Name) from the project settings

### 2. Configure DSN for Each Environment

Replace the placeholder DSN values in the following files:

**Development (`lib/main_dev.dart`):**
```dart
sentryDsn: 'YOUR_SENTRY_DSN_FOR_DEV',
```

**Staging (`lib/main_staging.dart`):**
```dart
sentryDsn: 'YOUR_SENTRY_DSN_FOR_STAGING',
```

**Production (`lib/main_prod.dart`):**
```dart
sentryDsn: 'YOUR_SENTRY_DSN_FOR_PROD',
```

### 3. Firebase Configuration

Update the Firebase configuration in `lib/core/config/firebase_config.dart` with your actual Firebase project credentials.

## Features

### Automatic Crash Reporting
- All unhandled exceptions are automatically sent to Sentry
- Stack traces are included with full context
- Environment tags help filter issues by deployment

### Logging Levels
- **Debug**: Local logging + Sentry breadcrumbs
- **Info**: Local logging + Sentry breadcrumbs  
- **Warning**: Local logging + Sentry message
- **Error**: Local logging + Sentry error with stack trace
- **Fatal**: Always sent to Sentry regardless of log level

### API Error Monitoring
- All API errors are logged with request/response context
- HTTP status codes, URLs, and error types are tracked
- Authentication errors are specifically monitored

### User Context
You can add user information to crash reports:

```dart
AppLogger.setUser(
  id: 'user123',
  email: 'user@example.com',
  username: 'john_doe',
);
```

### Custom Context
Add custom debugging context:

```dart
AppLogger.setContext('user_action', {
  'action': 'button_pressed',
  'screen': 'home',
  'timestamp': DateTime.now().toIso8601String(),
});
```

### Tags for Filtering
Add tags to filter issues in Sentry:

```dart
AppLogger.setTag('feature', 'chat');
AppLogger.setTag('user_type', 'premium');
```

## Environment Configurations

### Development
- **Sample Rate**: 100% (all events sent)
- **Debug Mode**: Enabled (verbose Sentry logs)
- **File Logging**: Enabled

### Staging  
- **Sample Rate**: 30% (30% of events sent)
- **Debug Mode**: Disabled
- **File Logging**: Enabled

### Production
- **Sample Rate**: 10% (10% of events sent)  
- **Debug Mode**: Disabled
- **File Logging**: Disabled

## Usage Examples

```dart
// Log an info message
AppLogger.info('User logged in successfully');

// Log an error with context
AppLogger.error('Failed to save data', error, stackTrace);

// Log a warning
AppLogger.warning('API rate limit approaching');

// Log a fatal error (always sent to Sentry)
AppLogger.fatal('Critical system failure', error, stackTrace);
```

## Troubleshooting

1. **No events in Sentry**: Check that your DSN is correct and the device has internet access
2. **Too many events**: Adjust the `sentryTracesSampleRate` in your flavor config
3. **Missing context**: Ensure you're setting user/custom context before errors occur

## Security Notes

- Never include sensitive data in log messages
- DSN values should be kept secure but are generally safe to include in client apps
- Consider using different Sentry projects for each environment for better isolation
