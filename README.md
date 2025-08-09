# 🔥 FCM Playground - Firebase Cloud Messaging Demo

A comprehensive Flutter application demonstrating Firebase Cloud Messaging (FCM) implementation across multiple platforms. This project serves as a complete reference for integrating push notifications in Flutter apps.

## 📱 Features

- **Cross-Platform Support**: Works on Android, iOS, Web, macOS, and Windows
- **Real-time Notifications**: Receive push notifications in foreground, background, and when app is closed
- **Token Management**: Display and refresh FCM registration tokens
- **Message Handling**: Complete implementation of message reception and processing
- **Permission Handling**: Proper notification permission requests for iOS
- **Error Handling**: Robust error handling for different platforms and scenarios
- **Security-First**: Environment-based configuration with sensitive data protection

## 🚀 Quick Start

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.8.1 or higher)
- [Firebase CLI](https://firebase.google.com/docs/cli)
- Google account for Firebase Console access
- Platform-specific requirements:
  - **Android**: Android Studio with SDK
  - **iOS**: Xcode (macOS only)
  - **Web**: Chrome browser

### Installation

1. **Clone the repository**
   ```bash
   git clone <your-repository-url>
   cd fcm_playground
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up Firebase** (Choose one method)

   **Method A: Using FlutterFire CLI (Recommended)**
   ```bash
   # Install FlutterFire CLI
   dart pub global activate flutterfire_cli
   
   # Configure Firebase
   flutterfire configure
   ```

   **Method B: Manual Setup**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Add your app for each platform
   - Download configuration files
   - See [SETUP.txt](SETUP.txt) for detailed instructions

4. **Configure your Firebase credentials**
   ```bash
   cp .env.example .env
   # Edit .env with your Firebase configuration values
   ```

5. **Run the app**
   ```bash
   # For development testing
   flutter run -d chrome
   
   # For physical device (recommended for FCM)
   flutter run -d <device-id>
   ```

## 🏗️ Project Structure

```
fcm_playground/
├── lib/
│   ├── main.dart                 # Main app with FCM implementation
│   └── firebase_options.dart     # Firebase configuration (template)
├── android/
│   ├── app/
│   │   ├── google-services.json  # Android Firebase config (not in repo)
│   │   └── build.gradle.kts      # Android build configuration
│   └── build.gradle.kts          # Project-level build config
├── ios/
│   ├── Runner/
│   │   └── GoogleService-Info.plist  # iOS Firebase config (not in repo)
│   └── Podfile                   # iOS dependencies
├── .env.example                  # Environment variables template
├── .gitignore                    # Git ignore with security settings
├── SETUP.txt                     # Detailed setup instructions
└── README.md                     # This file
```

## 🔧 Configuration

### Environment Variables

This project uses environment variables to keep sensitive Firebase configuration secure. Copy `.env.example` to `.env` and fill in your Firebase project details:

```env
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_MESSAGING_SENDER_ID=your-sender-id
FIREBASE_WEB_API_KEY=your-web-api-key
# ... other configuration values
```

### Firebase Options

The `firebase_options.dart` file contains platform-specific Firebase configuration. In this repository, it uses placeholder values. Replace them with your actual Firebase project values or use environment variables.

## 📱 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| Android | ✅ Full Support | Requires `google-services.json` |
| iOS | ✅ Full Support | Requires `GoogleService-Info.plist` and physical device for tokens |
| Web | ⚠️ Limited | Service worker limitations in development |
| macOS | ✅ Full Support | Same config as iOS |
| Windows | ✅ Full Support | Web-based implementation |
| Linux | ❌ Not Configured | Can be added with FlutterFire CLI |

## 🔐 Security Features

- **Credential Protection**: Sensitive Firebase credentials are excluded from version control
- **Environment-based Config**: Uses `.env` files for configuration management
- **Gitignore Security**: Comprehensive `.gitignore` to prevent credential leaks
- **Template System**: Placeholder values in code files for safe sharing

## 🧪 Testing Push Notifications

1. **Get FCM Token**
   - Run the app on a physical device
   - Copy the FCM token from the app interface
   - Use the "Refresh Token" button if needed

2. **Send Test Notification**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Navigate to your project → Messaging
   - Click "Create your first campaign"
   - Select "Firebase Notification messages"
   - Enter title and body
   - Choose "Single device" and paste your FCM token
   - Send the notification

3. **Test Scenarios**
   - **Foreground**: App open - shows in-app alert
   - **Background**: App minimized - shows system notification
   - **Closed**: App not running - shows system notification and opens app on tap

## 🚨 Common Issues & Solutions

### iOS Simulator Token Error
**Issue**: "APNS token has not been set yet" error on iOS Simulator  
**Solution**: This is expected behavior. Use a physical iOS device for FCM testing.

### Android NDK Version Conflict
**Issue**: NDK version mismatch error  
**Solution**: Update `android/app/build.gradle.kts`:
```kotlin
android {
    ndkVersion = "27.0.12077973"
}
```

### Web Service Worker Error
**Issue**: Service worker registration failed in web browser  
**Solution**: This is normal in development mode and doesn't affect functionality.

### No FCM Token Generated
**Issue**: Token shows as "Loading..." or error  
**Solutions**:
- Ensure you're using a physical device
- Check internet connection
- Verify Firebase configuration
- Try the "Refresh Token" button

## 📚 Learning Resources

- [Firebase Cloud Messaging Documentation](https://firebase.google.com/docs/cloud-messaging)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Flutter Push Notifications Guide](https://flutter.dev/docs/development/platform-integration/platform-channels)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes
4. Commit: `git commit -am 'Add some feature'`
5. Push: `git push origin feature-name`
6. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Firebase Team](https://firebase.google.com/) for the excellent FCM service
- [FlutterFire Team](https://firebase.flutter.dev/) for the Flutter plugins
- [Flutter Team](https://flutter.dev/) for the amazing framework

## 📞 Support

If you encounter issues:

1. Check the [SETUP.txt](SETUP.txt) file for detailed setup instructions
2. Review the troubleshooting section above
3. Check [Firebase documentation](https://firebase.google.com/docs)
4. Open an issue in this repository

---

**⭐ Star this repository if it helped you learn FCM integration in Flutter!**