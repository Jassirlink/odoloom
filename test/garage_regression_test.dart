import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:odoloom/core/database/app_database.dart';
import 'package:odoloom/core/domain/garage_repository.dart';

void main() {
  late AppDatabase database;
  DateTime onDay(int day) => DateTime.utc(2026, 1, day);

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    await database.saveVehicle(const Vehicle(id: 'car', name: 'Roadster'));
  });
  tearDown(() => database.close());

  Entry fill(
    String id,
    int day,
    double odometer,
    double quantity, {
    bool full = true,
    bool missed = false,
  }) => Entry(
    id: id,
    vehicleId: 'car',
    date: onDay(day),
    kind: EntryKind.fuel,
    odometer: odometer,
    quantity: quantity,
    amountMinor: (quantity * 10000).round(),
    full: full,
    missed: missed,
  );

  test(
    'historical changes recalculate full, partial and missed intervals',
    () async {
      await database.saveEntry(fill('a', 1, 100, 11));
      expect(
        (await database.getSummary(const EntryFilter())).fuelEfficiency,
        isNull,
      );
      await database.saveEntry(fill('c', 3, 220, 10));
      await database.saveEntry(fill('b', 2, 160, 5, full: false));
      await database.saveEntry(fill('d', 4, 420, 10));
      final initial = await database.getSummary(const EntryFilter());
      expect(initial.fuelIntervals.map((point) => point.efficiency), [8, 20]);
      expect(initial.fuelEfficiency, closeTo(320 / 25, 0.00001));
      expect(initial.totals['INR'], 360000);
      expect(initial.costPerKilometre['INR'], closeTo(360000 / 320, 0.00001));

      await database.saveEntry(fill('b', 2, 160, 5, full: false, missed: true));
      final missing = await database.getSummary(const EntryFilter());
      expect(missing.fuelIntervals.single.efficiency, 20);
      expect(missing.totals['INR'], 360000);

      await database.deleteEntry('b');
      final changed = await database.getSummary(const EntryFilter());
      expect(changed.fuelEfficiency, closeTo(320 / 20, 0.00001));
      expect(changed.totals['INR'], 310000);
    },
  );

  test(
    'resets start a new segment and reject incompatible corrections',
    () async {
      Entry reading(String id, int day, double value, {bool reset = false}) =>
          Entry(
            id: id,
            vehicleId: 'car',
            kind: EntryKind.odometer,
            date: onDay(day),
            odometer: value,
            reset: reset,
          );
      await database.saveEntry(reading('first', 1, 90));
      await database.saveEntry(reading('latest', 3, 150));
      await expectLater(
        database.saveEntry(reading('wrong', 2, 180)),
        throwsA(isA<GarageValidationException>()),
      );
      await database.saveEntry(reading('history', 2, 120));
      expect((await database.getVehicle('car'))!.currentOdometer, 150);
      await database.saveEntry(reading('reset', 4, 6, reset: true));
      await database.saveEntry(reading('after', 5, 16));
      expect((await database.getVehicle('car'))!.currentOdometer, 16);
      expect(await database.getEntry('wrong'), isNull);
    },
  );

  test('linked entries are counted once, split currencies, and cascade on deletion', () async {
    await database.saveEntry(fill('one', 1, 100, 11));
    await database.saveEntry(
      Entry(
        id: 'service',
        vehicleId: 'car',
        title: 'Inspection',
        kind: EntryKind.service,
        date: onDay(2),
        odometer: 100,
        amountMinor: 65000,
      ),
    );
    await database.saveEntry(
      Entry(
        id: 'expense',
        vehicleId: 'car',
        title: 'Parking',
        kind: EntryKind.expense,
        date: onDay(3),
        categoryId: 'parking',
        currency: 'USD',
        amountMinor: 1200,
      ),
    );
    expect((await database.getSummary(const EntryFilter())).totals, {
      'INR': 175000,
      'USD': 1200,
    });
    expect(
      await database.pageEntries(const EntryFilter(categoryId: 'service')),
      hasLength(1),
    );
    await database.deleteVehicle('car');
    expect(await database.getEntry('one'), isNull);
    expect((await database.getSummary(const EntryFilter())).totals, isEmpty);
  });

  test(
    'ledger rollback on invalid records preserves the previous snapshot',
    () async {
      await database.saveEntry(fill('original', 1, 100, 11));
      final before = await database.exportSnapshot();
      await expectLater(
        database.saveEntry(
          Entry(
            id: 'invalid',
            vehicleId: 'missing',
            kind: EntryKind.expense,
            date: onDay(2),
            categoryId: 'parking',
            amountMinor: 100,
          ),
        ),
        throwsA(anything),
      );
      expect(await database.exportSnapshot(), before);
    },
  );

  test('charging efficiency requires a comparable battery interval', () async {
    await database.saveVehicle(
      const Vehicle(
        id: 'ev',
        name: 'Electric sedan',
        type: VehicleType.electricCar,
        fuelType: FuelType.electric,
      ),
    );
    Entry charge(
      String id,
      int day,
      double reading,
      String after, {
      bool missed = false,
    }) => Entry(
      id: id,
      vehicleId: 'ev',
      kind: EntryKind.charging,
      date: onDay(day),
      odometer: reading,
      quantity: 20,
      amountMinor: 40000,
      missed: missed,
      details: {'batteryBefore': '50', 'batteryAfter': after},
    );
    await database.saveEntry(charge('start', 1, 100, '100'));
    await database.saveEntry(charge('end', 2, 260, '100'));
    await database.saveEntry(charge('partial', 3, 301, '80'));
    final summary = await database.getSummary(
      const EntryFilter(vehicleId: 'ev'),
    );
    expect(summary.energyEfficiency, 8);
    expect(summary.fuelEfficiency, isNull);
    expect(summary.totals['INR'], 120000);
    await database.saveEntry(charge('end', 2, 260, '100', missed: true));
    expect(
      (await database.getSummary(const EntryFilter(vehicleId: 'ev')))
          .energyEfficiency,
      isNull,
    );
  });

  test(
    'budget is scoped by vehicle and currency and survives snapshot restore',
    () async {
      await database.saveBudget(
        const Budget(vehicleId: 'car', amountMinor: 400000),
      );
      await database.saveBudget(
        const Budget(currency: 'USD', amountMinor: 12500),
      );
      final snapshot = await database.exportSnapshot();
      await database.deleteVehicle('car');
      await database.restoreSnapshot(snapshot);
      expect(
        (await database.watchBudget('car', 'INR').first)?.amountMinor,
        400000,
      );
      expect(
        (await database.watchBudget(null, 'USD').first)?.amountMinor,
        12500,
      );
      expect(await database.watchBudget(null, 'INR').first, isNull);
    },
  );
}
