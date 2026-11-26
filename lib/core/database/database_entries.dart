part of 'app_database.dart';

const _selectEntries = '''
SELECT e.*, o.reading, o.is_reset, l.category_id,
  coalesce(l.amount_minor, w.purchase_minor) AS amount_minor,
  coalesce(l.currency, w.currency, 'INR') AS currency,
  coalesce(f.quantity, c.quantity) AS quantity,
  coalesce(f.full_tank, c.battery_after = 100, 0) AS full,
  coalesce(f.missed_refill, c.missed_charge, 0) AS missed,
  w.related_service_id, w.related_document_id,
  a.path AS attachment_path, ar.path AS receipt_path, aw.path AS warranty_path
FROM entries e
LEFT JOIN odometer_readings o ON o.entry_id = e.id
LEFT JOIN expense_ledger l ON l.entry_id = e.id
LEFT JOIN fuel_entries f ON f.entry_id = e.id
LEFT JOIN charging_entries c ON c.entry_id = e.id
LEFT JOIN warranties w ON w.entry_id = e.id
LEFT JOIN attachments a ON a.owner_id = e.id AND a.role = 'primary' AND a.entry_id IS NOT NULL
LEFT JOIN attachments ar ON ar.owner_id = e.id AND ar.role = 'receipt'
LEFT JOIN attachments aw ON aw.owner_id = e.id AND aw.role = 'warranty'
''';

Entry _entry(QueryRow row) {
  final details = _details(row.read('details'));
  const links = {
    'receipt_path': 'receiptPath',
    'warranty_path': 'warrantyPath',
    'related_service_id': 'relatedService',
    'related_document_id': 'relatedDocument',
  };
  for (final link in links.entries) {
    final value = row.readNullable<String>(link.key);
    if (value != null) details[link.value] = value;
  }
  final sourceId = row.readNullable<String>('source_id');
  if (sourceId != null) details['sourceId'] = sourceId;
  return Entry(
    id: row.read('id'),
    kind: EntryKind.values.byName(row.read('kind')),
    date: _instant(row.read('recorded_at')),
    vehicleId: row.readNullable('vehicle_id'),
    title: row.read('title'),
    notes: row.read('notes'),
    currency: row.read('currency'),
    categoryId: row.readNullable('category_id'),
    attachmentPath: row.readNullable('attachment_path'),
    amountMinor: row.readNullable('amount_minor'),
    odometer: _unscale(row.readNullable('reading')),
    quantity: _unscale(row.readNullable('quantity')),
    full: row.read<int>('full') != 0,
    missed: row.read<int>('missed') != 0,
    reset: row.readNullable<int>('is_reset') == 1,
    completed: row.read<int>('completed') != 0,
    dueDate: _parseCalendar(row.readNullable('due_date')),
    dueOdometer: _unscale(row.readNullable('due_odometer')),
    details: Map.unmodifiable(details),
  );
}

Map<String, String> _details(String value) {
  final decoded = jsonDecode(value);
  if (decoded is! Map<String, dynamic> ||
      decoded.values.any((value) => value is! String)) {
    throw const FormatException('Invalid activity details.');
  }
  return Map<String, String>.from(decoded);
}

