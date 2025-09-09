# LamaStore

A Flutter e-commerce application with Firebase integration.

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio or VS Code
- Firebase account

### Firebase Setup

**Important**: This project requires Firebase configuration to run. The Firebase configuration files are not included in this repository for security reasons.

Please follow the detailed setup guide: [FIREBASE_SETUP.md](FIREBASE_SETUP.md)

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd lamastore
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Set up Firebase (see [FIREBASE_SETUP.md](FIREBASE_SETUP.md))

4. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── core/                 # Core utilities and shared code
│   ├── constants.dart
│   ├── di/              # Dependency injection
│   ├── extentions/      # Dart extensions
│   ├── networking/      # API and networking
│   ├── routing/         # App routing
│   ├── themes/          # App themes
│   └── widgets/         # Shared widgets
├── features/            # Feature-based modules
│   ├── Auth/           # Authentication
│   ├── home/           # Home screen
│   └── welcome_page/   # Welcome/onboarding
└── main.dart           # App entry point
```

## Features

- User Authentication (Email/Password, Google Sign-in)
- Product browsing and search
- Shopping cart functionality
- User profile management
- Firebase integration

## Contributing

1. Fork the repository
2. Create a feature branch
3. Set up your own Firebase project for testing
4. Make your changes
5. Test thoroughly
6. Submit a pull request

## Security

- Firebase configuration files are excluded from version control
- API keys and sensitive data are not committed to the repository
- Follow the Firebase setup guide to configure your own instance

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev/)

## License

This project is licensed under the MIT License - see the LICENSE file for details.
