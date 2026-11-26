part of 'app_database.dart';

const _snapshotTables = [
  'vehicles',
  'expense_categories',
  'entries',
  'odometer_readings',
  'expense_ledger',
  'fuel_entries',
  'charging_entries',
  'service_records',
  'service_parts',
  'reminders',
  'documents',
  'warranties',
  'attachments',
  'budgets',
  'recurring_expense_templates',
];

extension _Snapshots on AppDatabase {
  Future<Map<String, List<Map<String, Object?>>>> _exportSnapshot() =>
      transaction(() async {
        final snapshot = <String, List<Map<String, Object?>>>{};
        for (final table in _snapshotTables) {
          final records = await _query('SELECT * FROM $table').get();
          snapshot[table] = records
              .map((row) => Map<String, Object?>.of(row.data))
              .toList(growable: false);
        }
        return snapshot;
      });

  void _validateSnapshot(Map<String, List<Map<String, Object?>>> snapshot) {
    if (snapshot.length != _snapshotTables.length ||
        _snapshotTables.any((name) => !snapshot.containsKey(name))) {
      throw const FormatException(
        'The backup uses a different database schema.',
      );
    }
    final allowed = {
      for (final table in allTables) table.actualTableName: table.$columns,
    };
    for (final name in _snapshotTables) {
      final columns = allowed[name]!;
      for (final record in snapshot[name]!) {
        if (record.length != columns.length ||
            columns.any((column) => !record.containsKey(column.name))) {
          throw const FormatException(
            'The backup contains unexpected database fields.',
          );
        }
        for (final column in columns) {
          final value = record[column.name];
          if (value == null && column.$nullable) continue;
          final valid = switch (column.driftSqlType) {
            DriftSqlType.string => value is String,
            DriftSqlType.int => value is int,
            DriftSqlType.bool => value == 0 || value == 1,
            DriftSqlType.double => value is num && value.isFinite,
            _ => false,
          };
          if (!valid) {
            throw const FormatException(
              'The backup contains invalid database values.',
            );
          }
        }
      }
    }

    for (final entry in snapshot['entries']!) {
      _details(entry['details']! as String);
      _verifyCalendar(entry['due_date']);
      final timestamp = entry['recorded_at']! as int;
      if (timestamp.abs() > 8640000000000000) {
        throw const FormatException('The backup contains an invalid date.');
      }
    }
    for (final vehicle in snapshot['vehicles']!) {
      _verifyCalendar(vehicle['purchased_at']);
    }
    for (final document in snapshot['documents']!) {
      _verifyCalendar(document['issue_date']);
    }
    for (final template in snapshot['recurring_expense_templates']!) {
      _verifyCalendar(template['next_due']);
    }
    final categories = {
      for (final record in snapshot['expense_categories']!)
        record['id']: record,
    };
    for (final id in AppDatabase._defaultCategories.keys) {
      if (categories[id]?['built_in'] != 1) {
        throw const FormatException(
          'The backup is missing required expense categories.',
        );
      }
    }
    _snapshotAttachmentReferences(snapshot);
  }

  Future<void> _restoreSnapshot(
    Map<String, List<Map<String, Object?>>> snapshot,
  ) async {
    _validateSnapshot(snapshot);
    await transaction(() async {
      await customStatement('PRAGMA defer_foreign_keys = ON');
      for (final table in _snapshotTables.reversed) {
        await customStatement('DELETE FROM $table');
      }
      final allowed = {
        for (final table in allTables)
          table.actualTableName: table.$columns
              .map((column) => column.name)
              .toList(),
      };
      for (final table in _snapshotTables) {
        final columns = allowed[table]!;
        final sql =
            'INSERT INTO $table (${columns.join(', ')}) VALUES (${_placeholders(columns.length)})';
        final rows = snapshot[table]!;
        for (var offset = 0; offset < rows.length; offset += 500) {
          await batch((insert) {
            for (final row in rows.skip(offset).take(500)) {
              insert.customStatement(sql, [
                for (final name in columns) row[name],
              ]);
            }
          });
        }
      }
      if ((await _query('PRAGMA foreign_key_check').get()).isNotEmpty) {
        throw const FormatException('The backup contains broken record links.');
      }
      await _checkSnapshotRelations();
      final garage = await _query('SELECT id FROM vehicles').get();
      for (final vehicle in garage) {
        await _verifyOdometer(vehicle.read('id'));
      }
      markTablesUpdated(allTables);
    });
  }