(String, List<Object?>) _entryConditions(
  EntryFilter filter, {
  bool dates = true,
  bool ledger = true,
}) {
  final parts = <String>[];
  final args = <Object?>[];
  void condition(String sql, Object? value) {
    parts.add(sql);
    args.add(value);
  }

  if (filter.vehicleId case final id?) condition('e.vehicle_id = ?', id);
  if (filter.kinds case final kinds? when kinds.isNotEmpty) {
    parts.add('e.kind IN (${_placeholders(kinds.length)})');
    args.addAll(kinds.map((kind) => kind.name));
  }
  if (dates) {
    final field = filter.useDueDate ? 'e.due_date' : 'e.recorded_at';
    if (filter.start case final start?) {
      condition(
        '$field >= ?',
        filter.useDueDate ? _calendar(start) : start.millisecondsSinceEpoch,
      );
    }
    if (filter.end case final end?) {
      condition(
        '$field < ?',
        filter.useDueDate ? _calendar(end) : end.millisecondsSinceEpoch,
      );
    }
  }
  if (ledger) {
    if (filter.categoryId case final id?) condition('l.category_id = ?', id);
    if (filter.currency case final currency?) {
      condition('l.currency = ?', currency);
    }
  }
  if (filter.completed case final completed?) {
    condition('e.completed = ?', completed ? 1 : 0);
  }
  final search = filter.search.trim();
  if (search.isNotEmpty) {
    condition(
      '''instr(lower(e.title || ' ' || e.notes || ' ' || e.details || ' ' || e.kind ||
      ' ' || coalesce((SELECT name || ' ' || registration FROM vehicles WHERE id = e.vehicle_id), '')), lower(?)) > 0''',
      search,
    );
  }
  return (parts.isEmpty ? '1' : parts.join(' AND '), args);
}

extension _Entries on AppDatabase {
  Selectable<QueryRow> _entryPage(EntryFilter filter) {
    final (where, args) = _entryConditions(filter);
    final order = filter.newestFirst ? 'DESC' : 'ASC';
    final dueOrder = filter.useDueDate
        ? 'e.due_date IS NULL, e.due_date $order,'
        : '';
    return _query(
      '''
      $_selectEntries WHERE $where
      ORDER BY $dueOrder e.recorded_at $order, e.id $order LIMIT ? OFFSET ?
    ''',
      [
        ...args,
        filter.limit.clamp(1, 1000),
        filter.offset.clamp(0, 2147483647),
      ],
      {
        entries,
        odometerReadings,
        expenseLedger,
        fuelEntries,
        chargingEntries,
        attachments,
        warranties,
        vehicles,
      },
    );
  }

