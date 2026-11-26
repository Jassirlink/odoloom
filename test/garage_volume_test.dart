import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:odoloom/core/database/app_database.dart';
import 'package:odoloom/core/domain/garage_repository.dart';

void main() {
  test('filtered pagination and totals over 10,000 ledger entries', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    const vehicle = Vehicle(id: 'volume-fixture', name: 'Volume fixture');
    await database.saveVehicle(vehicle);
    await database.transaction(() async {
      await database.customStatement(
        """
        WITH RECURSIVE fixture(number) AS (
          SELECT 1 UNION ALL SELECT number + 1 FROM fixture WHERE number < 10000
        )
        INSERT INTO entries (
          id, vehicle_id, kind, recorded_at, title, notes, details, created_at, updated_at
        )
        SELECT printf('expense-%05d', number), ?, 'expense',
          1750000000000 + number, 'Parking charge', '', '{}',
          1750000000000 + number, 1750000000000 + number
        FROM fixture
      """,
        [vehicle.id],
      );
      await database.customStatement(
        """
        INSERT INTO expense_ledger (entry_id, category_id, amount_minor, currency)
        SELECT id, 'parking', 1250, 'INR' FROM entries WHERE vehicle_id = ?
      """,
        [vehicle.id],
      );
    });
    for (final (index, distance, quantity) in [
      (1, 100.0, 10.0),
      (2, 300.0, 10.0),
    ]) {
      await database.saveEntry(
        Entry(
          id: 'fuel-$index',
          vehicleId: vehicle.id,
          kind: EntryKind.fuel,
          date: DateTime.utc(2025, 8, index),
          odometer: distance,
          quantity: quantity,
          amountMinor: 100000,
          full: true,
        ),
      );
    }
    await database.saveEntry(
      Entry(
        id: 'service',
        vehicleId: vehicle.id,
        kind: EntryKind.service,
        title: 'Annual service',
        date: DateTime.utc(2025, 8, 3),
        amountMinor: 250000,
        odometer: 320,
      ),
    );
    await database.saveEntry(
      Entry(
        id: 'reminder',
        vehicleId: vehicle.id,
        kind: EntryKind.reminder,
        title: 'Service due',
        date: DateTime.utc(2025, 8, 4),
        dueDate: DateTime(2025, 9, 1),
      ),
    );

    final pagination = Stopwatch()..start();
    final first = await database.pageEntries(
      const EntryFilter(categoryId: 'parking', search: 'charge', limit: 35),
    );
    final next = await database.pageEntries(
      const EntryFilter(
        categoryId: 'parking',
        search: 'charge',
        limit: 35,
        offset: 35,
      ),
    );
    pagination.stop();
    expect(first, hasLength(35));
    expect(next, hasLength(35));
    expect(first.first.id, 'expense-10000');
    expect(next.first.id, 'expense-09965');
    expect({
      for (final entry in [...first, ...next]) entry.id,
    }, hasLength(70));

    final aggregation = Stopwatch()..start();
    final summary = await database.getSummary(
      const EntryFilter(vehicleId: 'volume-fixture'),
    );
    aggregation.stop();
    expect(summary.totals['INR'], 12950000);
    expect(
      summary.categoryTotals.singleWhere((row) => row.key == 'parking').count,
      10000,
    );
    expect(summary.serviceCount, 1);
    expect(summary.fuelEfficiency, 20);
    expect(await database.getEntry('reminder'), isNotNull);
    // Record actual query times without imposing a host-specific timing threshold.
    // ignore: avoid_print
    print(
      'Volume fixture: two pages ${pagination.elapsedMilliseconds} ms, summary ${aggregation.elapsedMilliseconds} ms',
    );
  });
}
