import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../core/domain/garage_repository.dart';
import '../../../core/services/attachment_store.dart';
import '../../../core/services/preferences.dart';
import 'record_widgets.dart';

class RecordFormScreen extends StatefulWidget {
  const RecordFormScreen({super.key, this.vehicleId, this.type, this.recordId});

  final String? vehicleId;
  final EntryKind? type;
  final String? recordId;

  @override
  State<RecordFormScreen> createState() => _RecordFormScreenState();
}

class _RecordFormScreenState extends State<RecordFormScreen> {
  final _repository = GetIt.I<GarageRepository>();
  final _preferences = GetIt.I<Preferences>();
  final _form = GlobalKey<FormState>();
  final _fields = <String, TextEditingController>{};
  final _drafts = <String>{};
  late final _vehicleStream = _repository.watchVehicles(includeArchived: true);
  late final _categoryStream = _repository.watchCategories();
  Entry? _original;
  List<Vehicle> _vehicles = [];
  late EntryKind _kind;
  String? _vehicleId;
  String? _category;
  String? _attachment;
  String? _receipt;
  late String _currency;
  FuelType _fuel = FuelType.petrol;
  bool _vehicleInitialized = false;
  bool _loading = false;
  bool _failed = false;
  bool _saving = false;
  bool _full = true;
  bool _missed = false;
  bool _reset = false;
  bool _completed = false;
  bool _createReminder = false;
  bool _unitFirst = true;
  String? _suggestedOdometer;
  DateTime _date = DateTime.now();
  DateTime? _dueDate;
  DateTime? _issueDate;
  final _offsets = <int>{};
  Map<String, String> _details = {};

  TextEditingController _field(String key) =>
      _fields.putIfAbsent(key, TextEditingController.new);
  String _text(String key) => _field(key).text.trim();
  double? _decimal(String key) => double.tryParse(_text(key));
  bool get _charges => _kind == EntryKind.charging;
  bool get _fuelled => _kind == EntryKind.fuel;
  bool get _measured => _fuelled || _charges;
  bool get _shared =>
      _kind == EntryKind.reminder || _kind == EntryKind.document;
  bool get _currencyEnabled =>
      _measured ||
      _kind == EntryKind.expense ||
      _kind == EntryKind.service ||
      _kind == EntryKind.warranty;
  String get _quantityUnit => _charges
      ? 'kWh'
      : _fuel == FuelType.cng
      ? 'kg'
      : _preferences.fuelUnit;
  bool get _convertFuel => _fuelled && _fuel != FuelType.cng;