  Future<void> _saveEntry(Entry entry, {String? generatedBy}) async {
    if (entry.id.isEmpty ||
        (entry.id.startsWith('source:') &&
            generatedBy == null &&
            entry.kind != EntryKind.reminder)) {
      throw const GarageValidationException(
        'This record could not be identified.',
      );
    }
    final existing = await getEntry(entry.id);
    if (existing != null && existing.kind != entry.kind) {
      throw const GarageValidationException(
        'An existing record uses this identifier.',
        reason: GarageValidationReason.duplicate,
      );
    }
    final kind = entry.kind;
    final vehicleId = entry.vehicleId;
    if (vehicleId == null &&
        kind != EntryKind.reminder &&
        kind != EntryKind.document) {
      throw const GarageValidationException(
        'Select a vehicle for this record.',
      );
    }
    final vehicle = vehicleId == null ? null : await getVehicle(vehicleId);
    if (vehicleId != null && vehicle == null) {
      throw const GarageValidationException(
        'This vehicle is no longer available.',
        reason: GarageValidationReason.dependency,
      );
    }
    final reading = _scaled(entry.odometer);
    if (const {
          EntryKind.fuel,
          EntryKind.charging,
          EntryKind.odometer,
          EntryKind.service,
        }.contains(kind) &&
        reading == null) {
      throw const GarageValidationException(
        'Enter an odometer reading.',
        reason: GarageValidationReason.odometer,
      );
    }
    if (entry.reset && (kind != EntryKind.odometer || reading == null)) {
      throw const GarageValidationException(
        'Record an odometer replacement as its own reading.',
        reason: GarageValidationReason.odometer,
      );
    }
    if (kind == EntryKind.reminder &&
        entry.dueDate == null &&
        entry.dueOdometer == null &&
        !entry.completed) {
      throw const GarageValidationException(
        'Choose a due date or target odometer.',
      );
    }
    if (kind == EntryKind.reminder &&
        vehicleId == null &&
        entry.dueOdometer != null) {
      throw const GarageValidationException(
        'Select a vehicle for an odometer reminder.',
      );
    }
    if (const {
          EntryKind.reminder,
          EntryKind.document,
          EntryKind.warranty,
        }.contains(kind) &&
        entry.title.trim().isEmpty) {
      throw const GarageValidationException('Enter a title for this record.');
    }
    if (kind == EntryKind.document &&
        (entry.attachmentPath?.isNotEmpty != true)) {
      throw const GarageValidationException(
        'Choose an image or PDF for this document.',
      );
    }

    final amount = entry.amountMinor;
    final category = switch (kind) {
      EntryKind.fuel => 'fuel',
      EntryKind.charging => 'charging',
      EntryKind.service => 'service',
      EntryKind.expense => entry.categoryId ?? 'other',
      _ => null,
    };
    if ((amount != null && amount < 0) ||
        (kind == EntryKind.expense && (amount == null || amount == 0))) {
      throw const GarageValidationException('Enter a valid amount.');
    }
    if (category != null) await _requireCategory(category);

    final details = Map<String, String>.of(entry.details);
    final receipt = details.remove('receiptPath');
    final certificate = details.remove('warrantyPath');
    final relatedService = _nonempty(details.remove('relatedService'));
    final relatedDocument = _nonempty(details.remove('relatedDocument'));
    details.remove('sourceId');
    final sourceId = generatedBy ?? existing?.details['sourceId'];
    final now = DateTime.now().millisecondsSinceEpoch;
    final timestamp = entry.date.millisecondsSinceEpoch;
    await _upsert(
      'entries',
      {
        'id': entry.id,
        'vehicle_id': vehicleId,
        'kind': kind.name,
        'recorded_at': timestamp,
        'title': entry.title.trim(),
        'notes': entry.notes,
        'due_date': _calendar(entry.dueDate),
        'due_odometer': _scaled(entry.dueOdometer),
        'details': jsonEncode(details),
        'completed': entry.completed ? 1 : 0,
        'source_id': sourceId,
        'created_at': now,
        'updated_at': now,
      },
      ['id'],
    );

    if (reading == null) {
      await customStatement(
        'DELETE FROM odometer_readings WHERE entry_id = ?',
        [entry.id],
      );
    } else {
      await _upsert(
        'odometer_readings',
        {
          'entry_id': entry.id,
          'reading': reading,
          'is_reset': entry.reset ? 1 : 0,
        },
        ['entry_id'],
      );
      await _validateReading(
        vehicle!,
        entry.id,
        timestamp,
        reading,
        entry.reset,
      );
    }
    if (existing?.reset == true) {
      await _verifyOdometer(existing!.vehicleId!);
    }
    if (category != null) {
      await _upsert(
        'expense_ledger',
        {
          'entry_id': entry.id,
          'category_id': category,
          'amount_minor': amount ?? 0,
          'currency': _currency(entry.currency),
        },
        ['entry_id'],
      );
    }

    switch (kind) {
      case EntryKind.fuel:
        var fuel = details['fuelType']?.trim().toLowerCase();
        if (fuel == null || fuel.isEmpty) fuel = vehicle!.fuelType.name;
        await _upsert(
          'fuel_entries',
          {
            'entry_id': entry.id,
            'quantity': _positiveQuantity(entry.quantity),
            'unit': fuel == 'cng' ? 'kg' : 'L',
            'fuel_type': fuel,
            'full_tank': entry.full ? 1 : 0,
            'missed_refill': entry.missed ? 1 : 0,
          },
          ['entry_id'],
        );
      case EntryKind.charging:
        final before = _optionalPercentage(details['batteryBefore']);
        final after = _optionalPercentage(details['batteryAfter']);
        if (before != null && after != null && before > after) {
          throw const GarageValidationException(
            'Battery charge after charging must be at least the starting charge.',
          );
        }
        await _upsert(
          'charging_entries',
          {
            'entry_id': entry.id,
            'quantity': _positiveQuantity(entry.quantity),
            'battery_before': before,
            'battery_after': after,
            'missed_charge': entry.missed ? 1 : 0,
          },
          ['entry_id'],
        );
      case EntryKind.service:
        final labour = _optionalInteger(details['labourMinor']);
        final parts = _optionalInteger(details['partsMinor']);
        await _upsert(
          'service_records',
          {
            'entry_id': entry.id,
            'service_center': details['serviceCenter'] ?? '',
            'labour_minor': labour,
            'parts_minor': parts,
          },
          ['entry_id'],
        );
        await customStatement('DELETE FROM service_parts WHERE entry_id = ?', [
          entry.id,
        ]);
        final items = (details['replacedParts'] ?? '')
            .split(RegExp(r'[,\n]'))
            .map((item) => item.trim())
            .where((item) => item.isNotEmpty)
            .toList();
        for (final (position, item) in items.indexed) {
          await _upsert(
            'service_parts',
            {'entry_id': entry.id, 'position': position, 'part_name': item},
            ['entry_id', 'position'],
          );
        }
      case EntryKind.reminder:
        await _upsert(
          'reminders',
          {
            'entry_id': entry.id,
            'reminder_type': details['reminderType'] ?? '',
            'priority': details['priority'] ?? 'normal',
            'repeat_days': _optionalInteger(details['repeatDays'], minimum: 1),
          },
          ['entry_id'],
        );
      case EntryKind.document:
        final issue = _nonempty(details['issueDate']);
        final issueDate = issue == null ? null : DateTime.tryParse(issue);
        if (issue != null && issueDate == null) {
          throw const GarageValidationException('Enter a valid issue date.');
        }
        await _upsert(
          'documents',
          {
            'entry_id': entry.id,
            'document_type': details['documentType'] ?? '',
            'document_number': details['documentNumber'] ?? '',
            'issue_date': _calendar(issueDate),
            'file_type': details['fileType'] ?? '',
          },
          ['entry_id'],
        );
      case EntryKind.warranty:
        await _verifyLinkedVehicle(
          relatedService,
          vehicleId,
          EntryKind.service,
        );
        await _verifyLinkedVehicle(
          relatedDocument,
          vehicleId,
          EntryKind.document,
        );
        await _upsert(
          'warranties',
          {
            'entry_id': entry.id,
            'manufacturer': details['manufacturer'] ?? '',
            'serial_number': details['serialNumber'] ?? '',
            'warranty_months': _optionalInteger(
              details['warrantyMonths'],
              minimum: 1,
            ),
            'related_service_id': relatedService,
            'related_document_id': relatedDocument,
            'purchase_minor': amount,
            'currency': _currency(entry.currency),
          },
          ['entry_id'],
        );
      case EntryKind.expense:
      case EntryKind.odometer:
        break;
    }

    await _saveAttachment(entry.id, 'primary', entry.attachmentPath);
    await _saveAttachment(entry.id, 'receipt', receipt);
    await _saveAttachment(entry.id, 'warranty', certificate);
    if (const {
      EntryKind.service,
      EntryKind.document,
      EntryKind.warranty,
    }.contains(kind)) {
      await _syncGeneratedReminder(entry);
    }
  }

