# Testing OdoLoom

Run static analysis and widget, database and service tests from the repository root:

```powershell
flutter pub get
dart run build_runner build
dart format lib test integration_test
flutter analyze
flutter test
flutter test integration_test -d <device-id>
```

Widget tests cover onboarding, Malayalam, large text, the empty garage and the vehicle, expense and fuel forms. Database and Cubit tests cover active selection, reactive odometers, chronology, resets, fuel and charging intervals, budgets, cascade behavior and a fixture with 10,000 expenses. Service tests exercise unit conversions, reminder dates and backup integrity.

The Android integration suite runs an isolated garage through onboarding, activity entry, the insights screen, local PDF and CSV generation, encrypted backup and attachment restore, and database reopen. The round trip substitutes a test file destination for Android’s system picker. The physical-device checks below cover picker and share-sheet interaction.

Format the Dart source directories directly on Windows. A workspace-wide formatting pass may encounter long paths in generated Gradle output.

## Physical-device checks

1. Complete onboarding and add a car and an EV. Switch vehicles and restart the app.
2. Enter two full refills and an intermediate partial refill. Compare distance divided by the consumption between the two full refills with the gauge. Edit the middle refill to mark a missed record and verify the interval is invalidated.
3. Record expenses in two currencies and check each total in Insights. Record a service and ensure its cost has one ledger entry.
4. Pick a photo and a PDF, preview each, deny notification permission and verify reminder records remain visible. Grant permission and verify a date-based reminder on a real device.
5. Export PDF and CSV with and without sensitive identifiers. Export a password-protected backup, preview it, restore it and verify both attachments and data. Test an incorrect password and an interrupted restore.
6. Verify in airplane mode, with system text size increased, with light and dark themes, with reduced animations and with manual task switching while app lock is enabled.

Actual test and build outcomes are recorded in [Implementation status](IMPLEMENTATION_STATUS.md).
