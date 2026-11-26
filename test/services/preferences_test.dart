import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:odoloom/core/services/preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test(
    'round-trips internal units without changing persisted values',
    () async {
      final prefs = await Preferences.load();
      expect(prefs.currency, 'INR');
      expect(prefs.themeMode, ThemeMode.system);
      await prefs.set('distanceUnit', 'mi');
      await prefs.set('fuelUnit', 'US gal');
      await prefs.set('efficiencyUnit', 'L/100 km');
      expect(prefs.toDisplayDistance(1.609344), closeTo(1, 1e-8));
      expect(
        prefs.fromDisplayDistance(prefs.toDisplayDistance(284)),
        closeTo(284, 1e-8),
      );
      expect(prefs.fromDisplayFuel(prefs.toDisplayFuel(13)), closeTo(13, 1e-8));
      expect(prefs.toDisplayEfficiency(12.5), 8);
      expect(prefs.toDisplayEfficiency(0), isNull);
    },
  );

  test('backup import preserves local authentication and validates reminder options', () async {
    final prefs = await Preferences.load();
    await prefs.set('appLockEnabled', true);
    await prefs.restoreBackup({
      'themeMode': 'dark',
      'appLockEnabled': false,
      'reminderOffsets': ['3', '0'],
    });
    expect(prefs.appLockEnabled, isTrue);
    expect(prefs.themeMode, ThemeMode.dark);
    expect(prefs.reminderOffsets, [3, 0]);
    expect(prefs.exportBackup(), isNot(contains('appLockEnabled')));
    await expectLater(
      prefs.restoreBackup({
        'reminderOffsets': ['65'],
      }),
      throwsFormatException,
    );
  });
}