  @override
  void initState() {
    super.initState();
    _kind = widget.type ?? EntryKind.expense;
    _currency = _preferences.currency;
    _vehicleId = widget.vehicleId ?? _preferences.activeVehicleId;
    _offsets.addAll(_preferences.reminderOffsets);
    if (widget.recordId != null) _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final entry = await _repository.getEntry(widget.recordId!);
      if (!mounted) return;
      if (entry == null) {
        setState(() => _failed = true);
        return;
      }
      _original = entry;
      _kind = entry.kind;
      _vehicleId = entry.vehicleId;
      _vehicleInitialized = true;
      _category = entry.categoryId;
      _currency = entry.currency;
      _attachment = entry.attachmentPath;
      _receipt = entry.details['receiptPath'] ?? entry.details['warrantyPath'];
      _details = Map.of(entry.details);
      _date = entry.date.toLocal();
      _dueDate = entry.dueDate;
      _issueDate = DateTime.tryParse(_details['issueDate'] ?? '');
      _full = entry.full;
      _missed = entry.missed;
      _reset = entry.reset;
      _completed = entry.completed;
      _createReminder = _details['createReminder'] == 'true';
      _fuel =
          FuelType.values
              .where((fuel) => fuel.name == _details['fuelType'])
              .firstOrNull ??
          FuelType.petrol;
      if (_details.containsKey('offsets')) {
        _offsets
          ..clear()
          ..addAll(_details['offsets']!.split(',').map(int.tryParse).nonNulls);
      }
      final quantity = entry.quantity;
      final displayQuantity = quantity == null
          ? null
          : (_convertFuel ? _preferences.toDisplayFuel(quantity) : quantity);
      final amount = entry.amountMinor == null
          ? null
          : entry.amountMinor! / moneyScale(_currency);
      final values = {
        'title': entry.title,
        'notes': entry.notes,
        'amount': amount,
        'odometer': entry.odometer == null
            ? null
            : _preferences.toDisplayDistance(entry.odometer!),
        'dueOdometer': entry.dueOdometer == null
            ? null
            : _preferences.toDisplayDistance(entry.dueOdometer!),
        'quantity': displayQuantity,
        'unitPrice':
            amount != null && displayQuantity != null && displayQuantity > 0
            ? _rounded(amount / displayQuantity, 4)
            : null,
        'labour': _fromMinor(_details['labourMinor']),
        'parts': _fromMinor(_details['partsMinor']),
        for (final key in _textDetailKeys) key: _details[key],
      };
      for (final field in values.entries) {
        _field(field.key).text = field.value?.toString() ?? '';
      }
      // A quantity or unit price edit may recalculate the amount subsequently.
      _unitFirst = false;
    } on Exception {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  double? _fromMinor(String? source) {
    final parsed = int.tryParse(source ?? '');
    return parsed == null ? null : parsed / moneyScale(_currency);
  }

  int? _amountMinor(String key) {
    final amount = _decimal(key);
    return amount == null ? null : (amount * moneyScale(_currency)).round();
  }

  String _rounded(double value, int decimals) =>
      double.parse(value.toStringAsFixed(decimals)).toString();

  void _updatePrice({bool? unitFirst}) {
    _unitFirst = unitFirst ?? _unitFirst;
    final quantity = _decimal('quantity');
    final source = _decimal(_unitFirst ? 'unitPrice' : 'amount');
    final field = _field(_unitFirst ? 'amount' : 'unitPrice');
    if (quantity == null ||
        !quantity.isFinite ||
        quantity <= 0 ||
        source == null ||
        !source.isFinite ||
        source < 0) {
      field.clear();
      return;
    }
    final converted = _unitFirst ? source * quantity : source / quantity;
    if (!converted.isFinite) return;
    final decimals = _unitFirst
        ? moneyScale(_currency).toString().length - 1
        : 4;
    field.text = _rounded(converted, decimals);
  }

  Future<void> _attach({bool receipt = false}) async {
    if (!GetIt.I.isRegistered<AttachmentStore>()) return;
    final method = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(context.recordText('Camera')),
              onTap: () => Navigator.pop(context, 'camera'),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(context.recordText('Photo gallery')),
              onTap: () => Navigator.pop(context, 'gallery'),
            ),
            ListTile(
              leading: const Icon(Icons.file_open_outlined),
              title: Text(context.recordText('Import image or PDF')),
              onTap: () => Navigator.pop(context, 'file'),
            ),
          ],
        ),
      ),
    );
    if (method == null || !mounted) return;
    final store = GetIt.I<AttachmentStore>();
    try {
      final path = method == 'file'
          ? await store.pickDocument()
          : await store.pickImage(camera: method == 'camera', document: true);
      if (path == null) return;
      if (!mounted) {
        await _discard(path);
        return;
      }
      setState(() {
        if (receipt) {
          _receipt = path;
        } else {
          _attachment = path;
        }
        _drafts.add(path);
      });
    } on Exception {
      if (mounted) {
        showRecordMessage(
          context,
          'Could not import the file. Check permissions, storage and the file format.',
        );
      }
    }
  }

  Future<void> _discard(String path) async {
    if (!GetIt.I.isRegistered<AttachmentStore>()) return;
    try {
      await GetIt.I<AttachmentStore>().deleteIfUnreferenced(path, _repository);
    } on Exception {
      // A file cleanup failure must not change the committed database record.
    }
  }

  Map<String, String> _saveDetails(double? quantity, int? amount) {
    final details = Map<String, String>.of(_details);
    for (final key in _textDetailKeys) {
      final value = _text(key);
      if (value.isEmpty) {
        details.remove(key);
      } else {
        details[key] = value;
      }
    }
    void put(String key, Object? value) {
      if (value == null) {
        details.remove(key);
      } else {
        details[key] = value.toString();
      }
    }

    switch (_kind) {
      case EntryKind.fuel:
        details['fuelType'] = _fuel.name;
        details['quantityUnit'] = _fuel == FuelType.cng ? 'kg' : 'L';
      case EntryKind.charging:
        details['quantityUnit'] = 'kWh';
        details.putIfAbsent('chargeType', () => _chargeTypes.first);
      case EntryKind.service:
        details.putIfAbsent('serviceCategory', () => _serviceCategories.first);
        put('labourMinor', _amountMinor('labour'));
        put('partsMinor', _amountMinor('parts'));
      case EntryKind.reminder:
        details.putIfAbsent('reminderType', () => _reminderTypes.first);
        details.putIfAbsent('priority', () => _priorities.first);
        put(
          'offsets',
          (_offsets.toList()..sort((a, b) => b.compareTo(a))).join(','),
        );
        if (_original?.dueDate != _dueDate) details.remove('snoozedUntil');
      case EntryKind.document:
        details.putIfAbsent('documentType', () => _documentTypes.first);
        put('issueDate', _issueDate?.toIso8601String());
        put('fileType', _attachment?.split('.').last.toLowerCase());
      case EntryKind.warranty:
        details.putIfAbsent('warrantyType', () => _warrantyTypes.first);
        put('receiptPath', _receipt);
        details.remove('warrantyPath');
      case EntryKind.expense:
        details.putIfAbsent('paymentMethod', () => _paymentMethods.first);
      case EntryKind.odometer:
        break;
    }
    if (_measured && quantity != null && amount != null) {
      put('unitPrice', amount / moneyScale(_currency) / quantity);
    }
    if (_kind == EntryKind.service ||
        _kind == EntryKind.document ||
        _kind == EntryKind.warranty) {
      put('createReminder', _createReminder);
    }
    return details;
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    if (_kind == EntryKind.document && _attachment == null) {
      showRecordMessage(context, 'Attach a document before saving.');
      return;
    }
    final dueDate = _dueDate;
    final validFrom = _kind == EntryKind.document
        ? _issueDate
        : _kind == EntryKind.warranty
        ? _date
        : null;
    if (dueDate != null &&
        validFrom != null &&
        DateUtils.dateOnly(dueDate.toLocal())
            .isBefore(DateUtils.dateOnly(validFrom.toLocal()))) {
      showRecordMessage(context, 'Expiry must be on or after the start date.');
      return;
    }
    if (_kind == EntryKind.reminder &&
        _dueDate == null &&
        _decimal('dueOdometer') == null) {
      showRecordMessage(context, 'Set a due date or odometer reading.');
      return;
    }
    if ((_kind == EntryKind.reminder || _createReminder) &&
        _dueDate == null &&
        _vehicleId == null) {
      showRecordMessage(context, 'Choose a vehicle for an odometer reminder.');
      return;
    }
    if (_createReminder &&
        _dueDate == null &&
        _decimal('dueOdometer') == null) {
      showRecordMessage(
        context,
        'Set a due date or odometer reading to create a reminder.',
      );
      return;
    }
    final original = _original;
    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final displayQuantity = _decimal('quantity');
    final quantity = displayQuantity == null
        ? null
        : (_convertFuel
              ? _preferences.fromDisplayFuel(displayQuantity)
              : displayQuantity);
    final displayOdometer = _decimal('odometer');
    final displayDueOdometer = _decimal('dueOdometer');
    final amount = _currencyEnabled ? _amountMinor('amount') : null;
    final title = _text('title');
    try {
      await _repository.saveEntry(
        Entry(
          id: original?.id ?? const Uuid().v4(),
          kind: _kind,
          date: _date,
          vehicleId: _vehicleId,
          title: title.isEmpty ? _defaultTitle() : title,
          notes: _text('notes'),
          currency: _currency,
          categoryId: _kind == EntryKind.expense ? _category : null,
          attachmentPath: _attachment,
          amountMinor: amount,
          odometer: displayOdometer == null
              ? null
              : _preferences.fromDisplayDistance(displayOdometer),
          quantity: quantity,
          full: _full && _fuelled,
          missed: _missed && _measured,
          reset: _reset && _kind == EntryKind.odometer,
          completed: _completed,
          dueDate: _dueDate,
          dueOdometer: displayDueOdometer == null
              ? null
              : _preferences.fromDisplayDistance(displayDueOdometer),
          details: _saveDetails(quantity, amount),
        ),
      );
      final kept = {_attachment, _receipt};
      _drafts.removeAll(kept);
      for (final file in [
        original?.attachmentPath,
        original?.details['receiptPath'],
        original?.details['warrantyPath'],
      ].nonNulls) {
        if (!kept.contains(file)) await _discard(file);
      }
      if (!mounted) return;
      showRecordMessage(context, 'Saved');
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(recordRoute(type: _kind, vehicleId: _vehicleId));
      }
    } on GarageValidationException catch (error) {
      if (mounted) showRecordMessage(context, error.message);
    } on Exception {
      if (mounted) {
        showRecordMessage(context, 'Could not save this record. Try again.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String _defaultTitle() => switch (_kind) {
    EntryKind.fuel =>
      _text('station').isEmpty ? 'Fuel refill' : _text('station'),
    EntryKind.charging =>
      _text('location').isEmpty ? 'EV charging' : _text('location'),
    EntryKind.service =>
      _details['serviceCategory'] ?? _serviceCategories.first,
    _ => _kind.label,
  };

  void _selectVehicle(String? id) {
    if (_vehicleId != id) {
      _details.remove('relatedService');
      _details.remove('relatedDocument');
    }
    _vehicleId = id == '' ? null : id;
    final vehicle = _vehicles
        .where((value) => value.id == _vehicleId)
        .firstOrNull;
    if (vehicle != null) {
      _fuel = vehicle.fuelType == FuelType.electric
          ? FuelType.petrol
          : vehicle.fuelType;
      final odometer = _field('odometer');
      if (_original == null &&
          (odometer.text.isEmpty || odometer.text == _suggestedOdometer)) {
        _suggestedOdometer = _rounded(
          _preferences.toDisplayDistance(vehicle.currentOdometer),
          3,
        );
        odometer.text = _suggestedOdometer!;
      }
    }
  }

  void _initializeVehicle() {
    if (_vehicleInitialized) return;
    final eligible = _eligibleVehicles();
    if (eligible.isEmpty && _vehicles.isEmpty) return;
    if (eligible.every((vehicle) => vehicle.id != _vehicleId)) {
      _vehicleId = null;
    }
    _selectVehicle(_vehicleId ?? (_shared ? null : eligible.firstOrNull?.id));
    _vehicleInitialized = true;
  }

  List<Vehicle> _eligibleVehicles() => _vehicles.where((vehicle) {
    if (vehicle.id == _original?.vehicleId) return true;
    if (vehicle.archived) return false;
    if (_fuelled) return !vehicle.isElectric;
    if (_charges) {
      return vehicle.isElectric || vehicle.fuelType == FuelType.hybrid;
    }
    return true;
  }).toList();

  @override
  void dispose() {
    for (final controller in _fields.values) {
      controller.dispose();
    }
    for (final path in _drafts) {
      _discard(path);
    }
    super.dispose();
  }

  RecordInput _input(
    String key,
    String label, {
    bool required = false,
    bool number = false,
    bool integer = false,
    num minimum = 0,
    num? maximum,
    int lines = 1,
    String? suffix,
    ValueChanged<String>? onChanged,
  }) => RecordInput(
    controller: _field(key),
    label: label,
    required: required,
    number: number,
    integer: integer,
    minimum: minimum,
    maximum: maximum,
    lines: lines,
    suffix: suffix,
    onChanged: onChanged,
  );

  RecordChoice<String> _choice(
    String key,
    String label,
    List<String> options,
  ) => RecordChoice<String>(
    label: label,
    value: _details[key] ?? options.first,
    options: {
      for (final option in {...options, ?_details[key]}) option: option,
    },
    onChanged: (value) => setState(() => _details[key] = value!),
  );

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Vehicle>>(
      stream: _vehicleStream,
      builder: (context, snapshot) {
        _vehicles = snapshot.data ?? [];
        if (snapshot.hasData) _initializeVehicle();
        final title = widget.recordId == null ? _kind.addLabel : 'Edit record';
        final vehicles = _eligibleVehicles();
        final waiting =
            _loading || snapshot.connectionState == ConnectionState.waiting;
        final failed = _failed || snapshot.hasError;
        final needsVehicle = vehicles.isEmpty && !_shared;
        return PopScope(
          canPop: !_saving,
          child: RecordFormLayout(
            title: title,
            onSave: waiting || failed || needsVehicle ? null : _save,
            saving: _saving,
            children: [
              if (waiting)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (failed)
                RecordEmpty(
                  icon: Icons.receipt_long_outlined,
                  title: 'Record unavailable',
                  description: 'The record could not be opened.',
                  action: widget.recordId == null
                      ? null
                      : FilledButton(
                          onPressed: _load,
                          child: Text(context.recordText('Retry')),
                        ),
                )
              else if (needsVehicle)
                RecordEmpty(
                  icon: _kind.icon,
                  title: 'No eligible vehicles',
                  description: _charges
                      ? 'Add an electric or hybrid vehicle to log charging.'
                      : _fuelled
                      ? 'Add a fuel-powered vehicle to log refills.'
                      : 'Add a vehicle to start recording its history.',
                  action: FilledButton(
                    onPressed: () => context.push('/vehicles/new'),
                    child: Text(context.recordText('Add vehicle')),
                  ),
                )
              else
                Form(
                  key: _form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: _formFields(context, vehicles),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _formFields(BuildContext context, List<Vehicle> vehicles) {
    final dateLabel = _kind == EntryKind.warranty
        ? 'Purchase date'
        : 'Date and time';
    return [
      RecordChoice<String>(
        label: 'Vehicle',
        value: _vehicleId ?? (_shared ? '' : null),
        required: !_shared,
        options: {
          if (_shared) '': 'Owner-wide',
          for (final vehicle in vehicles) vehicle.id: vehicle.name,
        },
        onChanged: (value) => setState(() => _selectVehicle(value)),
      ),
      if (_kind != EntryKind.reminder && _kind != EntryKind.document)
        RecordDateField(
          label: dateLabel,
          value: _date,
          includeTime: _kind != EntryKind.warranty,
          onChanged: (value) => setState(() => _date = value!),
        ),
      if (_kind != EntryKind.odometer)
        _input(
          'title',
          _kind == EntryKind.warranty
              ? 'Product or part'
              : _kind == EntryKind.expense
              ? 'Description'
              : 'Title',
          required: !_measured && _kind != EntryKind.service,
        ),
      if (_currencyEnabled)
        RecordChoice<String>(
          label: 'Currency',
          value: _currency,
          options: {
            for (final currency in {
              'INR',
              'USD',
              'EUR',
              'GBP',
              'AED',
              'AUD',
              'CAD',
              'JPY',
              'KWD',
              'NZD',
              'SAR',
              'SGD',
              'ZAR',
              _currency,
            })
              currency: currency,
          },
          onChanged: (value) => setState(() {
            _currency = value!;
            if (_measured) _updatePrice();
          }),
        ),
      if (_measured ||
          _kind == EntryKind.odometer ||
          _kind == EntryKind.service)
        _input(
          'odometer',
          'Odometer',
          number: true,
          required: true,
          suffix: _preferences.distanceUnit,
          maximum: 1000000000,
        ),
      ...switch (_kind) {
        EntryKind.fuel => _fuelFields(),
        EntryKind.charging => _chargingFields(context),
        EntryKind.expense => _expenseFields(),
        EntryKind.service => _serviceFields(),
        EntryKind.odometer => _odometerFields(context),
        EntryKind.reminder => _reminderFields(context),
        EntryKind.document => _documentFields(),
        EntryKind.warranty => _warrantyFields(),
      },
      if (_kind != EntryKind.odometer && _kind != EntryKind.reminder)
        _attachmentRow(
          context,
          label: _kind == EntryKind.document
              ? 'Document file'
              : _kind == EntryKind.warranty
              ? 'Warranty certificate'
              : 'Receipt or invoice',
          path: _attachment,
        ),
      if (_kind == EntryKind.warranty)
        _attachmentRow(
          context,
          label: 'Purchase receipt',
          path: _receipt,
          receipt: true,
        ),
      const SizedBox(height: 12),
      _input('notes', 'Notes', lines: 3),
    ];
  }

  List<Widget> _measuredFields() => [
    _input(
      'quantity',
      _charges ? 'Energy consumed' : 'Quantity',
      number: true,
      required: true,
      minimum: 0.001,
      maximum: 1000000,
      suffix: _quantityUnit,
      onChanged: (_) => _updatePrice(),
    ),
    _input(
      'unitPrice',
      'Price per unit',
      number: true,
      maximum: 1000000000,
      suffix: '$_currency/$_quantityUnit',
      onChanged: (_) => _updatePrice(unitFirst: true),
    ),
    _input(
      'amount',
      'Total amount',
      number: true,
      required: true,
      maximum: 100000000000,
      suffix: _currency,
      onChanged: (_) => _updatePrice(unitFirst: false),
    ),
  ];

  List<Widget> _fuelFields() => [
    RecordChoice<FuelType>(
      label: 'Fuel type',
      value: _fuel,
      options: {
        for (final fuel in FuelType.values)
          if (fuel != FuelType.electric) fuel: fuel.label,
      },
      onChanged: (value) => setState(() => _fuel = value!),
    ),
    ..._measuredFields(),
    _input('station', 'Fuel station'),
    Builder(
      builder: (context) => SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(context.recordText('Full tank')),
        subtitle: Text(
          context.recordText(
            _full
                ? 'Mileage can be measured between full refills.'
                : 'Partial refill',
          ),
        ),
        value: _full,
        onChanged: (value) => setState(() => _full = value),
      ),
    ),
    _FuelTankFill(full: _full),
    Builder(
      builder: (context) => SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(context.recordText('Missed a refill')),
        subtitle: Text(
          context.recordText('Mark if a refill happened since the last entry.'),
        ),
        value: _missed,
        onChanged: (value) => setState(() => _missed = value),
      ),
    ),
  ];

  List<Widget> _chargingFields(BuildContext context) => [
    ..._measuredFields(),
    _input('location', 'Charging location'),
    _choice('chargeType', 'Charging type', _chargeTypes),
    _input(
      'batteryBefore',
      'Battery before charging',
      number: true,
      maximum: 100,
      suffix: '%',
    ),
    RecordInput(
      controller: _field('batteryAfter'),
      label: 'Battery after charging',
      number: true,
      maximum: 100,
      suffix: '%',
      validator: (value) {
        final before = _decimal('batteryBefore');
        final after = _decimal('batteryAfter');
        return before != null && after != null && after < before
            ? context.recordText(
                'Enter a level at least as high as the starting level.',
              )
            : null;
      },
    ),
    _input(
      'durationMinutes',
      'Charging duration',
      integer: true,
      maximum: 100000,
      suffix: 'min',
    ),
    SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(context.recordText('Missed a charge')),
      subtitle: Text(
        context.recordText('Mark if a charge happened since the last entry.'),
      ),
      value: _missed,
      onChanged: (value) => setState(() => _missed = value),
    ),
  ];

  List<Widget> _expenseFields() => [
    StreamBuilder<List<ExpenseCategory>>(
      stream: _categoryStream,
      builder: (context, snapshot) {
        final categories = snapshot.data ?? [];
        return RecordChoice<String>(
          label: 'Category',
          value: _category,
          required: true,
          options: {
            for (final category in categories) category.id: category.name,
          },
          onChanged: (value) => setState(() => _category = value),
        );
      },
    ),
    _input(
      'amount',
      'Amount',
      number: true,
      required: true,
      minimum: 1 / moneyScale(_currency),
      maximum: 100000000000,
      suffix: _currency,
    ),
    _choice('paymentMethod', 'Payment method', _paymentMethods),
    _input('vendor', 'Vendor'),
  ];

  List<Widget> _serviceFields() => [
    _choice('serviceCategory', 'Service category', _serviceCategories),
    _input('serviceCenter', 'Service centre'),
    _input(
      'amount',
      'Total service cost',
      number: true,
      required: true,
      maximum: 100000000000,
      suffix: _currency,
    ),
    _input(
      'labour',
      'Labour cost',
      number: true,
      maximum: 100000000000,
      suffix: _currency,
    ),
    _input(
      'parts',
      'Parts cost',
      number: true,
      maximum: 100000000000,
      suffix: _currency,
    ),
    _input('replacedParts', 'Replaced parts', lines: 2),
    _dueField('Next service date'),
    _input(
      'dueOdometer',
      'Next service odometer',
      number: true,
      maximum: 1000000000,
      suffix: _preferences.distanceUnit,
    ),
    _reminderToggle(),
  ];

  List<Widget> _odometerFields(BuildContext context) => [
    SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(context.recordText('Odometer reset or replacement')),
      subtitle: Text(
        context.recordText('Start a new odometer segment with this reading.'),
      ),
      value: _reset,
      onChanged: (value) => setState(() => _reset = value),
    ),
  ];

  List<Widget> _reminderFields(BuildContext context) => [
    _choice('reminderType', 'Reminder type', _reminderTypes),
    _dueField('Due date'),
    _input(
      'dueOdometer',
      'Due odometer',
      number: true,
      maximum: 1000000000,
      suffix: _preferences.distanceUnit,
    ),
    _choice('priority', 'Priority', _priorities),
    _input(
      'repeatDays',
      'Repeat interval',
      integer: true,
      minimum: 1,
      maximum: 36500,
      suffix: context.recordText('days'),
    ),
    Text(
      context.recordText('Notify before the due date'),
      style: Theme.of(context).textTheme.titleSmall,
    ),
    const SizedBox(height: 6),
    Wrap(
      spacing: 8,
      runSpacing: 2,
      children: [
        for (final offset in [30, 15, 7, 3, 1, 0])
          FilterChip(
            label: Text(
              offset == 0
                  ? context.recordText('Due date')
                  : '$offset ${context.recordText('days')}',
            ),
            selected: _offsets.contains(offset),
            onSelected: (selected) => setState(() {
              if (selected) {
                _offsets.add(offset);
              } else {
                _offsets.remove(offset);
              }
            }),
          ),
      ],
    ),
    const SizedBox(height: 16),
    Text(
      context.recordText(
        'Odometer-based reminders depend on current readings. System permissions and battery settings affect notification delivery.',
      ),
    ),
  ];

  List<Widget> _documentFields() => [
    _choice('documentType', 'Document type', _documentTypes),
    _input('documentNumber', 'Document number'),
    RecordDateField(
      label: 'Issue date',
      value: _issueDate,
      clearable: true,
      onChanged: (value) => setState(() => _issueDate = value),
    ),
    _dueField('Expiry date'),
    _reminderToggle(),
  ];

  List<Widget> _warrantyFields() => [
    _choice('warrantyType', 'Warranty type', _warrantyTypes),
    _input('manufacturer', 'Manufacturer'),
    _input(
      'amount',
      'Purchase price',
      number: true,
      maximum: 100000000000,
      suffix: _currency,
    ),
    _input(
      'warrantyMonths',
      'Warranty duration',
      integer: true,
      minimum: 1,
      maximum: 1200,
      suffix: 'mo',
      onChanged: (_) {
        final months = int.tryParse(_text('warrantyMonths'));
        if (months == null || months < 1 || months > 1200) return;
        final targetMonth = DateTime(_date.year, _date.month + months);
        final maxDay = DateTime(targetMonth.year, targetMonth.month + 1, 0).day;
        setState(
          () => _dueDate = DateTime(
            targetMonth.year,
            targetMonth.month,
            _date.day.clamp(1, maxDay),
            12,
          ),
        );
      },
    ),
    _dueField('Expiry date'),
    _input('serialNumber', 'Serial number'),
    _input('vendor', 'Vendor details'),
    _relatedRecord(EntryKind.service, 'relatedService', 'Related service'),
    _relatedRecord(EntryKind.document, 'relatedDocument', 'Related document'),
    _reminderToggle(),
  ];

  Widget _relatedRecord(EntryKind kind, String key, String title) => Builder(
    builder: (context) {
      final linked = _details[key];
      return ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(kind.icon),
        title: Text(context.recordText(title)),
        subtitle: linked == null
            ? null
            : FutureBuilder<Entry?>(
                future: _repository.getEntry(linked),
                builder: (context, snapshot) => Text(
                  snapshot.data?.title ?? context.recordText('Linked record'),
                ),
              ),
        trailing: linked == null
            ? const Icon(Icons.add)
            : IconButton(
                tooltip: context.recordText('Clear'),
                onPressed: () => setState(() => _details.remove(key)),
                icon: const Icon(Icons.clear),
              ),
        onTap: () async {
          final filter = EntryFilter(
            vehicleId: _vehicleId,
            kinds: {kind},
            limit: 100,
          );
          final result = await showModalBottomSheet<String>(
            context: context,
            builder: (context) => SafeArea(
              child: FutureBuilder<List<Entry>>(
                future: _repository.pageEntries(filter),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const RecordEmpty(
                      icon: Icons.error_outline,
                      title: 'Records unavailable',
                      description: 'Close this list and try again.',
                    );
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final entries = snapshot.data!;
                  if (entries.isEmpty) {
                    return RecordEmpty(
                      icon: kind.icon,
                      title: 'No records to link',
                      description: 'Add a record before linking it.',
                    );
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: entries.length,
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      return ListTile(
                        title: Text(entry.title),
                        subtitle: Text(formatRecordDate(context, entry.date)),
                        onTap: () => Navigator.pop(context, entry.id),
                      );
                    },
                  );
                },
              ),
            ),
          );
          if (result != null && mounted) setState(() => _details[key] = result);
        },
      );
    },
  );

  Widget _dueField(String label) => RecordDateField(
    label: label,
    value: _dueDate,
    clearable: true,
    onChanged: (value) => setState(() => _dueDate = value),
  );

  Widget _reminderToggle() => Builder(
    builder: (context) => SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(context.recordText('Create reminder')),
      value: _createReminder,
      onChanged: (value) => setState(() => _createReminder = value),
    ),
  );

  Widget _attachmentRow(
    BuildContext context, {
    required String label,
    required String? path,
    bool receipt = false,
  }) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(
      path == null ? Icons.attach_file_outlined : Icons.task_outlined,
    ),
    title: Text(context.recordText(label)),
    subtitle: Text(
      context.recordText(
        path == null ? 'Tap to attach a file' : 'File attached',
      ),
    ),
    onTap: _saving ? null : () => _attach(receipt: receipt),
    trailing: path == null
        ? const Icon(Icons.add)
        : IconButton(
            tooltip: context.recordText('Remove attachment'),
            onPressed: _saving
                ? null
                : () => setState(() {
                    if (receipt) {
                      _receipt = null;
                    } else {
                      _attachment = null;
                    }
                  }),
            icon: const Icon(Icons.clear),
          ),
  );
}

