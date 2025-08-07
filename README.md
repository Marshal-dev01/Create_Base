# Study Flow V1

A comprehensive Flutter application for study management and productivity.

## Features

- **Study Management**: Organize your study materials and schedules
- **Progress Tracking**: Monitor your learning progress
- **Multi-platform Support**: Available on iOS, Android, and Web
- **Modern UI**: Clean and intuitive user interface using Material Design
- **Offline Support**: Work offline with local data storage
- **Internationalization**: Support for multiple languages

## Tech Stack

- **Flutter 3.32.8** - UI framework
- **Dart 3.8.1** - Programming language
- **Firebase** - Backend services (Auth, Firestore, Storage)
- **Bloc/Cubit** - State management
- **Go Router** - Navigation
- **Hive** - Local storage
- **Get It** - Dependency injection
- **Easy Localization** - Internationalization

## Dependencies

### Core Dependencies
- `flutter_bloc` - State management
- `go_router` - Routing and navigation
- `firebase_core`, `firebase_auth`, `cloud_firestore` - Firebase services
- `hive`, `hive_flutter` - Local database
- `get_it` - Service locator
- `easy_localization` - Localization support

### UI/UX Dependencies
- `flutter_screenutil` - Screen adaptation
- `lottie` - Animations
- `shimmer` - Loading effects
- `cached_network_image` - Image caching
- `carousel_slider` - Image carousels
- `smooth_page_indicator` - Page indicators

### Utility Dependencies
- `dio` - HTTP client
- `url_launcher` - Launch URLs
- `image_picker` - Image selection
- `permission_handler` - Device permissions
- `connectivity_plus` - Network connectivity

## Getting Started

### Prerequisites

- Flutter SDK 3.32.8 or higher
- Dart SDK 3.8.1 or higher
- iOS 11.0+ / Android API 21+ / Web (any modern browser)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/TruongManhHoang/Create_Base.git
   cd Create_Base
   ```

2. **Install FVM (Flutter Version Management)**
   ```bash
   dart pub global activate fvm
   ```

3. **Use Flutter version 3.32.8**
   ```bash
   fvm use 3.32.8
   ```

4. **Install dependencies**
   ```bash
   fvm flutter pub get
   ```

5. **Configure Firebase**
   - Create a new Firebase project
   - Add your app to the Firebase project
   - Download and add configuration files:
     - `google-services.json` for Android (place in `android/app/`)
     - `GoogleService-Info.plist` for iOS (place in `ios/Runner/`)

6. **Run the app**
   ```bash
   # For development
   fvm flutter run
   
   # For specific platforms
   fvm flutter run -d chrome     # Web
   fvm flutter run -d ios        # iOS Simulator
   fvm flutter run -d android    # Android Emulator
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                 # App configuration
├── core/                    # Core functionality
│   ├── constants/          # App constants
│   ├── enum/              # Enumerations
│   ├── I10n/              # Internationalization
│   ├── local/             # Local storage
│   ├── param/             # Parameters
│   ├── resources/         # Resources
│   ├── services/          # Core services
│   ├── theme/             # App theming
│   └── utils/             # Utilities
├── data/                   # Data layer
│   ├── dio/               # HTTP client setup
│   ├── models/            # Data models
│   ├── remote/            # Remote data sources
│   ├── repositories/      # Repository implementations
│   └── sources/           # Data sources
├── di/                    # Dependency injection
├── domain/                # Domain layer
│   ├── entities/          # Domain entities
│   ├── repository/        # Repository interfaces
│   └── usecase/           # Use cases
└── presentation/          # Presentation layer
    ├── app/               # App-level widgets
    ├── bloc/              # BLoC/Cubit state management
    ├── components/        # Reusable components
    └── pages/             # App screens
```

## Development

### Code Generation

```bash
# Generate code for models, routes, etc.
fvm flutter packages pub run build_runner build

# Watch for changes and generate automatically
fvm flutter packages pub run build_runner watch
```

### Internationalization

To add a new language:

1. Add language code to `pubspec.yaml`
2. Create translation files in `assets/translations/`
3. Run code generation

### Testing

```bash
# Run unit tests
fvm flutter test

# Run integration tests
fvm flutter drive --target=test_driver/app.dart
```

### Building for Production

```bash
# Android APK
fvm flutter build apk --release

# Android App Bundle
fvm flutter build appbundle --release

# iOS
fvm flutter build ios --release

# Web
fvm flutter build web --release
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contact

- **Author**: Truong Manh Hoang
- **Repository**: [Study Flow V1](https://github.com/TruongManhHoang/Create_Base)

## Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- All open source contributors whose packages made this project possible
