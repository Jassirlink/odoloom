import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:odoloom/app/garage_cubit.dart';
import 'package:odoloom/core/database/app_database.dart';
import 'package:odoloom/core/domain/garage_repository.dart';
import 'package:odoloom/core/services/preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const monsoon = Vehicle(id: 'monsoon', name: 'Monsoon');
  const zenith = Vehicle(id: 'zenith', name: 'Zenith');
  late AppDatabase database;

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    await database.initialize();
  });

  tearDown(() => database.close());

  Future<(GarageCubit, Preferences)> start({String? activeId}) async {
    SharedPreferences.setMockInitialValues({'activeVehicleId': ?activeId});
    final preferences = await Preferences.load();
    final initial = await database.watchVehicles().first;
    final cubit = GarageCubit(database, preferences, initial);
    addTearDown(preferences.dispose);
    addTearDown(cubit.close);
    return (cubit, preferences);
  }

  test('initial state restores the saved active vehicle', () async {
    await database.saveVehicle(monsoon);
    await database.saveVehicle(zenith);
    final (cubit, _) = await start(activeId: zenith.id);

    expect(cubit.state.vehicles.map((vehicle) => vehicle.id), [
      monsoon.id,
      zenith.id,
    ]);
    expect(cubit.state.activeId, zenith.id);
    expect(cubit.state.active?.name, zenith.name);
    expect(cubit.state.failed, isFalse);
  });

  test(
    'selecting a vehicle updates state and persists the preference',
    () async {
      await database.saveVehicle(monsoon);
      await database.saveVehicle(zenith);
      final (cubit, preferences) = await start(activeId: 'missing');
      expect(cubit.state.activeId, monsoon.id);

      final changed = cubit.stream.firstWhere(
        (state) => state.activeId == zenith.id,
      );
      await cubit.select(zenith.id);

      expect((await changed).active?.id, zenith.id);
      expect(preferences.activeVehicleId, zenith.id);
      final storage = await SharedPreferences.getInstance();
      expect(storage.getString('activeVehicleId'), zenith.id);
    },
  );

  test(
    'archiving an active vehicle falls back to an available vehicle',
    () async {
      await database.saveVehicle(monsoon);
      await database.saveVehicle(zenith);
      final (cubit, _) = await start(activeId: zenith.id);

      final fallback = cubit.stream.firstWhere(
        (state) => state.activeId == monsoon.id,
      );
      await database.archiveVehicle(zenith.id, true);
      expect((await fallback).vehicles.single.id, monsoon.id);

      final empty = cubit.stream.firstWhere((state) => state.vehicles.isEmpty);
      await database.archiveVehicle(monsoon.id, true);
      expect((await empty).active, isNull);
    },
  );

  test(
    'database writes reactively update the active vehicle and odometer',
    () async {
      final (cubit, _) = await start();
      expect(cubit.state.active, isNull);

      final added = cubit.stream.firstWhere(
        (state) => state.activeId == zenith.id,
      );
      await database.saveVehicle(zenith);
      expect((await added).active?.currentOdometer, 0);

      final updated = cubit.stream.firstWhere(
        (state) => state.active?.currentOdometer == 245.5,
      );
      await database.saveEntry(
        Entry(
          id: 'reading',
          vehicleId: zenith.id,
          kind: EntryKind.odometer,
          date: DateTime.utc(2026, 6, 11, 9),
          odometer: 245.5,
        ),
      );
      expect((await updated).active?.id, zenith.id);
    },
  );
}