class _FuelTankFill extends StatelessWidget {
  const _FuelTankFill({required this.full});

  final bool full;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 0, 6, 8),
        child: Row(
          children: [
            Icon(
              Icons.local_gas_station_outlined,
              size: 18,
              color: colors.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: ColoredBox(
                  color: colors.surfaceContainerHighest,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: full ? 1 : 0.38),
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 350),
                    curve: Curves.easeOutCubic,
                    builder: (context, level, child) => FractionallySizedBox(
                      widthFactor: level,
                      alignment: AlignmentDirectional.centerStart,
                      child: child,
                    ),
                    child: SizedBox(
                      height: 8,
                      child: ColoredBox(color: colors.primary),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const _textDetailKeys = [
  'station',
  'location',
  'batteryBefore',
  'batteryAfter',
  'durationMinutes',
  'vendor',
  'serviceCenter',
  'replacedParts',
  'repeatDays',
  'documentNumber',
  'manufacturer',
  'serialNumber',
  'warrantyMonths',
];

const _chargeTypes = [
  'Home AC',
  'Public AC',
  'DC fast charging',
  'Workplace',
  'Other',
];
const _paymentMethods = ['Cash', 'UPI', 'Card', 'Bank transfer', 'Other'];
const _priorities = ['Normal', 'High', 'Low'];
const _serviceCategories = [
  'General service',
  'Engine oil change',
  'Oil filter replacement',
  'Air filter replacement',
  'Brake service',
  'Tyre replacement',
  'Wheel alignment',
  'Battery replacement',
  'Coolant replacement',
  'Transmission service',
  'AC service',
  'Chain maintenance',
  'General repair',
  'Custom service',
];
const _reminderTypes = [
  'Custom reminder',
  'Insurance renewal',
  'PUC renewal',
  'Registration renewal',
  'Road tax renewal',
  'Driving licence renewal',
  'Scheduled service',
  'Engine oil change',
  'Tyre replacement',
  'Battery replacement',
  'Warranty expiry',
  'Vehicle loan payment',
];
const _documentTypes = [
  'Registration certificate',
  'Insurance document',
  'PUC certificate',
  'Driving licence',
  'Purchase invoice',
  'Service invoice',
  'Warranty certificate',
  'Tax receipt',
  'Other',
];
const _warrantyTypes = [
  'Vehicle battery',
  'Tyres',
  'Spare parts',
  'Accessories',
  'Extended vehicle warranty',
  'Electronic accessories',
  'Other',
];
