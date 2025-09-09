# Firebase Setup Guide

This project uses Firebase for authentication and other services. To run this project locally, you'll need to set up your own Firebase configuration.

## Prerequisites

1. A Google account
2. Flutter development environment
3. Firebase CLI installed (optional but recommended)

## Setup Instructions

### 1. Create a Firebase Project

1. Go to the [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project" or "Add project"
3. Enter your project name (e.g., "lamastore-dev")
4. Follow the setup wizard

### 2. Enable Required Services

In your Firebase Console, enable the following services:

- **Authentication**: Go to Authentication > Sign-in method and enable:
  - Email/Password
  - Google Sign-in (if used)
- **Firestore Database**: Create a Firestore database
- **Storage**: Enable Firebase Storage (if used)

### 3. Configure Firebase for Flutter

#### Option A: Using FlutterFire CLI (Recommended)

1. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```

2. Login to Firebase:
   ```bash
   firebase login
   ```

3. Configure your Flutter app:
   ```bash
   flutterfire configure
   ```

4. Select your Firebase project and platforms you want to support

#### Option B: Manual Configuration

1. Copy the template file:
   ```bash
   cp lib/firebase_options.template.dart lib/firebase_options.dart
   ```

2. For each platform you want to support:

   **Web:**
   - Go to Project Settings > General
   - Scroll to "Your apps" section
   - Click "Add app" > Web
   - Register your app
   - Copy the config values to `firebase_options.dart`

   **Android:**
   - Go to Project Settings > General
   - Click "Add app" > Android
   - Enter your package name (from `android/app/build.gradle`)
   - Download `google-services.json`
   - Place it in `android/app/`
   - Copy the config values to `firebase_options.dart`

   **iOS:**
   - Go to Project Settings > General
   - Click "Add app" > iOS
   - Enter your bundle ID (from `ios/Runner/Info.plist`)
   - Download `GoogleService-Info.plist`
   - Add it to your iOS project in Xcode
   - Copy the config values to `firebase_options.dart`

### 4. Update Security Rules

Configure your Firestore security rules in the Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow authenticated users to read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Add other rules as needed for your app
  }
}
```

### 5. Environment Variables (Optional)

For additional security, you can use environment variables:

1. Create a `.env` file in the root directory
2. Add your Firebase configuration:
   ```
   FIREBASE_PROJECT_ID=your-project-id
   FIREBASE_API_KEY=your-api-key
   # Add other variables as needed
   ```

3. Load environment variables in your app using the `flutter_dotenv` package

## Important Security Notes

- **Never commit** `firebase_options.dart` to version control
- **Never commit** `google-services.json` or `GoogleService-Info.plist` to public repositories
- Use different Firebase projects for development, staging, and production
- Regularly review and update your Firebase security rules
- Enable App Check for additional security in production

## Troubleshooting

### Common Issues

1. **"No Firebase App '[DEFAULT]' has been created"**
   - Make sure you've called `Firebase.initializeApp()` in your `main.dart`

2. **Build errors on Android**
   - Ensure `google-services.json` is in the correct location (`android/app/`)
   - Check that your package name matches between Firebase and `android/app/build.gradle`

3. **Build errors on iOS**
   - Ensure `GoogleService-Info.plist` is added to your Xcode project
   - Check that your bundle ID matches between Firebase and Xcode

### Getting Help

- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)

## Development vs Production

For production deployments:

1. Create separate Firebase projects for development and production
2. Use Firebase Hosting or your preferred deployment platform
3. Set up proper security rules
4. Enable App Check
5. Configure proper authentication domains
6. Review all security settings

---

**Note**: This guide assumes you're setting up a new Firebase project. If you're contributing to this project and need access to the existing Firebase configuration, contact the project maintainers.