  Future<void> _syncGeneratedReminder(Entry source) async {
    final id = 'source:${source.id}';
    if (source.details['createReminder'] != 'true' ||
        (source.dueDate == null && source.dueOdometer == null)) {
      await customStatement(
        'DELETE FROM entries WHERE id = ? AND source_id = ? AND completed = 0',
        [id, source.id],
      );
      return;
    }
    final existing = await getEntry(id);
    if (existing != null && existing.details['sourceId'] != source.id) {
      throw const GarageValidationException(
        'The linked reminder identifier is already in use.',
        reason: GarageValidationReason.duplicate,
      );
    }
    final title = switch (source.kind) {
      EntryKind.service => 'Scheduled service',
      EntryKind.document => '${source.title} expiry',
      EntryKind.warranty => '${source.title} warranty expiry',
      _ => source.title,
    };
    final details = <String, String>{...?existing?.details};
    details['reminderType'] = switch (source.kind) {
      EntryKind.service => 'Scheduled service',
      EntryKind.warranty => 'Warranty expiry',
      _ => 'Document expiry',
    };
    final sameDue =
        _calendar(existing?.dueDate) == _calendar(source.dueDate) &&
        existing?.dueOdometer == source.dueOdometer;
    if (!sameDue) details.remove('snoozedUntil');
    await _saveEntry(
      Entry(
        id: id,
        kind: EntryKind.reminder,
        date: existing?.date ?? DateTime.now(),
        vehicleId: source.vehicleId,
        title: title,
        dueDate: source.dueDate,
        dueOdometer: source.dueOdometer,
        completed: sameDue && (existing?.completed ?? false),
        details: details,
      ),
      generatedBy: source.id,
    );
  }

