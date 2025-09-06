import 'package:firebase_core/firebase_core.dart';
import 'dart:io';

/// Firebase configuration for different platforms and environments
class FirebaseConfig {
  /// Get Firebase options for the current platform
  static FirebaseOptions getFirebaseOptions() {
    if (Platform.isAndroid) {
      return _getAndroidOptions();
    } else if (Platform.isIOS) {
      return _getIOSOptions();
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  /// Android Firebase options
  static FirebaseOptions _getAndroidOptions() {
    return const FirebaseOptions(
      apiKey: 'YOUR_ANDROID_API_KEY',
      appId: 'YOUR_ANDROID_APP_ID',
      messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
      projectId: 'YOUR_PROJECT_ID',
      storageBucket: 'YOUR_STORAGE_BUCKET',
      databaseURL: 'YOUR_DATABASE_URL',
    );
  }

  /// iOS Firebase options
  static FirebaseOptions _getIOSOptions() {
    return const FirebaseOptions(
      apiKey: 'YOUR_IOS_API_KEY',
      appId: 'YOUR_IOS_APP_ID',
      messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
      projectId: 'YOUR_PROJECT_ID',
      storageBucket: 'YOUR_STORAGE_BUCKET',
      databaseURL: 'YOUR_DATABASE_URL',
      iosBundleId: 'YOUR_IOS_BUNDLE_ID',
    );
  }
}

// Note: Replace the placeholder values above with your actual Firebase configuration.
// You can get these values from your Firebase project console.
// Consider using different Firebase projects for different environments (dev, staging, prod).
