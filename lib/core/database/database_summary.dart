part of 'app_database.dart';

extension _Summaries on AppDatabase {
  Future<GarageSnapshot> _buildSummary(
    EntryFilter filter,
  ) => transaction(() async {
    final (where, args) = _entryConditions(filter);
    final financial = await _query('''
      WITH filtered AS (
        SELECT l.currency, l.amount_minor, l.category_id, c.name AS category_name,
          e.vehicle_id, v.name AS vehicle_name, e.kind,
          strftime('%Y-%m-%d', e.recorded_at / 1000, 'unixepoch', 'localtime') AS day
        FROM expense_ledger l JOIN entries e ON e.id = l.entry_id
        JOIN expense_categories c ON c.id = l.category_id JOIN vehicles v ON v.id = e.vehicle_id
        WHERE $where
      )
      SELECT 'total' AS dimension, currency AS group_key, currency AS label, currency,
        sum(amount_minor) AS amount_minor, count(*) AS count FROM filtered GROUP BY currency
      UNION ALL
      SELECT 'category', category_id, category_name, currency, sum(amount_minor), count(*)
        FROM filtered GROUP BY category_id, currency
      UNION ALL
      SELECT 'vehicle', vehicle_id, vehicle_name, currency, sum(amount_minor), count(*)
        FROM filtered GROUP BY vehicle_id, currency
      UNION ALL
      SELECT 'kind', kind, kind, currency, sum(amount_minor), count(*)
        FROM filtered GROUP BY kind, currency
      UNION ALL
      SELECT 'month', substr(day, 1, 7), substr(day, 1, 7), currency, sum(amount_minor), count(*)
        FROM filtered GROUP BY substr(day, 1, 7), currency
      UNION ALL
      SELECT 'day', day, day, currency, sum(amount_minor), count(*)
        FROM filtered GROUP BY day, currency
      ORDER BY dimension, group_key, currency
    ''', args).get();
    final groups = <String, List<ExpenseBreakdown>>{};
    for (final row in financial) {
      final dimension = row.read<String>('dimension');
      final key = row.read<String>('group_key');
      groups
          .putIfAbsent(dimension, () => [])
          .add(
            ExpenseBreakdown(
              key: key,
              label: dimension == 'kind'
                  ? EntryKind.values.byName(key).label
                  : row.read('label'),
              currency: row.read('currency'),
              amountMinor: row.read('amount_minor'),
              count: row.read('count'),
            ),
          );
    }
    final totals = {
      for (final value in groups['total'] ?? const <ExpenseBreakdown>[])
        value.currency: value.amountMinor,
    };
    final distance = await _summaryDistance(filter);
    final fuel = await _summaryEfficiency(filter, EntryKind.fuel);
    final energy = await _summaryEfficiency(filter, EntryKind.charging);
    final fuelUnits = fuel.map((interval) => interval.unit).toSet();
    return GarageSnapshot(
      totals: Map.unmodifiable(totals),
      categoryTotals: List.unmodifiable(groups['category'] ?? const []),
      monthlyTotals: List.unmodifiable(groups['month'] ?? const []),
      dailyTotals: List.unmodifiable(groups['day'] ?? const []),
      vehicleTotals: List.unmodifiable(groups['vehicle'] ?? const []),
      kindTotals: List.unmodifiable(groups['kind'] ?? const []),
      fuelIntervals: List.unmodifiable(fuel),
      energyIntervals: List.unmodifiable(energy),
      fuelEfficiency: fuelUnits.length == 1 ? _overallEfficiency(fuel) : null,
      fuelEfficiencyUnit: fuelUnits.length == 1 ? fuelUnits.single : null,
      energyEfficiency: _overallEfficiency(energy),
      distance: distance,
      costPerKilometre: Map.unmodifiable({
        if (distance != null && distance > 0)
          for (final total in totals.entries) total.key: total.value / distance,
      }),
      serviceCount: (groups['kind'] ?? const <ExpenseBreakdown>[])
          .where((group) => group.key == 'service')
          .fold<int>(0, (count, group) => count + group.count),
    );
  });

  Future<double?> _summaryDistance(EntryFilter filter) async {
    final (where, args) = _period(filter);
    final row = await _query('''
      WITH readings AS (
        SELECT o.reading, o.is_reset,
          lag(o.reading) OVER (PARTITION BY e.vehicle_id ORDER BY e.recorded_at, e.id) AS previous
        FROM odometer_readings o JOIN entries e ON e.id = o.entry_id WHERE $where
      )
      SELECT sum(reading - previous) AS distance FROM readings
      WHERE is_reset = 0 AND reading >= previous
    ''', args).getSingle();
    return _unscale(row.readNullable('distance'));
  }

