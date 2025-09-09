# Cyneox Test Application

A modern Flutter application showcasing best practices in mobile development with a clean architecture approach, state management, and responsive UI.

<div align="center">
  <img src="assets/images/cyneox_logo.png" alt="Cyneox Logo" width="200"/>
</div>

## 🚀 Features

- **Authentication Flow**: Secure login with phone number and NRIC
- **Onboarding Experience**: Beautifully animated onboarding screens
- **Home Screen**: Showcase of featured applications with smooth animations
- **WebView Integration**: Seamless web content viewing
- **Responsive Design**: Works on both mobile and tablet
- **Dark Theme**: Eye-friendly dark mode
- **State Management**: Using BLoC pattern for predictable state management
- **Navigation**: GoRouter for type-safe routing

## 📱 Screens

| Splash | Onboarding | Login | Home |
|--------|------------|-------|------|
| <img src="assets/screenshots/splash.png" width=200> | <img src="assets/screenshots/onboarding.png" width=200> | <img src="assets/screenshots/login.png" width=200> | <img src="assets/screenshots/home.png" width=200> |

| App Details | WebView | Discovery | Profile |
|-------------|---------|-----------|---------|
| <img src="assets/screenshots/detail.png" width=200> | <img src="assets/screenshots/webview.png" width=200> | <img src="assets/screenshots/discovery.png" width=200> | <img src="assets/screenshots/profile.png" width=200> |

## 🛠 Tech Stack

- **Framework**: Flutter 3.x
- **State Management**: BLoC Pattern
- **Navigation**: GoRouter
- **Dependency Injection**: Provider
- **Networking**: Dio/Http
- **Local Storage**: Hive/SharedPreferences
- **WebView**: webview_flutter
- **UI**: Material Design 3

## 📂 Project Structure

```
lib/
├── core/
│   ├── config/
│   │   ├── route/
│   │   └── theme/
│   └── utils/
├── features/
│   ├── authentication/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── home/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── website/
└── main.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (2.17.0 or higher)
- Android Studio / Xcode (for emulator/simulator)
- VS Code / Android Studio (as IDE)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/afifShyam/cyneox_test.git
   cd cyneox_test
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🧪 Testing

Run tests using:
```bash
flutter test
```

## 📦 Dependencies

- `go_router`: ^6.0.0
- `flutter_bloc`: ^8.0.0
- `dio`: ^5.0.0
- `webview_flutter`: ^4.0.0
- `url_launcher`: ^6.0.0
- `freezed`: ^2.0.0
- `json_annotation`: ^4.0.0

## 🤝 Contributing

Contributions are welcome! Please read our [contributing guidelines](CONTRIBUTING.md) to get started.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

- [Afif Shyam](https://github.com/afifShyam)

## 🙏 Acknowledgments

- Flutter Team
- BLoC Library Maintainers
- All open-source contributors