  Future<void> _completeReminder(String id, {DateTime? completedOn}) =>
      transaction(() async {
        final existing = await getEntry(id);
        if (existing == null ||
            existing.kind != EntryKind.reminder ||
            existing.completed) {
          return;
        }
        final finishedAt = completedOn ?? DateTime.now();
        final details = Map<String, String>.of(existing.details)
          ..remove('snoozedUntil');
        await _saveEntry(
          Entry(
            id: id,
            kind: EntryKind.reminder,
            date: finishedAt,
            vehicleId: existing.vehicleId,
            title: existing.title,
            notes: existing.notes,
            dueDate: existing.dueDate,
            dueOdometer: existing.dueOdometer,
            completed: true,
            details: details,
          ),
        );
        final interval = int.tryParse(details['repeatDays'] ?? '');
        if (interval != null && interval > 0) {
          final first = existing.dueDate ?? finishedAt;
          final days = DateTime.utc(
            finishedAt.year,
            finishedAt.month,
            finishedAt.day,
          ).difference(DateTime.utc(first.year, first.month, first.day)).inDays;
          final periods = days < 0 ? 1 : days ~/ interval + 1;
          await _saveEntry(
            Entry(
              id: const Uuid().v4(),
              kind: EntryKind.reminder,
              date: finishedAt,
              vehicleId: existing.vehicleId,
              title: existing.title,
              notes: existing.notes,
              dueDate: _addDays(first, interval * periods),
              details: details,
            ),
          );
        }
        markTablesUpdated({entries, reminders});
      });

  Future<void> _requireCategory(String id) async {
    if (await _query('SELECT 1 FROM expense_categories WHERE id = ?', [
          id,
        ]).getSingleOrNull() ==
        null) {
      throw const GarageValidationException(
        'Select an available expense category.',
        reason: GarageValidationReason.dependency,
      );
    }
  }

  Future<void> _verifyLinkedVehicle(
    String? id,
    String? vehicleId,
    EntryKind kind,
  ) async {
    if (id == null) return;
    final row = await _query(
      'SELECT vehicle_id FROM entries WHERE id = ? AND kind = ?',
      [id, kind.name],
    ).getSingleOrNull();
    if (row == null ||
        (row.data['vehicle_id'] != null &&
            row.data['vehicle_id'] != vehicleId)) {
      throw const GarageValidationException(
        'Choose a related record from this vehicle.',
        reason: GarageValidationReason.dependency,
      );
    }
  }