  Future<List<EfficiencyInterval>> _summaryEfficiency(
    EntryFilter filter,
    EntryKind kind,
  ) async {
    if (filter.kinds != null &&
        filter.kinds!.isNotEmpty &&
        !filter.kinds!.contains(kind)) {
      return [];
    }
    final (where, args) = _period(filter, includeStart: false);
    final start = filter.start?.millisecondsSinceEpoch;
    final rows = await _query(
      '''
      WITH points AS (
        ${kind == EntryKind.fuel ? _fuelPoints : _chargingPoints}
        WHERE $where
        UNION ALL
        SELECT e.vehicle_id, e.recorded_at, e.id, o.reading,
          0, NULL, NULL, 0, 1, NULL, NULL
        FROM odometer_readings o JOIN entries e ON e.id = o.entry_id
        WHERE o.is_reset = 1 AND $where
      ), with_previous AS (
        SELECT *, lag(fuel_type) OVER timeline AS previous_type, lag(after_charge) OVER timeline AS previous_charge
        FROM points WINDOW timeline AS (PARTITION BY vehicle_id ORDER BY recorded_at, id)
      ), running AS (
        SELECT *,
          sum(CASE WHEN missed = 1 OR fuel_type IS NOT previous_type OR before_charge > previous_charge THEN 1 ELSE 0 END)
            OVER timeline AS segment,
          sum(quantity) OVER timeline AS filled
        FROM with_previous WINDOW timeline AS (
          PARTITION BY vehicle_id ORDER BY recorded_at, id ROWS UNBOUNDED PRECEDING
        )
      ), closed AS (
        SELECT vehicle_id, recorded_at, unit,
          reading - lag(reading) OVER interval AS distance, filled - lag(filled) OVER interval AS consumed
        FROM running WHERE full = 1
        WINDOW interval AS (PARTITION BY vehicle_id, segment ORDER BY recorded_at, id)
      )
      SELECT vehicle_id, recorded_at, unit, distance, consumed FROM closed
      WHERE distance > 0 AND consumed > 0 ${start == null ? '' : 'AND recorded_at >= ?'}
      ORDER BY recorded_at, vehicle_id
    ''',
      [...args, ...args, ?start],
    ).get();
    return rows
        .map(
          (row) => EfficiencyInterval(
            vehicleId: row.read('vehicle_id'),
            unit: row.read('unit'),
            date: _instant(row.read('recorded_at')),
            distance: _unscale(row.read('distance'))!,
            quantity: _unscale(row.read('consumed'))!,
          ),
        )
        .toList(growable: false);
  }
}

const _fuelPoints = '''
SELECT e.vehicle_id, e.recorded_at, e.id, o.reading, f.quantity, f.unit,
  f.fuel_type, f.full_tank AS full, f.missed_refill AS missed,
  NULL AS before_charge, NULL AS after_charge
FROM fuel_entries f JOIN entries e ON e.id = f.entry_id JOIN odometer_readings o ON o.entry_id = e.id
''';

const _chargingPoints = '''
SELECT e.vehicle_id, e.recorded_at, e.id, o.reading, c.quantity, 'kWh' AS unit,
  'electric' AS fuel_type, c.battery_after = 100 AS full, c.missed_charge AS missed,
  c.battery_before AS before_charge, c.battery_after AS after_charge
FROM charging_entries c JOIN entries e ON e.id = c.entry_id JOIN odometer_readings o ON o.entry_id = e.id
''';

(String, List<Object?>) _period(
  EntryFilter filter, {
  bool includeStart = true,
}) {
  final parts = ['1'];
  final args = <Object?>[];
  if (filter.vehicleId case final vehicle?) {
    parts.add('e.vehicle_id = ?');
    args.add(vehicle);
  }
  if (includeStart && filter.start != null) {
    parts.add('e.recorded_at >= ?');
    args.add(filter.start!.millisecondsSinceEpoch);
  }
  if (filter.end case final end?) {
    parts.add('e.recorded_at < ?');
    args.add(end.millisecondsSinceEpoch);
  }
  return (parts.join(' AND '), args);
}

double? _overallEfficiency(List<EfficiencyInterval> intervals) {
  var distance = 0.0;
  var quantity = 0.0;
  for (final interval in intervals) {
    distance += interval.distance;
    quantity += interval.quantity;
  }
  return quantity > 0 ? distance / quantity : null;
}
