import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../../../core/domain/garage_repository.dart';
import '../../../core/services/attachment_store.dart';
import '../../../core/services/preferences.dart';
import '../../records/presentation/record_widgets.dart';
import 'vehicle_art.dart';

class GarageScreen extends StatefulWidget {
  const GarageScreen({super.key});

  @override
  State<GarageScreen> createState() => _GarageScreenState();
}

class _GarageScreenState extends State<GarageScreen> {
  late final _vehicles = GetIt.I<GarageRepository>().watchVehicles(
    includeArchived: true,
  );
  final _preferences = GetIt.I<Preferences>();
  bool _archived = false;

  Future<void> _setActive(Vehicle vehicle) async {
    try {
      await _preferences.set('activeVehicleId', vehicle.id);
      if (mounted) setState(() {});
    } on StateError {
      if (mounted) {
        showRecordMessage(
          context,
          'Could not update the active vehicle. Try again.',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(context.recordText('My garage')),
        actions: [
          IconButton(
            tooltip: context.recordText('Add vehicle'),
            onPressed: () => context.push('/vehicles/new'),
            icon: const Icon(Icons.add_circle_outline),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: StreamBuilder<List<Vehicle>>(
          stream: _vehicles,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const RecordEmpty(
                icon: Icons.garage_outlined,
                title: 'Garage unavailable',
                description: 'Open the garage again to retry.',
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final vehicles = snapshot.data!
                .where((vehicle) => vehicle.archived == _archived)
                .toList();
            final preferredId = _preferences.activeVehicleId;
            final activeId =
                vehicles.any((vehicle) => vehicle.id == preferredId)
                ? preferredId
                : vehicles.firstOrNull?.id;
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: SegmentedButton<bool>(
                      segments: [
                        ButtonSegment(
                          value: false,
                          icon: const Icon(Icons.directions_car_outlined),
                          label: Text(context.recordText('Vehicles')),
                        ),
                        ButtonSegment(
                          value: true,
                          icon: const Icon(Icons.inventory_2_outlined),
                          label: Text(context.recordText('Archived')),
                        ),
                      ],
                      selected: {_archived},
                      onSelectionChanged: (values) =>
                          setState(() => _archived = values.first),
                    ),
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: reduce
                        ? Duration.zero
                        : const Duration(milliseconds: 220),
                    child: vehicles.isEmpty
                        ? RecordEmpty(
                            key: ValueKey(_archived),
                            icon: Icons.garage_outlined,
                            title: _archived
                                ? 'No archived vehicles'
                                : 'Garage is empty',
                            description: _archived
                                ? 'Archived vehicles and their history appear here.'
                                : 'Add a vehicle to start tracking trips, costs and service.',
                            action: _archived
                                ? null
                                : FilledButton.icon(
                                    onPressed: () =>
                                        context.push('/vehicles/new'),
                                    icon: const Icon(Icons.add),
                                    label: Text(
                                      context.recordText('Add vehicle'),
                                    ),
                                  ),
                          )
                        : ListView.separated(
                            key: ValueKey(_archived),
                            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                            itemCount: vehicles.length,
                            itemBuilder: (context, index) {
                              final vehicle = vehicles[index];
                              return _GarageCard(
                                key: ValueKey(vehicle.id),
                                vehicle: vehicle,
                                active: activeId == vehicle.id,
                                onActive: () => _setActive(vehicle),
                              );
                            },
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 16),
                          ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _GarageCard extends StatelessWidget {
  const _GarageCard({
    super.key,
    required this.vehicle,
    required this.active,
    required this.onActive,
  });

  final Vehicle vehicle;
  final bool active;
  final VoidCallback onActive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Material(
      color: colors.surfaceContainer,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/vehicle/${vehicle.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Hero(
              tag: 'vehicle-art-${vehicle.id}',
              child: SizedBox(height: 166, child: VehicleArt(vehicle: vehicle)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 8, 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(vehicle.name, style: theme.textTheme.titleLarge),
                        const SizedBox(height: 3),
                        Text(
                          [
                            context.recordText(vehicle.type.label),
                            if (vehicle.registration.isNotEmpty)
                              vehicle.registration,
                          ].join(' · '),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!vehicle.archived)
                    IconButton(
                      tooltip: context.recordText(
                        active ? 'Active vehicle' : 'Set as active vehicle',
                      ),
                      onPressed: active ? null : onActive,
                      icon: AnimatedSwitcher(
                        duration: MediaQuery.disableAnimationsOf(context)
                            ? Duration.zero
                            : const Duration(milliseconds: 200),
                        child: Icon(
                          active
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          key: ValueKey(active),
                          color: active ? colors.primary : null,
                        ),
                      ),
                    ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VehicleDetailScreen extends StatefulWidget {
  const VehicleDetailScreen({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  State<VehicleDetailScreen> createState() => _VehicleDetailScreenState();
}

class _VehicleDetailScreenState extends State<VehicleDetailScreen> {
  final _repository = GetIt.I<GarageRepository>();
  final _preferences = GetIt.I<Preferences>();
  late final _vehicles = _repository.watchVehicles(includeArchived: true);
  bool _working = false;

  Future<void> _perform(String action, Vehicle vehicle) async {
    if (action == 'edit') {
      await context.push('/vehicle/${vehicle.id}/edit');
      return;
    }
    if (action == 'delete') {
      final confirmed = await confirmRecordAction(
        context,
        title: 'Delete this vehicle?',
        message: 'Its records, reminders and unshared attachments will be permanently deleted.',
        action: 'Delete',
      );
      if (!confirmed || !mounted) return;
    }
    setState(() => _working = true);
    try {
      switch (action) {
        case 'active':
          await _preferences.set('activeVehicleId', vehicle.id);
        case 'archive':
          await _repository.archiveVehicle(vehicle.id, !vehicle.archived);
          if (!vehicle.archived && _preferences.activeVehicleId == vehicle.id) {
            await _preferences.set('activeVehicleId', null);
          }
        case 'delete':
          final files = await _vehicleFiles(vehicle);
          await _repository.deleteVehicle(vehicle.id);
          if (_preferences.activeVehicleId == vehicle.id) {
            await _preferences.set('activeVehicleId', null);
          }
          for (final file in files) {
            await _discardFile(file, _repository);
          }
          if (mounted) {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/garage');
            }
          }
      }
    } on Exception {
      if (mounted) {
        showRecordMessage(context, 'Could not update the vehicle. Try again.');
      }
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<Set<String>> _vehicleFiles(Vehicle vehicle) async {
    final files = <String>{?vehicle.imagePath};
    const pageSize = 250;
    for (var offset = 0; ; offset += pageSize) {
      final entries = await _repository.pageEntries(
        EntryFilter(vehicleId: vehicle.id, limit: pageSize, offset: offset),
      );
      for (final entry in entries) {
        files.addAll([
          ?entry.attachmentPath,
          ?entry.details['receiptPath'],
          ?entry.details['warrantyPath'],
        ]);
      }
      if (entries.length < pageSize) return files;
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Vehicle>>(
      stream: _vehicles,
      builder: (context, snapshot) {
        final vehicle = snapshot.data
            ?.where((item) => item.id == widget.vehicleId)
            .firstOrNull;
        if (vehicle == null) {
          return Scaffold(
            appBar: AppBar(title: Text(context.recordText('Vehicle'))),
            body: snapshot.connectionState == ConnectionState.waiting
                ? const Center(child: CircularProgressIndicator())
                : const RecordEmpty(
                    icon: Icons.no_crash_outlined,
                    title: 'Vehicle unavailable',
                    description: 'The vehicle could not be opened.',
                  ),
          );
        }
        final vehicleName = [
          vehicle.manufacturer,
          vehicle.model,
          vehicle.variant,
        ].where((value) => value.isNotEmpty).join(' ');
        final colors = Theme.of(context).colorScheme;
        final number = NumberFormat.decimalPattern(
          Localizations.localeOf(context).toLanguageTag(),
        )..maximumFractionDigits = 1;
        return Scaffold(
          appBar: AppBar(
            title: Text(vehicle.name),
            actions: [
              if (_working)
                const Padding(
                  padding: EdgeInsets.all(14),
                  child: SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              else
                PopupMenuButton<String>(
                  onSelected: (value) => _perform(value, vehicle),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Text(context.recordText('Edit vehicle')),
                    ),
                    if (!vehicle.archived &&
                        _preferences.activeVehicleId != vehicle.id)
                      PopupMenuItem(
                        value: 'active',
                        child: Text(
                          context.recordText('Set as active vehicle'),
                        ),
                      ),
                    PopupMenuItem(
                      value: 'archive',
                      child: Text(
                        context.recordText(
                          vehicle.archived ? 'Restore' : 'Archive',
                        ),
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Text(context.recordText('Delete')),
                    ),
                  ],
                ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  children: [
                    Hero(
                      tag: 'vehicle-art-${vehicle.id}',
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: ColoredBox(
                          color: colors.surfaceContainer,
                          child: SizedBox(
                            height: 206,
                            child: VehicleArt(vehicle: vehicle),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                vehicleName.isEmpty
                                    ? context.recordText(vehicle.type.label)
                                    : vehicleName,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              if (vehicle.registration.isNotEmpty)
                                Text(vehicle.registration),
                            ],
                          ),
                        ),
                        if (vehicle.archived)
                          Chip(label: Text(context.recordText('Archived'))),
                      ],
                    ),
                    const SizedBox(height: 14),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.speed_outlined),
                      title: Text(context.recordText('Current odometer')),
                      subtitle: TweenAnimationBuilder<double>(
                        tween: Tween(
                          begin: 0,
                          end: _preferences.toDisplayDistance(
                            vehicle.currentOdometer,
                          ),
                        ),
                        duration: MediaQuery.disableAnimationsOf(context)
                            ? Duration.zero
                            : const Duration(milliseconds: 620),
                        builder: (context, value, child) => Text(
                          '${number.format(value)} ${_preferences.distanceUnit}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push(
                        recordRoute(
                          type: EntryKind.odometer,
                          vehicleId: vehicle.id,
                        ),
                      ),
                    ),
                    const Divider(),
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      children: [
                        TextButton.icon(
                          onPressed: () =>
                              context.push(recordRoute(vehicleId: vehicle.id)),
                          icon: const Icon(Icons.history),
                          label: Text(context.recordText('Vehicle history')),
                        ),
                        TextButton.icon(
                          onPressed: () => context.push(
                            Uri(
                              path: '/insights',
                              queryParameters: {'vehicle': vehicle.id},
                            ).toString(),
                          ),
                          icon: const Icon(Icons.insights_outlined),
                          label: Text(context.recordText('Vehicle insights')),
                        ),
                      ],
                    ),
                    for (final kind in EntryKind.values)
                      if ((kind != EntryKind.fuel || !vehicle.isElectric) &&
                          (kind != EntryKind.charging ||
                              vehicle.isElectric ||
                              vehicle.fuelType == FuelType.hybrid))
                        ListTile(
                          leading: Icon(kind.icon),
                          title: Text(context.recordText(kind.plural)),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push(
                            recordRoute(type: kind, vehicleId: vehicle.id),
                          ),
                        ),
                    const SizedBox(height: 8),
                    const Divider(),
                    ExpansionTile(
                      title: Text(context.recordText('Vehicle details')),
                      leading: const Icon(Icons.info_outline),
                      tilePadding: EdgeInsets.zero,
                      expandedCrossAxisAlignment: CrossAxisAlignment.start,
                      expansionAnimationStyle:
                          MediaQuery.disableAnimationsOf(context)
                          ? AnimationStyle.noAnimation
                          : null,
                      children: [
                        for (final item in <String, String>{
                          'Vehicle type': context.recordText(
                            vehicle.type.label,
                          ),
                          'Fuel type': context.recordText(
                            vehicle.fuelType.label,
                          ),
                          if (vehicle.year case final year?)
                            'Manufacturing year': year.toString(),
                          if (vehicle.transmission.isNotEmpty)
                            'Transmission': vehicle.transmission,
                          if (vehicle.color.isNotEmpty) 'Colour': vehicle.color,
                          if (vehicle.purchasedAt case final date?)
                            'Purchase date': formatRecordDate(context, date),
                          if (vehicle.purchaseMinor case final amount?)
                            'Purchase price': formatRecordMoney(
                              context,
                              amount,
                              vehicle.purchaseCurrency,
                            ),
                          'Initial odometer':
                              '${number.format(_preferences.toDisplayDistance(vehicle.initialOdometer))} ${_preferences.distanceUnit}',
                          if (vehicle.tankCapacity case final capacity?)
                            'Tank capacity': vehicle.fuelType == FuelType.cng
                                ? '${number.format(capacity)} kg'
                                : '${number.format(_preferences.toDisplayFuel(capacity))} ${_preferences.fuelUnit}',
                          if (vehicle.batteryCapacity case final kWh?)
                            'Battery capacity': '${number.format(kWh)} kWh',
                          if (vehicle.notes.isNotEmpty) 'Notes': vehicle.notes,
                        }.entries)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            title: Text(context.recordText(item.key)),
                            subtitle: Text(item.value),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class VehicleFormScreen extends StatefulWidget {
  const VehicleFormScreen({super.key, this.vehicleId});

  final String? vehicleId;

  @override
  State<VehicleFormScreen> createState() => _VehicleFormScreenState();
}

class _VehicleFormScreenState extends State<VehicleFormScreen> {
  final _repository = GetIt.I<GarageRepository>();
  final _preferences = GetIt.I<Preferences>();
  final _form = GlobalKey<FormState>();
  final _fields = <String, TextEditingController>{};
  final _drafts = <String>{};
  Vehicle? _original;
  VehicleType _type = VehicleType.car;
  FuelType _fuel = FuelType.petrol;
  DateTime? _purchased;
  String? _photo;
  bool _loading = false;
  bool _failed = false;
  bool _saving = false;

  TextEditingController _field(String key) =>
      _fields.putIfAbsent(key, TextEditingController.new);
  String _text(String key) => _field(key).text.trim();
  double? _decimal(String key) => double.tryParse(_text(key));
  bool get _electric =>
      _type == VehicleType.electricCar ||
      _type == VehicleType.electricTwoWheeler;
  String get _purchaseCurrency =>
      _original?.purchaseCurrency ?? _preferences.currency;

  @override
  void initState() {
    super.initState();
    if (widget.vehicleId != null) _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final vehicle = await _repository.getVehicle(widget.vehicleId!);
      if (!mounted) return;
      if (vehicle == null) {
        setState(() => _failed = true);
        return;
      }
      _original = vehicle;
      _type = vehicle.type;
      _fuel = vehicle.fuelType;
      _purchased = vehicle.purchasedAt;
      _photo = vehicle.imagePath;
      final values = {
        'Vehicle nickname': vehicle.name,
        'Manufacturer': vehicle.manufacturer,
        'Model': vehicle.model,
        'Variant': vehicle.variant,
        'Registration number': vehicle.registration,
        'Transmission': vehicle.transmission,
        'Colour': vehicle.color,
        'Notes': vehicle.notes,
        'Manufacturing year': vehicle.year,
        'Purchase price': vehicle.purchaseMinor == null
            ? null
            : vehicle.purchaseMinor! / moneyScale(vehicle.purchaseCurrency),
        'Initial odometer': _preferences.toDisplayDistance(
          vehicle.initialOdometer,
        ),
        'Current odometer': _preferences.toDisplayDistance(
          vehicle.currentOdometer,
        ),
        'Tank capacity': vehicle.tankCapacity == null
            ? null
            : vehicle.fuelType == FuelType.cng
            ? vehicle.tankCapacity
            : _preferences.toDisplayFuel(vehicle.tankCapacity!),
        'Battery capacity': vehicle.batteryCapacity,
      };
      for (final field in values.entries) {
        _field(field.key).text = field.value?.toString() ?? '';
      }
    } on Exception {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _selectImage() async {
    if (!GetIt.I.isRegistered<AttachmentStore>()) return;
    final camera = await showModalBottomSheet<bool>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(context.recordText('Camera')),
              onTap: () => Navigator.pop(context, true),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(context.recordText('Photo gallery')),
              onTap: () => Navigator.pop(context, false),
            ),
          ],
        ),
      ),
    );
    if (camera == null || !mounted) return;
    try {
      final path = await GetIt.I<AttachmentStore>().pickImage(camera: camera);
      if (path == null) return;
      if (!mounted) {
        await _discardFile(path, _repository);
        return;
      }
      setState(() {
        _photo = path;
        _drafts.add(path);
      });
    } on Exception {
      if (mounted) {
        showRecordMessage(
          context,
          'Could not import the image. Check device permissions and storage.',
        );
      }
    }
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final original = _original;
    final id = original?.id ?? const Uuid().v4();
    final initial =
        original?.initialOdometer ??
        _preferences.fromDisplayDistance(_decimal('Initial odometer') ?? 0);
    final currentInput = _decimal('Current odometer');
    final current =
        original?.currentOdometer ??
        (currentInput == null
            ? initial
            : _preferences.fromDisplayDistance(currentInput));
    final tank = _decimal('Tank capacity');
    try {
      await _repository.saveVehicle(
        Vehicle(
          id: id,
          name: _text('Vehicle nickname'),
          type: _type,
          fuelType: _electric ? FuelType.electric : _fuel,
          manufacturer: _text('Manufacturer'),
          model: _text('Model'),
          variant: _text('Variant'),
          registration: _text('Registration number'),
          transmission: _text('Transmission'),
          color: _text('Colour'),
          notes: _text('Notes'),
          year: int.tryParse(_text('Manufacturing year')),
          purchaseCurrency: _purchaseCurrency,
          purchaseMinor: _decimal('Purchase price') == null
              ? null
              : (_decimal('Purchase price')! * moneyScale(_purchaseCurrency))
                    .round(),
          purchasedAt: _purchased,
          initialOdometer: initial,
          currentOdometer: current,
          tankCapacity: _electric || tank == null
              ? null
              : _fuel == FuelType.cng
              ? tank
              : _preferences.fromDisplayFuel(tank),
          batteryCapacity: _decimal('Battery capacity'),
          imagePath: _photo,
          archived: original?.archived ?? false,
        ),
      );
      final photo = _photo;
      if (photo != null) _drafts.remove(photo);
      if (original?.imagePath case final path? when path != photo) {
        await _discardFile(path, _repository);
      }
      if (_preferences.activeVehicleId == null &&
          !(original?.archived ?? false)) {
        try {
          await _preferences.set('activeVehicleId', id);
        } on StateError {
          // An unavailable settings write does not undo the saved vehicle.
        }
      }
      if (!mounted) return;
      showRecordMessage(context, 'Saved');
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/');
      }
    } on GarageValidationException catch (error) {
      if (mounted) showRecordMessage(context, error.message);
    } on Exception {
      if (mounted) {
        showRecordMessage(context, 'Could not save the vehicle. Try again.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    for (final controller in _fields.values) {
      controller.dispose();
    }
    for (final path in _drafts) {
      _discardFile(path, _repository);
    }
    super.dispose();
  }

  RecordInput _input(
    String label, {
    bool required = false,
    bool number = false,
    bool integer = false,
    num minimum = 0,
    num? maximum,
    String? suffix,
    int lines = 1,
  }) => RecordInput(
    controller: _field(label),
    label: label,
    required: required,
    number: number,
    integer: integer,
    minimum: minimum,
    maximum: maximum,
    suffix: suffix,
    lines: lines,
  );

  @override
  Widget build(BuildContext context) {
    final title = widget.vehicleId == null ? 'Add vehicle' : 'Edit vehicle';
    final preview = Vehicle(
      id: _original?.id ?? 'draft',
      name: '',
      type: _type,
      imagePath: _photo,
    );
    return PopScope(
      canPop: !_saving,
      child: RecordFormLayout(
        title: title,
        onSave: _loading || _failed ? null : _save,
        saving: _saving,
        children: [
          if (_loading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(40),
                child: CircularProgressIndicator(),
              ),
            )
          else if (_failed)
            RecordEmpty(
              icon: Icons.garage_outlined,
              title: 'Vehicle unavailable',
              description: 'The vehicle could not be opened.',
              action: FilledButton(
                onPressed: _load,
                child: Text(context.recordText('Retry')),
              ),
            )
          else
            Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: ColoredBox(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                      child: SizedBox(
                        height: 140,
                        child: VehicleArt(vehicle: preview),
                      ),
                    ),
                  ),
                  Wrap(
                    spacing: 8,
                    children: [
                      TextButton.icon(
                        onPressed: _saving ? null : _selectImage,
                        icon: const Icon(Icons.add_a_photo_outlined),
                        label: Text(context.recordText('Choose vehicle photo')),
                      ),
                      if (_photo != null)
                        TextButton(
                          onPressed: _saving
                              ? null
                              : () => setState(() => _photo = null),
                          child: Text(context.recordText('Remove photo')),
                        ),
                    ],
                  ),
                  _input('Vehicle nickname', required: true),
                  RecordChoice<VehicleType>(
                    label: 'Vehicle type',
                    value: _type,
                    options: {
                      for (final type in VehicleType.values) type: type.label,
                    },
                    onChanged: (value) => setState(() {
                      _type = value!;
                      if (_electric) {
                        _field('Tank capacity').clear();
                        _fuel = FuelType.electric;
                      } else if (_fuel == FuelType.electric) {
                        _fuel = FuelType.petrol;
                      }
                    }),
                  ),
                  if (!_electric)
                    RecordChoice<FuelType>(
                      label: 'Fuel type',
                      value: _fuel,
                      options: {
                        for (final type in FuelType.values)
                          if (type != FuelType.electric) type: type.label,
                      },
                      onChanged: (value) => setState(() {
                        if ((_fuel == FuelType.cng) !=
                            (value == FuelType.cng)) {
                          _field('Tank capacity').clear();
                        }
                        _fuel = value!;
                      }),
                    ),
                  _input('Registration number'),
                  _input('Manufacturer'),
                  _input('Model'),
                  _input('Variant'),
                  _input(
                    'Manufacturing year',
                    integer: true,
                    minimum: 1886,
                    maximum: DateTime.now().year + 1,
                  ),
                  _input('Transmission'),
                  _input('Colour'),
                  RecordDateField(
                    label: 'Purchase date',
                    value: _purchased,
                    clearable: true,
                    onChanged: (value) => setState(() => _purchased = value),
                  ),
                  _input(
                    'Purchase price',
                    number: true,
                    suffix: _purchaseCurrency,
                    maximum: 100000000000,
                  ),
                  if (_original == null) ...[
                    _input(
                      'Initial odometer',
                      number: true,
                      suffix: _preferences.distanceUnit,
                      maximum: 1000000000,
                    ),
                    _input(
                      'Current odometer',
                      number: true,
                      suffix: _preferences.distanceUnit,
                      maximum: 1000000000,
                    ),
                  ],
                  if (_electric || _fuel == FuelType.hybrid)
                    _input(
                      'Battery capacity',
                      number: true,
                      minimum: 0.001,
                      maximum: 10000,
                      suffix: 'kWh',
                    ),
                  if (!_electric)
                    _input(
                      'Tank capacity',
                      number: true,
                      minimum: 0.001,
                      maximum: 100000,
                      suffix: _fuel == FuelType.cng
                          ? 'kg'
                          : _preferences.fuelUnit,
                    ),
                  _input('Notes', lines: 3),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

Future<void> _discardFile(String path, GarageRepository repository) async {
  if (!GetIt.I.isRegistered<AttachmentStore>()) return;
  try {
    await GetIt.I<AttachmentStore>().deleteIfUnreferenced(path, repository);
  } on Exception {
    // The database reference has already been committed.
  }
}