  Future<void> _validateReading(
    Vehicle vehicle,
    String id,
    int timestamp,
    int reading,
    bool reset,
  ) async {
    final before = await _query(
      '''
      SELECT o.reading FROM entries e JOIN odometer_readings o ON o.entry_id = e.id
      WHERE e.vehicle_id = ? AND (e.recorded_at, e.id) < (?, ?)
      ORDER BY e.recorded_at DESC, e.id DESC LIMIT 1
    ''',
      [vehicle.id, timestamp, id],
    ).getSingleOrNull();
    final minimum =
        before?.read<int>('reading') ?? _scaled(vehicle.initialOdometer)!;
    final next = await _query(
      '''
      SELECT o.reading, o.is_reset FROM entries e JOIN odometer_readings o ON o.entry_id = e.id
      WHERE e.vehicle_id = ? AND (e.recorded_at, e.id) > (?, ?)
      ORDER BY e.recorded_at, e.id LIMIT 1
    ''',
      [vehicle.id, timestamp, id],
    ).getSingleOrNull();
    if ((!reset && reading < minimum) ||
        (next != null &&
            next.read<int>('is_reset') == 0 &&
            reading > next.read<int>('reading'))) {
      throw const GarageValidationException(
        'The reading must fit between surrounding odometer entries. Record a replacement explicitly.',
        reason: GarageValidationReason.odometer,
      );
    }
  }

  Future<void> _verifyOdometer(String vehicleId) async {
    final broken = await _query(
      '''
      WITH readings AS (
        SELECT o.reading, o.is_reset, v.initial_odometer,
          lag(o.reading) OVER (ORDER BY e.recorded_at, e.id) AS previous
        FROM entries e JOIN odometer_readings o ON o.entry_id = e.id
        JOIN vehicles v ON v.id = e.vehicle_id WHERE e.vehicle_id = ?
      ) SELECT 1 FROM readings WHERE is_reset = 0 AND reading < coalesce(previous, initial_odometer) LIMIT 1
    ''',
      [vehicleId],
    ).getSingleOrNull();
    if (broken != null) {
      throw const GarageValidationException(
        'Keep an odometer reset between readings that cannot be joined chronologically.',
        reason: GarageValidationReason.odometer,
      );
    }
  }

  Future<void> _saveAttachment(
    String owner,
    String role,
    String? raw, {
    bool vehicle = false,
  }) async {
    final path = _nonempty(raw);
    if (path == null) {
      await customStatement(
        'DELETE FROM attachments WHERE owner_id = ? AND role = ?',
        [owner, role],
      );
      return;
    }
    _validateAttachmentPath(path);
    await _upsert(
      'attachments',
      {
        'owner_id': owner,
        'role': role,
        'path': path,
        'vehicle_id': vehicle ? owner : null,
        'entry_id': vehicle ? null : owner,
      },
      ['owner_id', 'role'],
    );
  }
}

String? _nonempty(String? value) =>
    value == null || value.trim().isEmpty ? null : value.trim();

int _positiveQuantity(double? number) {
  final quantity = _scaled(number);
  if (quantity == null || quantity <= 0) {
    throw const GarageValidationException(
      'Enter a quantity greater than zero.',
    );
  }
  return quantity;
}

int? _optionalInteger(String? raw, {int minimum = 0}) {
  final value = _nonempty(raw);
  if (value == null) return null;
  final number = int.tryParse(value);
  if (number == null || number < minimum) {
    throw const GarageValidationException('Enter a valid whole number.');
  }
  return number;
}

double? _optionalPercentage(String? raw) {
  final value = _nonempty(raw);
  if (value == null) return null;
  final number = double.tryParse(value);
  if (number == null || !number.isFinite || number < 0 || number > 100) {
    throw const GarageValidationException(
      'Battery percentages must be between 0 and 100.',
    );
  }
  return number;
}

void _validateAttachmentPath(String path) {
  if (path.length > 240 ||
      path.contains(RegExp(r'[:\\\x00-\x1f]')) ||
      path
          .split('/')
          .any((part) => part.isEmpty || part == '.' || part == '..')) {
    throw const GarageValidationException(
      'An attachment has an invalid local file reference.',
    );
  }
}
