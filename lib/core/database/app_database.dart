import 'dart:convert';

import 'package:drift/drift.dart' hide Column;
import 'package:drift_flutter/drift_flutter.dart';
import 'package:uuid/uuid.dart';

import '../domain/garage_repository.dart';

part 'app_database.g.dart';
part 'database_entries.dart';
part 'database_summary.dart';
part 'database_snapshot.dart';

@DriftDatabase(include: {'garage.drift'})
class AppDatabase extends _$AppDatabase implements GarageRepository {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'odoloom'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
      for (final category in _defaultCategories.entries) {
        await _upsert(
          'expense_categories',
          {
            'id': category.key,
            'name': category.value,
            'icon': 0,
            'color': 0,
            'built_in': 1,
          },
          ['id'],
        );
      }
    },
    onUpgrade: (_, from, to) async {
      throw StateError('Unsupported database upgrade from $from to $to.');
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> initialize() => customSelect('SELECT 1').get().then((_) {});

  static const _defaultCategories = {
    'fuel': 'Fuel',
    'charging': 'EV charging',
    'service': 'Service',
    'repairs': 'Repairs',
    'insurance': 'Insurance',
    'parking': 'Parking',
    'toll': 'Toll',
    'washing': 'Washing',
    'accessories': 'Accessories',
    'tyres': 'Tyres',
    'battery': 'Battery',
    'puc': 'PUC certificate',
    'registration': 'Registration',
    'road-tax': 'Road tax',
    'loan': 'Loan or EMI',
    'other': 'Other',
  };

  @override
  Stream<List<Vehicle>> watchVehicles({bool includeArchived = false}) {
    final clause = includeArchived ? '' : 'WHERE v.archived = 0';
    return _query(
      '$_selectVehicles $clause ORDER BY v.name COLLATE NOCASE, v.id',
      [],
      {vehicles, entries, odometerReadings, attachments},
    ).watch().map((rows) => rows.map(_vehicle).toList(growable: false));
  }

  @override
  Future<Vehicle?> getVehicle(String id) async {
    final row = await _query('$_selectVehicles WHERE v.id = ?', [
      id,
    ]).getSingleOrNull();
    return row == null ? null : _vehicle(row);
  }

  @override
  Future<void> saveVehicle(Vehicle vehicle) => transaction(() async {
    if (vehicle.id.isEmpty || vehicle.name.trim().isEmpty) {
      throw const GarageValidationException('Enter a vehicle name.');
    }
    final initial = _scaled(vehicle.initialOdometer)!;
    final current = _scaled(vehicle.currentOdometer)!;
    final purchasedAt = vehicle.purchasedAt;
    final persisted = await getVehicle(vehicle.id);
    if (persisted != null) {
      final first = await _query(
        '''
        SELECT o.reading, o.is_reset FROM odometer_readings o
        JOIN entries e ON e.id = o.entry_id WHERE e.vehicle_id = ?
        ORDER BY e.recorded_at, e.id LIMIT 1
      ''',
        [vehicle.id],
      ).getSingleOrNull();
      if (first != null &&
          first.read<int>('is_reset') == 0 &&
          first.read<int>('reading') < initial) {
        throw const GarageValidationException(
          'The starting odometer exceeds a recorded reading.',
          reason: GarageValidationReason.odometer,
        );
      }
    }
    final now = DateTime.now().millisecondsSinceEpoch;
    await _upsert(
      'vehicles',
      {
        'id': vehicle.id,
        'name': vehicle.name.trim(),
        'type': vehicle.type.name,
        'fuel_type': vehicle.fuelType.name,
        'manufacturer': vehicle.manufacturer,
        'model': vehicle.model,
        'variant': vehicle.variant,
        'registration': vehicle.registration,
        'transmission': vehicle.transmission,
        'color': vehicle.color,
        'notes': vehicle.notes,
        'year': vehicle.year,
        'purchase_minor': vehicle.purchaseMinor,
        'purchase_currency': _currency(vehicle.purchaseCurrency),
        'purchased_at': _calendar(purchasedAt),
        'initial_odometer': initial,
        'tank_capacity': _scaled(vehicle.tankCapacity),
        'battery_capacity': _scaled(vehicle.batteryCapacity),
        'archived': vehicle.archived ? 1 : 0,
        'created_at': now,
        'updated_at': now,
      },
      ['id'],
    );
    await _saveAttachment(
      vehicle.id,
      'vehicleImage',
      vehicle.imagePath,
      vehicle: true,
    );
    if (persisted == null && current > initial) {
      await _saveEntry(
        Entry(
          id: const Uuid().v4(),
          kind: EntryKind.odometer,
          date: DateTime.now(),
          vehicleId: vehicle.id,
          odometer: vehicle.currentOdometer,
        ),
      );
    } else if (persisted == null && current > 0 && current < initial) {
      throw const GarageValidationException(
        'Current odometer cannot be below the starting odometer.',
        reason: GarageValidationReason.odometer,
      );
    }
    markTablesUpdated({vehicles, attachments, entries, odometerReadings});
  });

  @override
  Future<void> archiveVehicle(String id, bool archived) async {
    await customStatement(
      'UPDATE vehicles SET archived = ?, updated_at = ? WHERE id = ?',
      [archived ? 1 : 0, DateTime.now().millisecondsSinceEpoch, id],
    );
    markTablesUpdated({vehicles});
  }

  @override
  Future<void> deleteVehicle(String id) => transaction(() async {
    await customStatement('DELETE FROM vehicles WHERE id = ?', [id]);
    markTablesUpdated(allTables);
  });

  @override
  Future<Entry?> getEntry(String id) async {
    final row = await _query('$_selectEntries WHERE e.id = ?', [
      id,
    ]).getSingleOrNull();
    return row == null ? null : _entry(row);
  }

  @override
  Future<void> saveEntry(Entry entry) => transaction(() async {
    await _saveEntry(entry);
    markTablesUpdated(allTables);
  });

  @override
  Future<void> deleteEntry(String id) => transaction(() async {
    final existing = await getEntry(id);
    if (existing == null) return;
    await customStatement('DELETE FROM entries WHERE id = ?', [id]);
    if (existing.reset) await _verifyOdometer(existing.vehicleId!);
    markTablesUpdated(allTables);
  });

  @override
  Future<void> completeReminder(String id, {DateTime? completedOn}) =>
      _completeReminder(id, completedOn: completedOn);

  @override
  Future<List<Entry>> pageEntries(EntryFilter filter) =>
      _entryPage(filter)
          .get()
          .then((rows) => rows.map(_entry).toList(growable: false));

  @override
  Stream<List<Entry>> watchEntries(EntryFilter filter) =>
      _entryPage(filter)
          .watch()
          .map((rows) => rows.map(_entry).toList(growable: false));

  @override
  Stream<List<ExpenseCategory>> watchCategories() =>
      _query(
        'SELECT * FROM expense_categories ORDER BY built_in DESC, name COLLATE NOCASE',
        [],
        {expenseCategories},
      ).watch().map(
        (rows) => rows
            .map(
              (row) => ExpenseCategory(
                id: row.read('id'),
                name: row.read('name'),
                icon: row.read('icon'),
                color: row.read('color'),
                builtIn: row.read<int>('built_in') != 0,
              ),
            )
            .toList(growable: false),
      );

  @override
  Future<void> saveCategory(ExpenseCategory category) => transaction(() async {
    final name = category.name.trim();
    if (name.isEmpty ||
        category.id.isEmpty ||
        _defaultCategories.containsKey(category.id)) {
      throw const GarageValidationException(
        'Enter a name for a custom category.',
      );
    }
    final duplicate = await _query(
      'SELECT id FROM expense_categories WHERE name = ? AND id <> ?',
      [name, category.id],
    ).getSingleOrNull();
    if (duplicate != null) {
      throw const GarageValidationException(
        'A category already uses that name.',
        reason: GarageValidationReason.duplicate,
      );
    }
    await _upsert(
      'expense_categories',
      {
        'id': category.id,
        'name': name,
        'icon': category.icon,
        'color': category.color,
        'built_in': 0,
      },
      ['id'],
    );
    markTablesUpdated({expenseCategories});
  });

  @override
  Future<void> deleteCategory(String id) => transaction(() async {
    if (_defaultCategories.containsKey(id)) {
      throw const GarageValidationException(
        'Built-in categories are always available.',
      );
    }
    final linked = await _query(
      '''
      SELECT 1 FROM expense_ledger WHERE category_id = ? UNION ALL
      SELECT 1 FROM recurring_expense_templates WHERE category_id = ? LIMIT 1
    ''',
      [id, id],
    ).getSingleOrNull();
    if (linked != null) {
      throw const GarageValidationException(
        'Change the category on linked records first.',
        reason: GarageValidationReason.dependency,
      );
    }
    await customStatement('DELETE FROM expense_categories WHERE id = ?', [id]);
    markTablesUpdated({expenseCategories});
  });

  @override
  Stream<GarageSnapshot> watchSummary(EntryFilter filter) =>
      _query('SELECT 1', [], {
        entries,
        odometerReadings,
        expenseLedger,
        expenseCategories,
        vehicles,
        fuelEntries,
        chargingEntries,
      }).watch().asyncMap((_) => getSummary(filter));

  @override
  Future<GarageSnapshot> getSummary(EntryFilter filter) =>
      _buildSummary(filter);

  @override
  Stream<Budget?> watchBudget(String? vehicleId, String currency) =>
      _query(
        'SELECT amount_minor FROM budgets WHERE scope = ? AND currency = ?',
        [vehicleId ?? '', currency],
        {budgets},
      ).watchSingleOrNull().map(
        (row) => row == null
            ? null
            : Budget(
                vehicleId: vehicleId,
                currency: currency,
                amountMinor: row.read('amount_minor'),
              ),
      );

  @override
  Future<void> saveBudget(Budget budget) => transaction(() async {
    final currency = _currency(budget.currency);
    if (budget.amountMinor < 0) {
      throw const GarageValidationException('Enter a non-negative budget.');
    }
    if (budget.amountMinor == 0) {
      await customStatement(
        'DELETE FROM budgets WHERE scope = ? AND currency = ?',
        [budget.vehicleId ?? '', currency],
      );
    } else {
      await _upsert(
        'budgets',
        {
          'scope': budget.vehicleId ?? '',
          'vehicle_id': budget.vehicleId,
          'currency': currency,
          'amount_minor': budget.amountMinor,
        },
        ['scope', 'currency'],
      );
    }
    markTablesUpdated({budgets});
  });

  @override
  Stream<List<RecurringExpense>> watchRecurringExpenses() => _query(
    'SELECT * FROM recurring_expense_templates ORDER BY next_due, id',
    [],
    {recurringExpenseTemplates},
  ).watch().map((rows) => rows.map(_template).toList(growable: false));

  @override
  Future<void> saveRecurringExpense(RecurringExpense template) =>
      transaction(() async {
        if (template.id.isEmpty ||
            template.title.trim().isEmpty ||
            template.intervalDays <= 0 ||
            template.amountMinor <= 0) {
          throw const GarageValidationException(
            'Enter a title, positive amount and repeat interval.',
          );
        }
        await _requireCategory(template.categoryId);
        await _upsert(
          'recurring_expense_templates',
          {
            'id': template.id,
            'vehicle_id': template.vehicleId,
            'category_id': template.categoryId,
            'title': template.title.trim(),
            'currency': _currency(template.currency),
            'amount_minor': template.amountMinor,
            'interval_days': template.intervalDays,
            'next_due': _calendar(template.nextDue),
          },
          ['id'],
        );
        markTablesUpdated({recurringExpenseTemplates});
      });

  @override
  Future<void> deleteRecurringExpense(String id) async {
    await customStatement(
      'DELETE FROM recurring_expense_templates WHERE id = ?',
      [id],
    );
    markTablesUpdated({recurringExpenseTemplates});
  }

  @override
  Future<void> recordRecurringExpense(String id) => transaction(() async {
    final row = await _query(
      'SELECT * FROM recurring_expense_templates WHERE id = ?',
      [id],
    ).getSingleOrNull();
    if (row == null) return;
    final template = _template(row);
    await _saveEntry(
      Entry(
        id: const Uuid().v4(),
        kind: EntryKind.expense,
        date: template.nextDue,
        vehicleId: template.vehicleId,
        title: template.title,
        currency: template.currency,
        categoryId: template.categoryId,
        amountMinor: template.amountMinor,
      ),
    );
    await customStatement(
      'UPDATE recurring_expense_templates SET next_due = ? WHERE id = ?',
      [_calendar(_addDays(template.nextDue, template.intervalDays)), id],
    );
    markTablesUpdated({entries, expenseLedger, recurringExpenseTemplates});
  });

  Future<Map<String, List<Map<String, Object?>>>> exportSnapshot() =>
      _exportSnapshot();

  Future<void> restoreSnapshot(
    Map<String, List<Map<String, Object?>>> snapshot,
  ) => _restoreSnapshot(snapshot);

  void validateSnapshot(Map<String, List<Map<String, Object?>>> snapshot) =>
      _validateSnapshot(snapshot);

  @override
  Future<Set<String>> attachmentReferences() async => (await _query(
    'SELECT DISTINCT path FROM attachments',
  ).get()).map((row) => row.read<String>('path')).toSet();

  Set<String> snapshotAttachmentReferences(
    Map<String, List<Map<String, Object?>>> snapshot,
  ) => _snapshotAttachmentReferences(snapshot);

  Map<String, List<Map<String, Object?>>> rebaseSnapshotAttachments(
    Map<String, List<Map<String, Object?>>> snapshot,
    Map<String, String> replacements,
  ) => _rebaseSnapshotAttachments(snapshot, replacements);

  Future<void> clearData() => transaction(() async {
    await customStatement('DELETE FROM entries');
    await customStatement('DELETE FROM vehicles');
    await customStatement('DELETE FROM budgets');
    await customStatement('DELETE FROM expense_categories WHERE built_in = 0');
    markTablesUpdated(allTables);
  });

  Selectable<QueryRow> _query(
    String sql, [
    List<Object?> args = const [],
    Set<ResultSetImplementation>? reads,
  ]) => customSelect(
    sql,
    variables: args.map(_variable).toList(),
    readsFrom: reads ?? const {},
  );

  Future<void> _upsert(
    String table,
    Map<String, Object?> fields,
    List<String> keys,
  ) {
    final changes = fields.keys
        .where((column) => !keys.contains(column) && column != 'created_at')
        .map((column) => '$column = excluded.$column')
        .join(', ');
    return customStatement('''
      INSERT INTO $table (${fields.keys.join(', ')}) VALUES (${_placeholders(fields.length)})
      ON CONFLICT (${keys.join(', ')}) DO UPDATE SET $changes
    ''', fields.values.toList());
  }
}