  Future<void> _checkSnapshotRelations() async {
    const details = {
      'fuel': 'fuel_entries',
      'charging': 'charging_entries',
      'service': 'service_records',
      'reminder': 'reminders',
      'document': 'documents',
      'warranty': 'warranties',
    };
    for (final detail in details.entries) {
      final violation = await _query(
        '''
        SELECT 1 FROM entries e LEFT JOIN ${detail.value} d ON d.entry_id = e.id
        WHERE (e.kind = ? AND d.entry_id IS NULL) OR (e.kind <> ? AND d.entry_id IS NOT NULL) LIMIT 1
      ''',
        [detail.key, detail.key],
      ).getSingleOrNull();
      if (violation != null) {
        throw const FormatException(
          'The backup contains incomplete activity records.',
        );
      }
    }
    final ledger = await _query('''
      SELECT 1 FROM entries e LEFT JOIN expense_ledger l ON l.entry_id = e.id
      LEFT JOIN odometer_readings o ON o.entry_id = e.id
      LEFT JOIN attachments a ON a.entry_id = e.id AND a.role = 'primary'
      LEFT JOIN entries s ON s.id = e.source_id
      LEFT JOIN warranties w ON w.entry_id = e.id
      LEFT JOIN entries rs ON rs.id = w.related_service_id
      LEFT JOIN entries rd ON rd.id = w.related_document_id
      WHERE (e.kind IN ('fuel','charging','service','expense')) <> (l.entry_id IS NOT NULL)
        OR (e.kind IN ('fuel','charging','service') AND e.kind <> l.category_id)
        OR (e.kind = 'expense' AND l.amount_minor = 0)
        OR (e.kind IN ('fuel','charging','service','odometer') AND o.entry_id IS NULL)
        OR (e.kind <> 'odometer' AND o.is_reset = 1)
        OR (e.kind = 'document' AND a.entry_id IS NULL)
        OR (s.id IS NOT NULL AND (s.kind NOT IN ('fuel','service','document','warranty') OR s.vehicle_id IS NOT e.vehicle_id))
        OR (rs.id IS NOT NULL AND rs.vehicle_id IS NOT e.vehicle_id)
        OR (rd.vehicle_id IS NOT NULL AND rd.vehicle_id IS NOT e.vehicle_id)
      LIMIT 1
    ''').getSingleOrNull();
    if (ledger != null) {
      throw const FormatException(
        'The backup contains inconsistent activity records.',
      );
    }
  }
}

Set<String> _snapshotAttachmentReferences(
  Map<String, List<Map<String, Object?>>> snapshot,
) {
  final attachments = snapshot['attachments'];
  if (attachments == null) {
    throw const FormatException('The backup is missing attachment metadata.');
  }
  final paths = <String>{};
  for (final row in attachments) {
    final path = row['path'];
    if (path is! String) {
      throw const FormatException(
        'The backup contains invalid attachment metadata.',
      );
    }
    _validateAttachmentPath(path);
    paths.add(path);
  }
  return paths;
}

Map<String, List<Map<String, Object?>>> _rebaseSnapshotAttachments(
  Map<String, List<Map<String, Object?>>> snapshot,
  Map<String, String> replacements,
) {
  final paths = _snapshotAttachmentReferences(snapshot);
  if (!paths.every(replacements.containsKey)) {
    throw const FormatException('Some backup attachments cannot be located.');
  }
  return {
    ...snapshot,
    'attachments': [
      for (final row in snapshot['attachments']!)
        {...row, 'path': replacements[row['path']]},
    ],
  };
}

void _verifyCalendar(Object? input) {
  if (input == null) return;
  final date = input is String ? DateTime.tryParse(input) : null;
  if (date == null || _calendar(date) != input) {
    throw const FormatException(
      'The backup contains an invalid calendar date.',
    );
  }
}
