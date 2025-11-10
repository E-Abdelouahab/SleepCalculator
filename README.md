# Sleep Calculator

Sleep Calculator is a Flutter application inspired by sleepcalculator.com. It helps users plan optimal sleep cycles, schedule alarms, track sleep history, and explore educational content about rest and recovery.

## Features

- Sleep cycle calculator with configurable latency and cycle length
- Dual flows: “Sleep now” and “Wake up at...”
- Nap planner with quick timers
- Smart recommendations (4–6 cycles) with alarm scheduling
- Sleep history and statistics (line chart trends, streak counter)
- Customizable preferences (theme, locale, time format, latency, cycle length)
- Sleep education hub with curated tips
- Local storage via Hive and SharedPreferences
- Notifications and alarm reminders powered by `flutter_local_notifications`
- English and French localization

## Tech Stack

- Flutter 3.22+ / Dart 3.4+
- State management: `provider`
- Storage: `hive_flutter`, `shared_preferences`
- Charts: `fl_chart`
- Notifications: `flutter_local_notifications`, `flutter_native_timezone`
- Theming: Material 3 + Google Fonts

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.22 or later
- Dart SDK 3.4 or later
- Android Studio / Xcode (for mobile builds)

### Installation

```bash
flutter pub get
flutter gen-l10n
```

### Running the App

```bash
flutter run
```

By default the app launches with English strings and system theme mode. Users can switch to French or change appearance from the Settings screen.

### Testing

```bash
flutter test
```

## Localization

ARB files live in `lib/l10n`. After updating them run:

```bash
flutter gen-l10n
```

The generated localizations are output to `lib/l10n/app_localizations.dart` and imported across the app.

## Project Structure

```
lib/
 ├─ models/           Data models for sleep cycles, sessions, and settings
 ├─ providers/        State management (settings + sleep logic)
 ├─ services/         Business logic, notifications, persistence
 ├─ screens/          UI pages (home, calculator, history, statistics, etc.)
 ├─ widgets/          Reusable UI components
 ├─ utils/            Helpers (time formatting, constants, themes)
 └─ l10n/             Localization resources
```

## Notes

- Alarm scheduling relies on local notifications; ensure notification permissions are granted (Android 13+/iOS).
- Hive stores sleep sessions locally (`sleep_sessions` box). No remote services are required.
- The app supports offline usage; sync features can be added in future iterations.
