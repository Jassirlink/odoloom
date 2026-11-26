# OdoLoom

**Every mile. Every detail.** OdoLoom is an offline vehicle log for cars, motorcycles, scooters and EVs. It stores your garage, refuelling and charging, expenses, service records, renewal reminders, documents and warranties on your device.

## Run on Android

Install Flutter 3.47.8 with Dart 3.13.7 and Android SDK Platform 37. Start an emulator in Android Studio or connect a device with USB debugging. Open a terminal at the project root and run:

```powershell
flutter doctor -v
flutter pub get
flutter gen-l10n
dart run build_runner build
flutter devices
flutter run -d <device-id>
```

The debug application ID is `com.odoloom.app`. The minimum Android version is API 24 or the Flutter minimum, whichever is higher. iOS source and plugin declarations are present and require a macOS/Xcode validation run.

## Where to start in the app

- Add a vehicle from onboarding or the Garage tab. Tap its card to open vehicle-specific records, analytics and reports.
- Use Quick Add to record fuel or EV charging, expenses, service, reminders or odometer readings. Use History and vehicle details for documents and warranties.
- Open Insights for date- and vehicle-filtered costs, distance and efficiency. Currency totals stay in separate groups.
- Open Settings for theme, motion, language, notifications, app lock, reports and local backups. Keep a backup outside the app before uninstalling or changing devices.

## Project structure

| Path | Purpose |
| --- | --- |
| `lib/main.dart`, `lib/app/` | Startup, GetIt composition, GoRouter and active-vehicle Cubit |
| `lib/core/domain/` | Vehicle and activity models plus repository contract |
| `lib/core/database/` | Drift schema, transactions, relational views of activities and SQL aggregations |
| `lib/core/services/` | Preferences, attachments, reminders, reports and backup |
| `lib/core/theme/`, `lib/core/widgets/`, `lib/core/localization/` | Midnight Garage design, original instrument artwork and ARB assets |
| `lib/features/` | Feature screens and widgets |
| `test/`, `integration_test/` | Isolated tests and Android workflow coverage |

The app uses Flutter Material, Flutter BLoC, Equatable, Drift/SQLite, GetIt, GoRouter and SharedPreferences. The architecture, package roles, database relationships and design tokens are covered in [Architecture](docs/ARCHITECTURE.md), [Database schema](docs/DATABASE_SCHEMA.md) and [Design system](docs/DESIGN_SYSTEM.md).

## Validate and build

```powershell
dart format lib test integration_test
flutter analyze
flutter test
flutter test integration_test -d <device-id>
flutter build apk --debug
```

Use `flutter build appbundle --release` after configuring the upload key. Follow [Release checklist](docs/RELEASE_CHECKLIST.md) for signing, installation and Google Play work. See [Testing](docs/TESTING.md) for coverage and [Implementation status](docs/IMPLEMENTATION_STATUS.md) for verified results and remaining work.

## Data and privacy

SQLite is the source of truth for business data. Attachments live in managed local storage. Export can generate PDF and CSV, and a versioned `.odoloom` backup can carry database records, preferences and attachments to another installation. Restore previews the file and requires confirmation before replacing current records. Password-encrypted exports use AES-256-GCM. The optional device lock gates access to the app. Read the [privacy policy draft](docs/PRIVACY_POLICY.md) for file protection and sharing details.
