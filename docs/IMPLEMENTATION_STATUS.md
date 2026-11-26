# Implementation status

OdoLoom runs from the existing Flutter project. Business records live in Drift/SQLite, with a single financial ledger for expenses, fuel, charging and service. The app uses Android package ID `com.odoloom.app`.

## Implemented

- Splash, local onboarding, a stateful five-tab shell and vehicle-aware Quick Add.
- Multiple active or archived vehicles, photos, historical odometer corrections and explicit resets.
- Fuel and EV charging, linked costs, category management, monthly budgets, recurring expense templates and maintenance history.
- Local reminders, document and warranty management, scoped attachments and unified history.
- Filtered dashboard and insights with database-backed expenses, distance and reliable efficiency intervals. Fuel, CNG and electricity retain separate units. Costs retain their recorded currencies.
- Local PDF and CSV reports, version 1 backup with optional password protection, restore preview and confirmation, and optional OS-backed app lock.
- Midnight Garage light and dark themes, reduced motion, locally bundled fonts and English/Malayalam localization.

## Verification

- Flutter doctor verified Flutter 3.47.8, Dart 3.13.7 and the Android toolchain. Chrome and the Windows C++ desktop SDK were unavailable. Android validation uses a Pixel 4 emulator.
- Dependencies resolved and Drift and localization generation completed.
- Whole-project Flutter analysis completed with zero findings.
- All 24 unit, database, Cubit and widget tests passed. The suite exercises a fixture with 10,000 ledger expenses. Two filtered pages took 187 ms and the summary took 171 ms in the last development-host run.
- The Android integration test passed on a Pixel 4 emulator in airplane mode. It exercised onboarding, vehicle creation, refills, expenses, service, reminders, insights, generated PDF and CSV, encrypted backup, attachment restore and SQLite file reopen. The test substituted its own file picker.
- The debug APK built for ARM64, ARMv7 and x86-64, with package ID `com.odoloom.app`, min SDK 24 and target SDK 36. It installed and reached onboarding in a standalone emulator launch. The APK and its 64-bit native libraries passed 16 KiB alignment checks. The merged debug manifest permits the Flutter debugger connection and excludes broad media and storage permissions.
- One final cold launch exceeded Android’s launch-status wait threshold. The app process stayed in the foreground and the rendered onboarding screen was verified visually. Startup profiling on representative devices remains open.
- The merged release manifest excludes Internet, broad media and storage, and exact-alarm permissions. Android automatic backup is disabled.
- The optimized release AAB built successfully at 70.6 MB. The bundle is unsigned. Its ARM64 and x86-64 native libraries passed the 16 KiB ELF alignment check.

## Constraints and remaining release checks

- Some feature text and locale-specific formatting still require a native Malayalam review. Reports and several settings subflows retain English labels.
- Date notifications are inexact and depend on operating-system permissions and background policies. Odometer thresholds appear in the app after users log readings.
- Reports are limited to 3,500 rows per PDF and 25,000 per CSV. Backup containers have a 64 MiB limit and attachments have a 16 MiB limit.
- App lock controls access through device credentials. Local SQLite and managed attachments are stored under operating-system protections. Password protection applies to encrypted backup exports.
- The initial schema has no prior released schema or backup format to migrate.
- The Android upload key, Play Console submission and physical-device notification, biometric, system picker, accessibility and 16 KiB runtime checks remain release requirements. iOS requires validation with Xcode on macOS.