String _placeholders(int count) => List.filled(count, '?').join(', ');

Variable _variable(Object? value) => switch (value) {
  int number => Variable<int>(number),
  double number => Variable<double>(number),
  String value => Variable<String>(value),
  null => const Variable<String>(null),
  _ => throw ArgumentError.value(value),
};

DateTime _instant(int epoch) =>
    DateTime.fromMillisecondsSinceEpoch(epoch, isUtc: true).toLocal();

String? _calendar(DateTime? date) => date == null
    ? null
    : "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";

DateTime? _parseCalendar(String? value) =>
    value == null ? null : DateTime.parse(value);

DateTime _addDays(DateTime date, int days) =>
    DateTime(date.year, date.month, date.day + days);

int? _scaled(double? value) {
  if (value == null) return null;
  if (!value.isFinite || value < 0 || value > 1000000000) {
    throw const GarageValidationException(
      'Enter a valid non-negative measurement.',
    );
  }
  return (value * 1000).round();
}

double? _unscale(int? value) => value == null ? null : value / 1000;

String _currency(String value) {
  final normalized = value.trim().toUpperCase();
  if (!RegExp(r'^[A-Z]{3}$').hasMatch(normalized)) {
    throw const GarageValidationException(
      'Enter a valid three-letter currency code.',
    );
  }
  return normalized;
}

