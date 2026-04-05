# Crypto Trade Mobile App

A premium Flutter cryptocurrency trading application built with modern architecture principles, focusing on scalability, testability, and a reactive user interface.

## ✨ Features

- **Splash & Onboarding**: Smooth initial loading and interactive walkthrough for new users.
- **Authentication**: Local authentication system managing user sessions securely.
- **Market Overview**: Live cryptocurrency data integration displaying market trends.
- **Coin Details**: In-depth information for individual cryptocurrencies.
- **Wallet**: Manage digital assets and view portfolio balance.
- **Notifications**: Stay updated with the latest market movements and alerts.
- **Profile & Settings**: Customizable user dashboard and app preferences.

## 🛠 Tech Stack

- **Framework**: Flutter
- **Architecture**: MVVM (Model-View-ViewModel) Pattern
- **State Management**: flutter_bloc (Cubit)
- **Dependency Injection**: get_it
- **Routing**: go_router
- **Local Storage / DB**: SQLite & SharedPreferences
- **Theming**: Centralized `AppColors` and `AppAssets` for seamless dark/light modes.

## 📁 Project Structure

```text
lib/
├── core/             # Shared essentials (constants, network, database, storage)
├── features/         # Feature-based folder structure
│   ├── auth/         # Login & Register
│   ├── coin_details/ # Detailed coin information screen
│   ├── home/         # Main layout holding navigation
│   ├── market/       # Live crypto market
│   ├── notifications/# Alerts and updates
│   ├── onboarding/   # App introduction walkthrough
│   ├── profile/      # User dashboard
│   ├── settings/     # App settings
│   ├── splash/       # Start screen
│   └── wallet/       # Portfolio and asset management
└── main.dart         # App entry point
```

## 🚀 Getting Started

1. Clone the repository.
2. Ensure you have the Flutter SDK installed and environment set up.
3. Run `flutter pub get` to install dependencies.
4. If using generated files, run `flutter pub run build_runner build --delete-conflicting-outputs`.
5. Run the app on your preferred device with `flutter run`.

## 🏗 Architecture Focus
The project adheres to Clean Architecture inspired structures combined with the strict MVVM pattern. Logic is separated strictly among Data Layers (Models, Repositories, API interfaces) and Presentation Layers (Views, Cubits/ViewModels).
