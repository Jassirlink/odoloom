import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Preferences extends ChangeNotifier {
  Preferences(this._storage);

  final SharedPreferences _storage;

  static Future<Preferences> load() async =>
      Preferences(await SharedPreferences.getInstance());

  static const currencies = ['INR', 'USD', 'EUR', 'GBP', 'AED', 'JPY'];
  static const notificationOffsetOptions = [30, 15, 7, 3, 1, 0];
  static const _defaultOffsets = ['7', '1', '0'];
  static const _backupKeys = {
    'themeMode',
    'reducedMotion',
    'locale',
    'currency',
    'distanceUnit',
    'fuelUnit',
    'efficiencyUnit',
    'datePattern',
    'remindersEnabled',
    'reminderOffsets',
    'budgetMinor',
    'activeVehicleId',
    'onboardingComplete',
  };

  ThemeMode get themeMode => ThemeMode.values.byName(
    _choice('themeMode', const ['system', 'light', 'dark'], 'system'),
  );
  bool get reducedMotion => _storage.getBool('reducedMotion') ?? false;
  Locale get locale => Locale(_choice('locale', const ['en', 'ml'], 'en'));
  String get currency => _choice('currency', currencies, 'INR');
  String get distanceUnit => _choice('distanceUnit', const ['km', 'mi'], 'km');
  String get fuelUnit => _choice('fuelUnit', const ['L', 'US gal'], 'L');
  String get efficiencyUnit =>
      _choice('efficiencyUnit', const ['km/L', 'L/100 km', 'mpg (US)'], 'km/L');
  String get datePattern => _choice('datePattern', const [
    'dd MMM yyyy',
    'dd/MM/yyyy',
    'MM/dd/yyyy',
    'yyyy-MM-dd',
  ], 'dd MMM yyyy');
  bool get appLockEnabled => _storage.getBool('appLockEnabled') ?? false;
  Duration get lockTimeout =>
      Duration(minutes: _storage.getInt('lockTimeout') ?? 1);
  bool get remindersEnabled => _storage.getBool('remindersEnabled') ?? true;
  List<int> get reminderOffsets =>
      (_storage.getStringList('reminderOffsets') ?? _defaultOffsets)
          .map(int.tryParse)
          .whereType<int>()
          .where(notificationOffsetOptions.contains)
          .toSet()
          .toList(growable: false);
  int get budgetMinor => _storage.getInt('budgetMinor') ?? 0;
  bool get onboardingComplete =>
      _storage.getBool('onboardingComplete') ?? false;
  String? get activeVehicleId => _storage.getString('activeVehicleId');
  DateTime? get lastBackup =>
      DateTime.tryParse(_storage.getString('lastBackup') ?? '');

  String _choice(String key, List<String> options, String fallback) {
    final value = _storage.getString(key);
    return value != null && options.contains(value) ? value : fallback;
  }

  Future<void> set(String key, Object? value) async {
    if (_storage.get(key) == value) return;
    await _write(key, value);
    notifyListeners();
  }

  Future<void> _write(String key, Object? value) async {
    final saved = await switch (value) {
      null => _storage.remove(key),
      final bool item => _storage.setBool(key, item),
      final int item => _storage.setInt(key, item),
      final double item => _storage.setDouble(key, item),
      final String item => _storage.setString(key, item),
      final List<String> item => _storage.setStringList(key, item),
      _ => throw ArgumentError.value(value, key),
    };
    if (!saved) throw StateError('Could not save preferences');
  }

  Map<String, Object?> exportBackup() => {
    for (final key in _backupKeys)
      if (_storage.containsKey(key)) key: _storage.get(key),
  };

  static Map<String, Object?> validateBackup(Map<String, Object?> values) {
    final safe = <String, Object?>{};
    for (final entry in values.entries) {
      if (!_backupKeys.contains(entry.key)) continue;
      final value = entry.value;
      switch (entry.key) {
        case 'reminderOffsets':
          if (value is! List ||
              value.length > notificationOffsetOptions.length ||
              value.any(
                (item) =>
                    item is! String ||
                    !notificationOffsetOptions.contains(int.tryParse(item)),
              )) {
            throw const FormatException('Invalid notification preferences.');
          }
          safe[entry.key] = value.cast<String>().toList();
        case 'reducedMotion' || 'remindersEnabled' || 'onboardingComplete':
          if (value is! bool) {
            throw const FormatException('Invalid backup preferences.');
          }
          safe[entry.key] = value;
        case 'budgetMinor':
          if (value is! int || value < 0) {
            throw const FormatException('Invalid backup budget.');
          }
          safe[entry.key] = value;
        default:
          if (value is! String || value.length > 100) {
            throw const FormatException('Invalid backup preferences.');
          }
          safe[entry.key] = value;
      }
    }
    return safe;
  }

  Future<void> restoreBackup(Map<String, Object?> values) async {
    final validated = validateBackup(values);
    for (final key in _backupKeys) {
      if (_storage.containsKey(key) || validated.containsKey(key)) {
        await _write(key, validated[key]);
      }
    }
    notifyListeners();
  }

  Future<void> clearApplicationPreferences() async {
    for (final key in {
      ..._backupKeys,
      'appLockEnabled',
      'lockTimeout',
      'lastBackup',
    }) {
      if (_storage.containsKey(key)) await _write(key, null);
    }
    notifyListeners();
  }

  double toDisplayDistance(double kilometres) =>
      distanceUnit == 'mi' ? kilometres / 1.609344 : kilometres;

  double fromDisplayDistance(double value) =>
      distanceUnit == 'mi' ? value * 1.609344 : value;

  double toDisplayFuel(double litres) =>
      fuelUnit == 'US gal' ? litres / 3.785411784 : litres;

  double fromDisplayFuel(double value) =>
      fuelUnit == 'US gal' ? value * 3.785411784 : value;

  double? toDisplayEfficiency(double kilometresPerLitre) {
    if (!kilometresPerLitre.isFinite || kilometresPerLitre <= 0) return null;
    return switch (efficiencyUnit) {
      'L/100 km' => 100 / kilometresPerLitre,
      'mpg (US)' => kilometresPerLitre * 3.785411784 / 1.609344,
      _ => kilometresPerLitre,
    };
  }
}
