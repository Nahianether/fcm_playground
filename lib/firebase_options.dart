// Firebase Options Configuration
// This file loads Firebase configuration from environment variables
// Make sure to create a .env file with your Firebase project values
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static FirebaseOptions get web => FirebaseOptions(
    apiKey: dotenv.env['FIREBASE_WEB_API_KEY'] ?? 'YOUR_WEB_API_KEY',
    appId: dotenv.env['FIREBASE_WEB_APP_ID'] ?? 'YOUR_WEB_APP_ID',
    messagingSenderId: dotenv.env['FIREBASE_MESSAGING_SENDER_ID'] ?? 'YOUR_MESSAGING_SENDER_ID',
    projectId: dotenv.env['FIREBASE_PROJECT_ID'] ?? 'YOUR_PROJECT_ID',
    authDomain: dotenv.env['FIREBASE_WEB_AUTH_DOMAIN'] ?? 'YOUR_PROJECT_ID.firebaseapp.com',
    storageBucket: dotenv.env['FIREBASE_STORAGE_BUCKET'] ?? 'YOUR_PROJECT_ID.firebasestorage.app',
    measurementId: dotenv.env['FIREBASE_WEB_MEASUREMENT_ID'] ?? 'YOUR_MEASUREMENT_ID',
  );

  static FirebaseOptions get android => FirebaseOptions(
    apiKey: dotenv.env['FIREBASE_ANDROID_API_KEY'] ?? 'YOUR_ANDROID_API_KEY',
    appId: dotenv.env['FIREBASE_ANDROID_APP_ID'] ?? 'YOUR_ANDROID_APP_ID',
    messagingSenderId: dotenv.env['FIREBASE_MESSAGING_SENDER_ID'] ?? 'YOUR_MESSAGING_SENDER_ID',
    projectId: dotenv.env['FIREBASE_PROJECT_ID'] ?? 'YOUR_PROJECT_ID',
    storageBucket: dotenv.env['FIREBASE_STORAGE_BUCKET'] ?? 'YOUR_PROJECT_ID.firebasestorage.app',
  );

  static FirebaseOptions get ios => FirebaseOptions(
    apiKey: dotenv.env['FIREBASE_IOS_API_KEY'] ?? 'YOUR_IOS_API_KEY',
    appId: dotenv.env['FIREBASE_IOS_APP_ID'] ?? 'YOUR_IOS_APP_ID',
    messagingSenderId: dotenv.env['FIREBASE_MESSAGING_SENDER_ID'] ?? 'YOUR_MESSAGING_SENDER_ID',
    projectId: dotenv.env['FIREBASE_PROJECT_ID'] ?? 'YOUR_PROJECT_ID',
    storageBucket: dotenv.env['FIREBASE_STORAGE_BUCKET'] ?? 'YOUR_PROJECT_ID.firebasestorage.app',
    iosBundleId: dotenv.env['FIREBASE_IOS_BUNDLE_ID'] ?? 'com.example.fcmPlayground',
  );

  static FirebaseOptions get macos => FirebaseOptions(
    apiKey: dotenv.env['FIREBASE_MACOS_API_KEY'] ?? 'YOUR_MACOS_API_KEY',
    appId: dotenv.env['FIREBASE_MACOS_APP_ID'] ?? 'YOUR_MACOS_APP_ID',
    messagingSenderId: dotenv.env['FIREBASE_MESSAGING_SENDER_ID'] ?? 'YOUR_MESSAGING_SENDER_ID',
    projectId: dotenv.env['FIREBASE_PROJECT_ID'] ?? 'YOUR_PROJECT_ID',
    storageBucket: dotenv.env['FIREBASE_STORAGE_BUCKET'] ?? 'YOUR_PROJECT_ID.firebasestorage.app',
    iosBundleId: dotenv.env['FIREBASE_MACOS_BUNDLE_ID'] ?? 'com.example.fcmPlayground',
  );

  static FirebaseOptions get windows => FirebaseOptions(
    apiKey: dotenv.env['FIREBASE_WINDOWS_API_KEY'] ?? 'YOUR_WINDOWS_API_KEY',
    appId: dotenv.env['FIREBASE_WINDOWS_APP_ID'] ?? 'YOUR_WINDOWS_APP_ID',
    messagingSenderId: dotenv.env['FIREBASE_MESSAGING_SENDER_ID'] ?? 'YOUR_MESSAGING_SENDER_ID',
    projectId: dotenv.env['FIREBASE_PROJECT_ID'] ?? 'YOUR_PROJECT_ID',
    authDomain: dotenv.env['FIREBASE_WINDOWS_AUTH_DOMAIN'] ?? 'YOUR_PROJECT_ID.firebaseapp.com',
    storageBucket: dotenv.env['FIREBASE_STORAGE_BUCKET'] ?? 'YOUR_PROJECT_ID.firebasestorage.app',
    measurementId: dotenv.env['FIREBASE_WINDOWS_MEASUREMENT_ID'] ?? 'YOUR_WINDOWS_MEASUREMENT_ID',
  );
}
