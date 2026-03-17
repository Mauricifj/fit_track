# 🧘 FitTrack

🌐 [Leia em Português](README.pt.md)

A cross-platform Flutter application (Mobile, Desktop, and Web) for daily health, mood, and exercise tracking. Features a premium experience with responsive design, smooth animations, and persistent local storage.

## 📸 Screenshots

|                    Dashboard                    |                   Register                    |                   History                   |
| :---------------------------------------------: | :-------------------------------------------: | :-----------------------------------------: |
| ![Dashboard](docs/screenshots/dashboard_en.png) | ![Register](docs/screenshots/register_en.png) | ![History](docs/screenshots/history_en.png) |

## 📱 Features

- **Dashboard** — Daily summary with goal progress bars and quick access to debug settings (debug mode only).
- **Daily Record** — Streamlined interface for logging mood, water intake, sleep hours, and a custom exercise list. Displays an info banner when a record already exists for the current day.
- **History** — Record list with detailed daily cards.

## 🏗️ Architecture

The project follows the **MVVM (Model-View-ViewModel)** pattern with a simplified Clean Architecture structure:

```text
lib/
├── main.dart                  # Entry point (minimal initialization)
├── src/
│   ├── app.dart               # MaterialApp and Localizations setup
│   ├── core/                  # Global rules, themes, and routing
│   ├── l10n/                  # Localization and Internationalization
│   ├── models/                # Data entities and adapters
│   ├── services/              # Persistence and external integrations
│   ├── viewmodels/            # Business logic and state management
│   ├── views/                 # Screens and adaptive layouts
│   └── widgets/               # Reusable UI components
```

## 🔄 State Management

Uses **`ChangeNotifier`** with **`ListenableBuilder`** — a native Flutter solution with no external package dependencies.

### Why ChangeNotifier?

- **Native to Flutter** — no additional dependencies
- **Scalable** — suitable for this application's complexity
- **Testable** — ViewModels are pure Dart classes injected via constructor
- **Clear separation** — state lives in ViewModels, UI only observes and reacts

ViewModels are instantiated in `app_router.dart` (under `src/core`) and injected into screens via constructor parameters (manual dependency injection).

## 💾 Local Storage

Uses **Hive CE (Community Edition)** — a NoSQL key-value database optimized for Flutter. It efficiently stores complex objects like `DailyRecord` via `TypeAdapter`, without native dependencies and with excellent performance.

## 🧭 Routing

Uses **`go_router`** with `ShellRoute` for declarative navigation with a persistent bottom bar:

- `/` — Dashboard
- `/register` — Daily record
- `/history` — History

## 🎨 Design

- **Material 3** with `ColorScheme.fromSeed` (seed: deep violet `#6C63FF`)
- **Light and dark themes** — follows system preference
- **Typography** — Google Fonts Inter
- **Animations** — micro-interactions on buttons, mood selector, and progress indicator
- **Components** — cards with multi-layered shadows, gradients, and dynamic borders
- **Responsive layout** — adaptive design across all screens, switching between `NavigationBar` and `NavigationRail` based on screen size

## 🌐 Internationalization (i18n)

Uses **`gen_l10n`** — Flutter's native localization system.

### How it works

1. Strings are defined in ARB files (`app_pt.arb`, `app_en.arb`)
2. `flutter gen-l10n` generates the `AppLocalizations` class automatically
3. Screens access strings via `AppLocalizations.of(context)!.key`

### Available languages

| Language             | File         |
| -------------------- | ------------ |
| Portuguese (default) | `app_pt.arb` |
| English              | `app_en.arb` |

### How to add a new language

1. Copy `lib/src/l10n/app_pt.arb` to `lib/src/l10n/app_XX.arb` (where XX is the language code)
2. Translate all values
3. Run `flutter gen-l10n`
4. The new language will be available automatically

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.41.4 or higher
- Dart SDK 3.10.0 or higher
- Android Studio / Xcode (for emulators)

### Steps

1. Clone the repository and navigate to the project directory:

```bash
cd fit_track
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run static analysis (optional):

```bash
flutter analyze
```

4. Run the app:

```bash
flutter run
```

## 🧪 Tests

The project includes unit tests covering the **Models**, **Services**, and **ViewModels** layers.

### Structure

```text
test/
├── helpers/
│   └── fake_box.dart
├── models/
│   ├── daily_record_test.dart
│   └── exercise_entry_test.dart
├── services/
│   └── daily_record_service_test.dart
└── viewmodels/
    ├── dashboard_viewmodel_test.dart
    ├── history_viewmodel_test.dart
    └── registration_viewmodel_test.dart
```

### Run the tests

```bash
flutter test
```

## 📦 Dependencies

| Package                 | Version | Usage                           |
| ----------------------- | ------- | ------------------------------- |
| `go_router`             | ^17.1.0 | Declarative routing             |
| `hive_ce`               | ^2.19.3 | NoSQL local storage             |
| `hive_ce_flutter`       | ^2.3.4  | Hive integration with Flutter   |
| `google_fonts`          | ^8.0.2  | Custom typography               |
| `intl`                  | ^0.20.2 | Date formatting and i18n        |
| `uuid`                  | ^4.5.3  | Unique ID generation            |
| `flutter_localizations` | SDK     | Material/Cupertino localization |

## 📄 About

This project was developed as part of the POSTECH — FIAP course.