const _selectVehicles = '''
SELECT v.*, a.path AS image_path,
  coalesce((SELECT o.reading FROM entries e JOIN odometer_readings o ON o.entry_id = e.id
    WHERE e.vehicle_id = v.id ORDER BY e.recorded_at DESC, e.id DESC LIMIT 1), v.initial_odometer) AS current_odometer
FROM vehicles v LEFT JOIN attachments a ON a.vehicle_id = v.id AND a.role = 'vehicleImage'
''';

Vehicle _vehicle(QueryRow row) => Vehicle(
  id: row.read('id'),
  name: row.read('name'),
  type: VehicleType.values.byName(row.read('type')),
  fuelType: FuelType.values.byName(row.read('fuel_type')),
  manufacturer: row.read('manufacturer'),
  model: row.read('model'),
  variant: row.read('variant'),
  registration: row.read('registration'),
  transmission: row.read('transmission'),
  color: row.read('color'),
  notes: row.read('notes'),
  year: row.readNullable('year'),
  purchaseMinor: row.readNullable('purchase_minor'),
  purchaseCurrency: row.read('purchase_currency'),
  purchasedAt: _parseCalendar(row.readNullable('purchased_at')),
  initialOdometer: _unscale(row.read('initial_odometer'))!,
  currentOdometer: _unscale(row.read('current_odometer'))!,
  tankCapacity: _unscale(row.readNullable('tank_capacity')),
  batteryCapacity: _unscale(row.readNullable('battery_capacity')),
  imagePath: row.readNullable('image_path'),
  archived: row.read<int>('archived') != 0,
);

RecurringExpense _template(QueryRow row) => RecurringExpense(
  id: row.read('id'),
  vehicleId: row.read('vehicle_id'),
  categoryId: row.read('category_id'),
  title: row.read('title'),
  currency: row.read('currency'),
  amountMinor: row.read('amount_minor'),
  intervalDays: row.read('interval_days'),
  nextDue: _parseCalendar(row.read('next_due'))!,
);
