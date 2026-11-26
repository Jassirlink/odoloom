// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class Vehicles extends Table with TableInfo<Vehicles, VehicleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Vehicles(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(trim(name)) > 0)',
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (type IN (\'car\', \'motorcycle\', \'scooter\', \'electricCar\', \'electricTwoWheeler\', \'other\'))',
  );
  static const VerificationMeta _fuelTypeMeta = const VerificationMeta(
    'fuelType',
  );
  late final GeneratedColumn<String> fuelType = GeneratedColumn<String>(
    'fuel_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (fuel_type IN (\'petrol\', \'diesel\', \'cng\', \'lpg\', \'electric\', \'hybrid\', \'other\'))',
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _variantMeta = const VerificationMeta(
    'variant',
  );
  late final GeneratedColumn<String> variant = GeneratedColumn<String>(
    'variant',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _registrationMeta = const VerificationMeta(
    'registration',
  );
  late final GeneratedColumn<String> registration = GeneratedColumn<String>(
    'registration',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _transmissionMeta = const VerificationMeta(
    'transmission',
  );
  late final GeneratedColumn<String> transmission = GeneratedColumn<String>(
    'transmission',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (year >= 1886)',
  );
  static const VerificationMeta _purchaseMinorMeta = const VerificationMeta(
    'purchaseMinor',
  );
  late final GeneratedColumn<int> purchaseMinor = GeneratedColumn<int>(
    'purchase_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (purchase_minor >= 0)',
  );
  static const VerificationMeta _purchaseCurrencyMeta = const VerificationMeta(
    'purchaseCurrency',
  );
  late final GeneratedColumn<String> purchaseCurrency = GeneratedColumn<String>(
    'purchase_currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (purchase_currency GLOB \'[A-Z][A-Z][A-Z]\')',
  );
  static const VerificationMeta _purchasedAtMeta = const VerificationMeta(
    'purchasedAt',
  );
  late final GeneratedColumn<String> purchasedAt = GeneratedColumn<String>(
    'purchased_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _initialOdometerMeta = const VerificationMeta(
    'initialOdometer',
  );
  late final GeneratedColumn<int> initialOdometer = GeneratedColumn<int>(
    'initial_odometer',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (initial_odometer >= 0)',
  );
  static const VerificationMeta _tankCapacityMeta = const VerificationMeta(
    'tankCapacity',
  );
  late final GeneratedColumn<int> tankCapacity = GeneratedColumn<int>(
    'tank_capacity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (tank_capacity > 0)',
  );
  static const VerificationMeta _batteryCapacityMeta = const VerificationMeta(
    'batteryCapacity',
  );
  late final GeneratedColumn<int> batteryCapacity = GeneratedColumn<int>(
    'battery_capacity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (battery_capacity > 0)',
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT FALSE CHECK (archived IN (0, 1))',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    fuelType,
    manufacturer,
    model,
    variant,
    registration,
    transmission,
    color,
    notes,
    year,
    purchaseMinor,
    purchaseCurrency,
    purchasedAt,
    initialOdometer,
    tankCapacity,
    batteryCapacity,
    archived,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('fuel_type')) {
      context.handle(
        _fuelTypeMeta,
        fuelType.isAcceptableOrUnknown(data['fuel_type']!, _fuelTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_fuelTypeMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manufacturerMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('variant')) {
      context.handle(
        _variantMeta,
        variant.isAcceptableOrUnknown(data['variant']!, _variantMeta),
      );
    } else if (isInserting) {
      context.missing(_variantMeta);
    }
    if (data.containsKey('registration')) {
      context.handle(
        _registrationMeta,
        registration.isAcceptableOrUnknown(
          data['registration']!,
          _registrationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_registrationMeta);
    }
    if (data.containsKey('transmission')) {
      context.handle(
        _transmissionMeta,
        transmission.isAcceptableOrUnknown(
          data['transmission']!,
          _transmissionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transmissionMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('purchase_minor')) {
      context.handle(
        _purchaseMinorMeta,
        purchaseMinor.isAcceptableOrUnknown(
          data['purchase_minor']!,
          _purchaseMinorMeta,
        ),
      );
    }
    if (data.containsKey('purchase_currency')) {
      context.handle(
        _purchaseCurrencyMeta,
        purchaseCurrency.isAcceptableOrUnknown(
          data['purchase_currency']!,
          _purchaseCurrencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseCurrencyMeta);
    }
    if (data.containsKey('purchased_at')) {
      context.handle(
        _purchasedAtMeta,
        purchasedAt.isAcceptableOrUnknown(
          data['purchased_at']!,
          _purchasedAtMeta,
        ),
      );
    }
    if (data.containsKey('initial_odometer')) {
      context.handle(
        _initialOdometerMeta,
        initialOdometer.isAcceptableOrUnknown(
          data['initial_odometer']!,
          _initialOdometerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_initialOdometerMeta);
    }
    if (data.containsKey('tank_capacity')) {
      context.handle(
        _tankCapacityMeta,
        tankCapacity.isAcceptableOrUnknown(
          data['tank_capacity']!,
          _tankCapacityMeta,
        ),
      );
    }
    if (data.containsKey('battery_capacity')) {
      context.handle(
        _batteryCapacityMeta,
        batteryCapacity.isAcceptableOrUnknown(
          data['battery_capacity']!,
          _batteryCapacityMeta,
        ),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      fuelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_type'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      variant: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variant'],
      )!,
      registration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registration'],
      )!,
      transmission: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transmission'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      purchaseMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_minor'],
      ),
      purchaseCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_currency'],
      )!,
      purchasedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchased_at'],
      ),
      initialOdometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}initial_odometer'],
      )!,
      tankCapacity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tank_capacity'],
      ),
      batteryCapacity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_capacity'],
      ),
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Vehicles createAlias(String alias) {
    return Vehicles(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class VehicleRow extends DataClass implements Insertable<VehicleRow> {
  final String id;
  final String name;
  final String type;
  final String fuelType;
  final String manufacturer;
  final String model;
  final String variant;
  final String registration;
  final String transmission;
  final String color;
  final String notes;
  final int? year;
  final int? purchaseMinor;
  final String purchaseCurrency;
  final String? purchasedAt;
  final int initialOdometer;
  final int? tankCapacity;
  final int? batteryCapacity;
  final bool archived;
  final int createdAt;
  final int updatedAt;
  const VehicleRow({
    required this.id,
    required this.name,
    required this.type,
    required this.fuelType,
    required this.manufacturer,
    required this.model,
    required this.variant,
    required this.registration,
    required this.transmission,
    required this.color,
    required this.notes,
    this.year,
    this.purchaseMinor,
    required this.purchaseCurrency,
    this.purchasedAt,
    required this.initialOdometer,
    this.tankCapacity,
    this.batteryCapacity,
    required this.archived,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['fuel_type'] = Variable<String>(fuelType);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['model'] = Variable<String>(model);
    map['variant'] = Variable<String>(variant);
    map['registration'] = Variable<String>(registration);
    map['transmission'] = Variable<String>(transmission);
    map['color'] = Variable<String>(color);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    if (!nullToAbsent || purchaseMinor != null) {
      map['purchase_minor'] = Variable<int>(purchaseMinor);
    }
    map['purchase_currency'] = Variable<String>(purchaseCurrency);
    if (!nullToAbsent || purchasedAt != null) {
      map['purchased_at'] = Variable<String>(purchasedAt);
    }
    map['initial_odometer'] = Variable<int>(initialOdometer);
    if (!nullToAbsent || tankCapacity != null) {
      map['tank_capacity'] = Variable<int>(tankCapacity);
    }
    if (!nullToAbsent || batteryCapacity != null) {
      map['battery_capacity'] = Variable<int>(batteryCapacity);
    }
    map['archived'] = Variable<bool>(archived);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      fuelType: Value(fuelType),
      manufacturer: Value(manufacturer),
      model: Value(model),
      variant: Value(variant),
      registration: Value(registration),
      transmission: Value(transmission),
      color: Value(color),
      notes: Value(notes),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      purchaseMinor: purchaseMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseMinor),
      purchaseCurrency: Value(purchaseCurrency),
      purchasedAt: purchasedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasedAt),
      initialOdometer: Value(initialOdometer),
      tankCapacity: tankCapacity == null && nullToAbsent
          ? const Value.absent()
          : Value(tankCapacity),
      batteryCapacity: batteryCapacity == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryCapacity),
      archived: Value(archived),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory VehicleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      fuelType: serializer.fromJson<String>(json['fuel_type']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      model: serializer.fromJson<String>(json['model']),
      variant: serializer.fromJson<String>(json['variant']),
      registration: serializer.fromJson<String>(json['registration']),
      transmission: serializer.fromJson<String>(json['transmission']),
      color: serializer.fromJson<String>(json['color']),
      notes: serializer.fromJson<String>(json['notes']),
      year: serializer.fromJson<int?>(json['year']),
      purchaseMinor: serializer.fromJson<int?>(json['purchase_minor']),
      purchaseCurrency: serializer.fromJson<String>(json['purchase_currency']),
      purchasedAt: serializer.fromJson<String?>(json['purchased_at']),
      initialOdometer: serializer.fromJson<int>(json['initial_odometer']),
      tankCapacity: serializer.fromJson<int?>(json['tank_capacity']),
      batteryCapacity: serializer.fromJson<int?>(json['battery_capacity']),
      archived: serializer.fromJson<bool>(json['archived']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'fuel_type': serializer.toJson<String>(fuelType),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'model': serializer.toJson<String>(model),
      'variant': serializer.toJson<String>(variant),
      'registration': serializer.toJson<String>(registration),
      'transmission': serializer.toJson<String>(transmission),
      'color': serializer.toJson<String>(color),
      'notes': serializer.toJson<String>(notes),
      'year': serializer.toJson<int?>(year),
      'purchase_minor': serializer.toJson<int?>(purchaseMinor),
      'purchase_currency': serializer.toJson<String>(purchaseCurrency),
      'purchased_at': serializer.toJson<String?>(purchasedAt),
      'initial_odometer': serializer.toJson<int>(initialOdometer),
      'tank_capacity': serializer.toJson<int?>(tankCapacity),
      'battery_capacity': serializer.toJson<int?>(batteryCapacity),
      'archived': serializer.toJson<bool>(archived),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  VehicleRow copyWith({
    String? id,
    String? name,
    String? type,
    String? fuelType,
    String? manufacturer,
    String? model,
    String? variant,
    String? registration,
    String? transmission,
    String? color,
    String? notes,
    Value<int?> year = const Value.absent(),
    Value<int?> purchaseMinor = const Value.absent(),
    String? purchaseCurrency,
    Value<String?> purchasedAt = const Value.absent(),
    int? initialOdometer,
    Value<int?> tankCapacity = const Value.absent(),
    Value<int?> batteryCapacity = const Value.absent(),
    bool? archived,
    int? createdAt,
    int? updatedAt,
  }) => VehicleRow(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    fuelType: fuelType ?? this.fuelType,
    manufacturer: manufacturer ?? this.manufacturer,
    model: model ?? this.model,
    variant: variant ?? this.variant,
    registration: registration ?? this.registration,
    transmission: transmission ?? this.transmission,
    color: color ?? this.color,
    notes: notes ?? this.notes,
    year: year.present ? year.value : this.year,
    purchaseMinor: purchaseMinor.present
        ? purchaseMinor.value
        : this.purchaseMinor,
    purchaseCurrency: purchaseCurrency ?? this.purchaseCurrency,
    purchasedAt: purchasedAt.present ? purchasedAt.value : this.purchasedAt,
    initialOdometer: initialOdometer ?? this.initialOdometer,
    tankCapacity: tankCapacity.present ? tankCapacity.value : this.tankCapacity,
    batteryCapacity: batteryCapacity.present
        ? batteryCapacity.value
        : this.batteryCapacity,
    archived: archived ?? this.archived,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VehicleRow copyWithCompanion(VehiclesCompanion data) {
    return VehicleRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      fuelType: data.fuelType.present ? data.fuelType.value : this.fuelType,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      model: data.model.present ? data.model.value : this.model,
      variant: data.variant.present ? data.variant.value : this.variant,
      registration: data.registration.present
          ? data.registration.value
          : this.registration,
      transmission: data.transmission.present
          ? data.transmission.value
          : this.transmission,
      color: data.color.present ? data.color.value : this.color,
      notes: data.notes.present ? data.notes.value : this.notes,
      year: data.year.present ? data.year.value : this.year,
      purchaseMinor: data.purchaseMinor.present
          ? data.purchaseMinor.value
          : this.purchaseMinor,
      purchaseCurrency: data.purchaseCurrency.present
          ? data.purchaseCurrency.value
          : this.purchaseCurrency,
      purchasedAt: data.purchasedAt.present
          ? data.purchasedAt.value
          : this.purchasedAt,
      initialOdometer: data.initialOdometer.present
          ? data.initialOdometer.value
          : this.initialOdometer,
      tankCapacity: data.tankCapacity.present
          ? data.tankCapacity.value
          : this.tankCapacity,
      batteryCapacity: data.batteryCapacity.present
          ? data.batteryCapacity.value
          : this.batteryCapacity,
      archived: data.archived.present ? data.archived.value : this.archived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('fuelType: $fuelType, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('variant: $variant, ')
          ..write('registration: $registration, ')
          ..write('transmission: $transmission, ')
          ..write('color: $color, ')
          ..write('notes: $notes, ')
          ..write('year: $year, ')
          ..write('purchaseMinor: $purchaseMinor, ')
          ..write('purchaseCurrency: $purchaseCurrency, ')
          ..write('purchasedAt: $purchasedAt, ')
          ..write('initialOdometer: $initialOdometer, ')
          ..write('tankCapacity: $tankCapacity, ')
          ..write('batteryCapacity: $batteryCapacity, ')
          ..write('archived: $archived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    type,
    fuelType,
    manufacturer,
    model,
    variant,
    registration,
    transmission,
    color,
    notes,
    year,
    purchaseMinor,
    purchaseCurrency,
    purchasedAt,
    initialOdometer,
    tankCapacity,
    batteryCapacity,
    archived,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.fuelType == this.fuelType &&
          other.manufacturer == this.manufacturer &&
          other.model == this.model &&
          other.variant == this.variant &&
          other.registration == this.registration &&
          other.transmission == this.transmission &&
          other.color == this.color &&
          other.notes == this.notes &&
          other.year == this.year &&
          other.purchaseMinor == this.purchaseMinor &&
          other.purchaseCurrency == this.purchaseCurrency &&
          other.purchasedAt == this.purchasedAt &&
          other.initialOdometer == this.initialOdometer &&
          other.tankCapacity == this.tankCapacity &&
          other.batteryCapacity == this.batteryCapacity &&
          other.archived == this.archived &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class VehiclesCompanion extends UpdateCompanion<VehicleRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> fuelType;
  final Value<String> manufacturer;
  final Value<String> model;
  final Value<String> variant;
  final Value<String> registration;
  final Value<String> transmission;
  final Value<String> color;
  final Value<String> notes;
  final Value<int?> year;
  final Value<int?> purchaseMinor;
  final Value<String> purchaseCurrency;
  final Value<String?> purchasedAt;
  final Value<int> initialOdometer;
  final Value<int?> tankCapacity;
  final Value<int?> batteryCapacity;
  final Value<bool> archived;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.model = const Value.absent(),
    this.variant = const Value.absent(),
    this.registration = const Value.absent(),
    this.transmission = const Value.absent(),
    this.color = const Value.absent(),
    this.notes = const Value.absent(),
    this.year = const Value.absent(),
    this.purchaseMinor = const Value.absent(),
    this.purchaseCurrency = const Value.absent(),
    this.purchasedAt = const Value.absent(),
    this.initialOdometer = const Value.absent(),
    this.tankCapacity = const Value.absent(),
    this.batteryCapacity = const Value.absent(),
    this.archived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehiclesCompanion.insert({
    required String id,
    required String name,
    required String type,
    required String fuelType,
    required String manufacturer,
    required String model,
    required String variant,
    required String registration,
    required String transmission,
    required String color,
    required String notes,
    this.year = const Value.absent(),
    this.purchaseMinor = const Value.absent(),
    required String purchaseCurrency,
    this.purchasedAt = const Value.absent(),
    required int initialOdometer,
    this.tankCapacity = const Value.absent(),
    this.batteryCapacity = const Value.absent(),
    this.archived = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type),
       fuelType = Value(fuelType),
       manufacturer = Value(manufacturer),
       model = Value(model),
       variant = Value(variant),
       registration = Value(registration),
       transmission = Value(transmission),
       color = Value(color),
       notes = Value(notes),
       purchaseCurrency = Value(purchaseCurrency),
       initialOdometer = Value(initialOdometer),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<VehicleRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? fuelType,
    Expression<String>? manufacturer,
    Expression<String>? model,
    Expression<String>? variant,
    Expression<String>? registration,
    Expression<String>? transmission,
    Expression<String>? color,
    Expression<String>? notes,
    Expression<int>? year,
    Expression<int>? purchaseMinor,
    Expression<String>? purchaseCurrency,
    Expression<String>? purchasedAt,
    Expression<int>? initialOdometer,
    Expression<int>? tankCapacity,
    Expression<int>? batteryCapacity,
    Expression<bool>? archived,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (fuelType != null) 'fuel_type': fuelType,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (model != null) 'model': model,
      if (variant != null) 'variant': variant,
      if (registration != null) 'registration': registration,
      if (transmission != null) 'transmission': transmission,
      if (color != null) 'color': color,
      if (notes != null) 'notes': notes,
      if (year != null) 'year': year,
      if (purchaseMinor != null) 'purchase_minor': purchaseMinor,
      if (purchaseCurrency != null) 'purchase_currency': purchaseCurrency,
      if (purchasedAt != null) 'purchased_at': purchasedAt,
      if (initialOdometer != null) 'initial_odometer': initialOdometer,
      if (tankCapacity != null) 'tank_capacity': tankCapacity,
      if (batteryCapacity != null) 'battery_capacity': batteryCapacity,
      if (archived != null) 'archived': archived,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehiclesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String>? fuelType,
    Value<String>? manufacturer,
    Value<String>? model,
    Value<String>? variant,
    Value<String>? registration,
    Value<String>? transmission,
    Value<String>? color,
    Value<String>? notes,
    Value<int?>? year,
    Value<int?>? purchaseMinor,
    Value<String>? purchaseCurrency,
    Value<String?>? purchasedAt,
    Value<int>? initialOdometer,
    Value<int?>? tankCapacity,
    Value<int?>? batteryCapacity,
    Value<bool>? archived,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      fuelType: fuelType ?? this.fuelType,
      manufacturer: manufacturer ?? this.manufacturer,
      model: model ?? this.model,
      variant: variant ?? this.variant,
      registration: registration ?? this.registration,
      transmission: transmission ?? this.transmission,
      color: color ?? this.color,
      notes: notes ?? this.notes,
      year: year ?? this.year,
      purchaseMinor: purchaseMinor ?? this.purchaseMinor,
      purchaseCurrency: purchaseCurrency ?? this.purchaseCurrency,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      initialOdometer: initialOdometer ?? this.initialOdometer,
      tankCapacity: tankCapacity ?? this.tankCapacity,
      batteryCapacity: batteryCapacity ?? this.batteryCapacity,
      archived: archived ?? this.archived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (fuelType.present) {
      map['fuel_type'] = Variable<String>(fuelType.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (variant.present) {
      map['variant'] = Variable<String>(variant.value);
    }
    if (registration.present) {
      map['registration'] = Variable<String>(registration.value);
    }
    if (transmission.present) {
      map['transmission'] = Variable<String>(transmission.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (purchaseMinor.present) {
      map['purchase_minor'] = Variable<int>(purchaseMinor.value);
    }
    if (purchaseCurrency.present) {
      map['purchase_currency'] = Variable<String>(purchaseCurrency.value);
    }
    if (purchasedAt.present) {
      map['purchased_at'] = Variable<String>(purchasedAt.value);
    }
    if (initialOdometer.present) {
      map['initial_odometer'] = Variable<int>(initialOdometer.value);
    }
    if (tankCapacity.present) {
      map['tank_capacity'] = Variable<int>(tankCapacity.value);
    }
    if (batteryCapacity.present) {
      map['battery_capacity'] = Variable<int>(batteryCapacity.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('fuelType: $fuelType, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('model: $model, ')
          ..write('variant: $variant, ')
          ..write('registration: $registration, ')
          ..write('transmission: $transmission, ')
          ..write('color: $color, ')
          ..write('notes: $notes, ')
          ..write('year: $year, ')
          ..write('purchaseMinor: $purchaseMinor, ')
          ..write('purchaseCurrency: $purchaseCurrency, ')
          ..write('purchasedAt: $purchasedAt, ')
          ..write('initialOdometer: $initialOdometer, ')
          ..write('tankCapacity: $tankCapacity, ')
          ..write('batteryCapacity: $batteryCapacity, ')
          ..write('archived: $archived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ExpenseCategories extends Table
    with TableInfo<ExpenseCategories, ExpenseCategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ExpenseCategories(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL COLLATE NOCASE UNIQUE CHECK (length(trim(name)) > 0)',
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  late final GeneratedColumn<int> icon = GeneratedColumn<int>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _builtInMeta = const VerificationMeta(
    'builtIn',
  );
  late final GeneratedColumn<bool> builtIn = GeneratedColumn<bool>(
    'built_in',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT FALSE CHECK (built_in IN (0, 1))',
    defaultValue: const CustomExpression('FALSE'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, icon, color, builtIn];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpenseCategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('built_in')) {
      context.handle(
        _builtInMeta,
        builtIn.isAcceptableOrUnknown(data['built_in']!, _builtInMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpenseCategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseCategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}icon'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      builtIn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}built_in'],
      )!,
    );
  }

  @override
  ExpenseCategories createAlias(String alias) {
    return ExpenseCategories(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ExpenseCategoryRow extends DataClass
    implements Insertable<ExpenseCategoryRow> {
  final String id;
  final String name;
  final int icon;
  final int color;
  final bool builtIn;
  const ExpenseCategoryRow({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.builtIn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['icon'] = Variable<int>(icon);
    map['color'] = Variable<int>(color);
    map['built_in'] = Variable<bool>(builtIn);
    return map;
  }

  ExpenseCategoriesCompanion toCompanion(bool nullToAbsent) {
    return ExpenseCategoriesCompanion(
      id: Value(id),
      name: Value(name),
      icon: Value(icon),
      color: Value(color),
      builtIn: Value(builtIn),
    );
  }

  factory ExpenseCategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseCategoryRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<int>(json['icon']),
      color: serializer.fromJson<int>(json['color']),
      builtIn: serializer.fromJson<bool>(json['built_in']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<int>(icon),
      'color': serializer.toJson<int>(color),
      'built_in': serializer.toJson<bool>(builtIn),
    };
  }

  ExpenseCategoryRow copyWith({
    String? id,
    String? name,
    int? icon,
    int? color,
    bool? builtIn,
  }) => ExpenseCategoryRow(
    id: id ?? this.id,
    name: name ?? this.name,
    icon: icon ?? this.icon,
    color: color ?? this.color,
    builtIn: builtIn ?? this.builtIn,
  );
  ExpenseCategoryRow copyWithCompanion(ExpenseCategoriesCompanion data) {
    return ExpenseCategoryRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      color: data.color.present ? data.color.value : this.color,
      builtIn: data.builtIn.present ? data.builtIn.value : this.builtIn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseCategoryRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('builtIn: $builtIn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, icon, color, builtIn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseCategoryRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.color == this.color &&
          other.builtIn == this.builtIn);
}

class ExpenseCategoriesCompanion extends UpdateCompanion<ExpenseCategoryRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> icon;
  final Value<int> color;
  final Value<bool> builtIn;
  final Value<int> rowid;
  const ExpenseCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.builtIn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpenseCategoriesCompanion.insert({
    required String id,
    required String name,
    required int icon,
    required int color,
    this.builtIn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       icon = Value(icon),
       color = Value(color);
  static Insertable<ExpenseCategoryRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? icon,
    Expression<int>? color,
    Expression<bool>? builtIn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (color != null) 'color': color,
      if (builtIn != null) 'built_in': builtIn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpenseCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? icon,
    Value<int>? color,
    Value<bool>? builtIn,
    Value<int>? rowid,
  }) {
    return ExpenseCategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      builtIn: builtIn ?? this.builtIn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<int>(icon.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (builtIn.present) {
      map['built_in'] = Variable<bool>(builtIn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('builtIn: $builtIn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Entries extends Table with TableInfo<Entries, EntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Entries(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES vehicles(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (kind IN (\'fuel\', \'charging\', \'expense\', \'service\', \'odometer\', \'reminder\', \'document\', \'warranty\'))',
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _dueOdometerMeta = const VerificationMeta(
    'dueOdometer',
  );
  late final GeneratedColumn<int> dueOdometer = GeneratedColumn<int>(
    'due_odometer',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (due_odometer >= 0)',
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT FALSE CHECK (completed IN (0, 1))',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    kind,
    recordedAt,
    title,
    notes,
    dueDate,
    dueOdometer,
    details,
    completed,
    sourceId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<EntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('due_odometer')) {
      context.handle(
        _dueOdometerMeta,
        dueOdometer.isAcceptableOrUnknown(
          data['due_odometer']!,
          _dueOdometerMeta,
        ),
      );
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    } else if (isInserting) {
      context.missing(_detailsMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      ),
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recorded_at'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      ),
      dueOdometer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_odometer'],
      ),
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  Entries createAlias(String alias) {
    return Entries(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK(vehicle_id IS NOT NULL OR kind IN (\'document\', \'reminder\'))',
    'CHECK(source_id IS NULL OR(kind = \'reminder\' AND source_id <> id))',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class EntryRow extends DataClass implements Insertable<EntryRow> {
  final String id;
  final String? vehicleId;
  final String kind;
  final int recordedAt;
  final String title;
  final String notes;
  final String? dueDate;
  final int? dueOdometer;
  final String details;
  final bool completed;
  final String? sourceId;
  final int createdAt;
  final int updatedAt;
  const EntryRow({
    required this.id,
    this.vehicleId,
    required this.kind,
    required this.recordedAt,
    required this.title,
    required this.notes,
    this.dueDate,
    this.dueOdometer,
    required this.details,
    required this.completed,
    this.sourceId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || vehicleId != null) {
      map['vehicle_id'] = Variable<String>(vehicleId);
    }
    map['kind'] = Variable<String>(kind);
    map['recorded_at'] = Variable<int>(recordedAt);
    map['title'] = Variable<String>(title);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<String>(dueDate);
    }
    if (!nullToAbsent || dueOdometer != null) {
      map['due_odometer'] = Variable<int>(dueOdometer);
    }
    map['details'] = Variable<String>(details);
    map['completed'] = Variable<bool>(completed);
    if (!nullToAbsent || sourceId != null) {
      map['source_id'] = Variable<String>(sourceId);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  EntriesCompanion toCompanion(bool nullToAbsent) {
    return EntriesCompanion(
      id: Value(id),
      vehicleId: vehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleId),
      kind: Value(kind),
      recordedAt: Value(recordedAt),
      title: Value(title),
      notes: Value(notes),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      dueOdometer: dueOdometer == null && nullToAbsent
          ? const Value.absent()
          : Value(dueOdometer),
      details: Value(details),
      completed: Value(completed),
      sourceId: sourceId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory EntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EntryRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String?>(json['vehicle_id']),
      kind: serializer.fromJson<String>(json['kind']),
      recordedAt: serializer.fromJson<int>(json['recorded_at']),
      title: serializer.fromJson<String>(json['title']),
      notes: serializer.fromJson<String>(json['notes']),
      dueDate: serializer.fromJson<String?>(json['due_date']),
      dueOdometer: serializer.fromJson<int?>(json['due_odometer']),
      details: serializer.fromJson<String>(json['details']),
      completed: serializer.fromJson<bool>(json['completed']),
      sourceId: serializer.fromJson<String?>(json['source_id']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicle_id': serializer.toJson<String?>(vehicleId),
      'kind': serializer.toJson<String>(kind),
      'recorded_at': serializer.toJson<int>(recordedAt),
      'title': serializer.toJson<String>(title),
      'notes': serializer.toJson<String>(notes),
      'due_date': serializer.toJson<String?>(dueDate),
      'due_odometer': serializer.toJson<int?>(dueOdometer),
      'details': serializer.toJson<String>(details),
      'completed': serializer.toJson<bool>(completed),
      'source_id': serializer.toJson<String?>(sourceId),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  EntryRow copyWith({
    String? id,
    Value<String?> vehicleId = const Value.absent(),
    String? kind,
    int? recordedAt,
    String? title,
    String? notes,
    Value<String?> dueDate = const Value.absent(),
    Value<int?> dueOdometer = const Value.absent(),
    String? details,
    bool? completed,
    Value<String?> sourceId = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => EntryRow(
    id: id ?? this.id,
    vehicleId: vehicleId.present ? vehicleId.value : this.vehicleId,
    kind: kind ?? this.kind,
    recordedAt: recordedAt ?? this.recordedAt,
    title: title ?? this.title,
    notes: notes ?? this.notes,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    dueOdometer: dueOdometer.present ? dueOdometer.value : this.dueOdometer,
    details: details ?? this.details,
    completed: completed ?? this.completed,
    sourceId: sourceId.present ? sourceId.value : this.sourceId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EntryRow copyWithCompanion(EntriesCompanion data) {
    return EntryRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      kind: data.kind.present ? data.kind.value : this.kind,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      title: data.title.present ? data.title.value : this.title,
      notes: data.notes.present ? data.notes.value : this.notes,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      dueOdometer: data.dueOdometer.present
          ? data.dueOdometer.value
          : this.dueOdometer,
      details: data.details.present ? data.details.value : this.details,
      completed: data.completed.present ? data.completed.value : this.completed,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EntryRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('kind: $kind, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('dueDate: $dueDate, ')
          ..write('dueOdometer: $dueOdometer, ')
          ..write('details: $details, ')
          ..write('completed: $completed, ')
          ..write('sourceId: $sourceId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    kind,
    recordedAt,
    title,
    notes,
    dueDate,
    dueOdometer,
    details,
    completed,
    sourceId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EntryRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.kind == this.kind &&
          other.recordedAt == this.recordedAt &&
          other.title == this.title &&
          other.notes == this.notes &&
          other.dueDate == this.dueDate &&
          other.dueOdometer == this.dueOdometer &&
          other.details == this.details &&
          other.completed == this.completed &&
          other.sourceId == this.sourceId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class EntriesCompanion extends UpdateCompanion<EntryRow> {
  final Value<String> id;
  final Value<String?> vehicleId;
  final Value<String> kind;
  final Value<int> recordedAt;
  final Value<String> title;
  final Value<String> notes;
  final Value<String?> dueDate;
  final Value<int?> dueOdometer;
  final Value<String> details;
  final Value<bool> completed;
  final Value<String?> sourceId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const EntriesCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.kind = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.title = const Value.absent(),
    this.notes = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.dueOdometer = const Value.absent(),
    this.details = const Value.absent(),
    this.completed = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EntriesCompanion.insert({
    required String id,
    this.vehicleId = const Value.absent(),
    required String kind,
    required int recordedAt,
    required String title,
    required String notes,
    this.dueDate = const Value.absent(),
    this.dueOdometer = const Value.absent(),
    required String details,
    this.completed = const Value.absent(),
    this.sourceId = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       recordedAt = Value(recordedAt),
       title = Value(title),
       notes = Value(notes),
       details = Value(details),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<EntryRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? kind,
    Expression<int>? recordedAt,
    Expression<String>? title,
    Expression<String>? notes,
    Expression<String>? dueDate,
    Expression<int>? dueOdometer,
    Expression<String>? details,
    Expression<bool>? completed,
    Expression<String>? sourceId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (kind != null) 'kind': kind,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (title != null) 'title': title,
      if (notes != null) 'notes': notes,
      if (dueDate != null) 'due_date': dueDate,
      if (dueOdometer != null) 'due_odometer': dueOdometer,
      if (details != null) 'details': details,
      if (completed != null) 'completed': completed,
      if (sourceId != null) 'source_id': sourceId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EntriesCompanion copyWith({
    Value<String>? id,
    Value<String?>? vehicleId,
    Value<String>? kind,
    Value<int>? recordedAt,
    Value<String>? title,
    Value<String>? notes,
    Value<String?>? dueDate,
    Value<int?>? dueOdometer,
    Value<String>? details,
    Value<bool>? completed,
    Value<String?>? sourceId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return EntriesCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      kind: kind ?? this.kind,
      recordedAt: recordedAt ?? this.recordedAt,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      dueDate: dueDate ?? this.dueDate,
      dueOdometer: dueOdometer ?? this.dueOdometer,
      details: details ?? this.details,
      completed: completed ?? this.completed,
      sourceId: sourceId ?? this.sourceId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (dueOdometer.present) {
      map['due_odometer'] = Variable<int>(dueOdometer.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EntriesCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('kind: $kind, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('dueDate: $dueDate, ')
          ..write('dueOdometer: $dueOdometer, ')
          ..write('details: $details, ')
          ..write('completed: $completed, ')
          ..write('sourceId: $sourceId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class OdometerReadings extends Table
    with TableInfo<OdometerReadings, OdometerReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  OdometerReadings(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _readingMeta = const VerificationMeta(
    'reading',
  );
  late final GeneratedColumn<int> reading = GeneratedColumn<int>(
    'reading',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (reading >= 0)',
  );
  static const VerificationMeta _isResetMeta = const VerificationMeta(
    'isReset',
  );
  late final GeneratedColumn<bool> isReset = GeneratedColumn<bool>(
    'is_reset',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (is_reset IN (0, 1))',
  );
  @override
  List<GeneratedColumn> get $columns => [entryId, reading, isReset];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'odometer_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<OdometerReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('reading')) {
      context.handle(
        _readingMeta,
        reading.isAcceptableOrUnknown(data['reading']!, _readingMeta),
      );
    } else if (isInserting) {
      context.missing(_readingMeta);
    }
    if (data.containsKey('is_reset')) {
      context.handle(
        _isResetMeta,
        isReset.isAcceptableOrUnknown(data['is_reset']!, _isResetMeta),
      );
    } else if (isInserting) {
      context.missing(_isResetMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  OdometerReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OdometerReading(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      reading: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reading'],
      )!,
      isReset: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reset'],
      )!,
    );
  }

  @override
  OdometerReadings createAlias(String alias) {
    return OdometerReadings(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class OdometerReading extends DataClass implements Insertable<OdometerReading> {
  final String entryId;
  final int reading;
  final bool isReset;
  const OdometerReading({
    required this.entryId,
    required this.reading,
    required this.isReset,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['reading'] = Variable<int>(reading);
    map['is_reset'] = Variable<bool>(isReset);
    return map;
  }

  OdometerReadingsCompanion toCompanion(bool nullToAbsent) {
    return OdometerReadingsCompanion(
      entryId: Value(entryId),
      reading: Value(reading),
      isReset: Value(isReset),
    );
  }

  factory OdometerReading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OdometerReading(
      entryId: serializer.fromJson<String>(json['entry_id']),
      reading: serializer.fromJson<int>(json['reading']),
      isReset: serializer.fromJson<bool>(json['is_reset']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'reading': serializer.toJson<int>(reading),
      'is_reset': serializer.toJson<bool>(isReset),
    };
  }

  OdometerReading copyWith({String? entryId, int? reading, bool? isReset}) =>
      OdometerReading(
        entryId: entryId ?? this.entryId,
        reading: reading ?? this.reading,
        isReset: isReset ?? this.isReset,
      );
  OdometerReading copyWithCompanion(OdometerReadingsCompanion data) {
    return OdometerReading(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      reading: data.reading.present ? data.reading.value : this.reading,
      isReset: data.isReset.present ? data.isReset.value : this.isReset,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OdometerReading(')
          ..write('entryId: $entryId, ')
          ..write('reading: $reading, ')
          ..write('isReset: $isReset')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(entryId, reading, isReset);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OdometerReading &&
          other.entryId == this.entryId &&
          other.reading == this.reading &&
          other.isReset == this.isReset);
}

class OdometerReadingsCompanion extends UpdateCompanion<OdometerReading> {
  final Value<String> entryId;
  final Value<int> reading;
  final Value<bool> isReset;
  final Value<int> rowid;
  const OdometerReadingsCompanion({
    this.entryId = const Value.absent(),
    this.reading = const Value.absent(),
    this.isReset = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OdometerReadingsCompanion.insert({
    required String entryId,
    required int reading,
    required bool isReset,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       reading = Value(reading),
       isReset = Value(isReset);
  static Insertable<OdometerReading> custom({
    Expression<String>? entryId,
    Expression<int>? reading,
    Expression<bool>? isReset,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (reading != null) 'reading': reading,
      if (isReset != null) 'is_reset': isReset,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OdometerReadingsCompanion copyWith({
    Value<String>? entryId,
    Value<int>? reading,
    Value<bool>? isReset,
    Value<int>? rowid,
  }) {
    return OdometerReadingsCompanion(
      entryId: entryId ?? this.entryId,
      reading: reading ?? this.reading,
      isReset: isReset ?? this.isReset,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (reading.present) {
      map['reading'] = Variable<int>(reading.value);
    }
    if (isReset.present) {
      map['is_reset'] = Variable<bool>(isReset.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OdometerReadingsCompanion(')
          ..write('entryId: $entryId, ')
          ..write('reading: $reading, ')
          ..write('isReset: $isReset, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ExpenseLedger extends Table
    with TableInfo<ExpenseLedger, ExpenseLedgerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ExpenseLedger(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES expense_categories(id)ON DELETE RESTRICT',
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (amount_minor >= 0)',
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (currency GLOB \'[A-Z][A-Z][A-Z]\')',
  );
  @override
  List<GeneratedColumn> get $columns => [
    entryId,
    categoryId,
    amountMinor,
    currency,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_ledger';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpenseLedgerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  ExpenseLedgerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseLedgerData(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
    );
  }

  @override
  ExpenseLedger createAlias(String alias) {
    return ExpenseLedger(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ExpenseLedgerData extends DataClass
    implements Insertable<ExpenseLedgerData> {
  final String entryId;
  final String categoryId;
  final int amountMinor;
  final String currency;
  const ExpenseLedgerData({
    required this.entryId,
    required this.categoryId,
    required this.amountMinor,
    required this.currency,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['category_id'] = Variable<String>(categoryId);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['currency'] = Variable<String>(currency);
    return map;
  }

  ExpenseLedgerCompanion toCompanion(bool nullToAbsent) {
    return ExpenseLedgerCompanion(
      entryId: Value(entryId),
      categoryId: Value(categoryId),
      amountMinor: Value(amountMinor),
      currency: Value(currency),
    );
  }

  factory ExpenseLedgerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseLedgerData(
      entryId: serializer.fromJson<String>(json['entry_id']),
      categoryId: serializer.fromJson<String>(json['category_id']),
      amountMinor: serializer.fromJson<int>(json['amount_minor']),
      currency: serializer.fromJson<String>(json['currency']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'category_id': serializer.toJson<String>(categoryId),
      'amount_minor': serializer.toJson<int>(amountMinor),
      'currency': serializer.toJson<String>(currency),
    };
  }

  ExpenseLedgerData copyWith({
    String? entryId,
    String? categoryId,
    int? amountMinor,
    String? currency,
  }) => ExpenseLedgerData(
    entryId: entryId ?? this.entryId,
    categoryId: categoryId ?? this.categoryId,
    amountMinor: amountMinor ?? this.amountMinor,
    currency: currency ?? this.currency,
  );
  ExpenseLedgerData copyWithCompanion(ExpenseLedgerCompanion data) {
    return ExpenseLedgerData(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      currency: data.currency.present ? data.currency.value : this.currency,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseLedgerData(')
          ..write('entryId: $entryId, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currency: $currency')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(entryId, categoryId, amountMinor, currency);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseLedgerData &&
          other.entryId == this.entryId &&
          other.categoryId == this.categoryId &&
          other.amountMinor == this.amountMinor &&
          other.currency == this.currency);
}

class ExpenseLedgerCompanion extends UpdateCompanion<ExpenseLedgerData> {
  final Value<String> entryId;
  final Value<String> categoryId;
  final Value<int> amountMinor;
  final Value<String> currency;
  final Value<int> rowid;
  const ExpenseLedgerCompanion({
    this.entryId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.currency = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpenseLedgerCompanion.insert({
    required String entryId,
    required String categoryId,
    required int amountMinor,
    required String currency,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       categoryId = Value(categoryId),
       amountMinor = Value(amountMinor),
       currency = Value(currency);
  static Insertable<ExpenseLedgerData> custom({
    Expression<String>? entryId,
    Expression<String>? categoryId,
    Expression<int>? amountMinor,
    Expression<String>? currency,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (categoryId != null) 'category_id': categoryId,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (currency != null) 'currency': currency,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpenseLedgerCompanion copyWith({
    Value<String>? entryId,
    Value<String>? categoryId,
    Value<int>? amountMinor,
    Value<String>? currency,
    Value<int>? rowid,
  }) {
    return ExpenseLedgerCompanion(
      entryId: entryId ?? this.entryId,
      categoryId: categoryId ?? this.categoryId,
      amountMinor: amountMinor ?? this.amountMinor,
      currency: currency ?? this.currency,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseLedgerCompanion(')
          ..write('entryId: $entryId, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currency: $currency, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class FuelEntries extends Table with TableInfo<FuelEntries, FuelEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FuelEntries(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (quantity > 0)',
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (unit IN (\'L\', \'kg\'))',
  );
  static const VerificationMeta _fuelTypeMeta = const VerificationMeta(
    'fuelType',
  );
  late final GeneratedColumn<String> fuelType = GeneratedColumn<String>(
    'fuel_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _fullTankMeta = const VerificationMeta(
    'fullTank',
  );
  late final GeneratedColumn<bool> fullTank = GeneratedColumn<bool>(
    'full_tank',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (full_tank IN (0, 1))',
  );
  static const VerificationMeta _missedRefillMeta = const VerificationMeta(
    'missedRefill',
  );
  late final GeneratedColumn<bool> missedRefill = GeneratedColumn<bool>(
    'missed_refill',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (missed_refill IN (0, 1))',
  );
  @override
  List<GeneratedColumn> get $columns => [
    entryId,
    quantity,
    unit,
    fuelType,
    fullTank,
    missedRefill,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fuel_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<FuelEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('fuel_type')) {
      context.handle(
        _fuelTypeMeta,
        fuelType.isAcceptableOrUnknown(data['fuel_type']!, _fuelTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_fuelTypeMeta);
    }
    if (data.containsKey('full_tank')) {
      context.handle(
        _fullTankMeta,
        fullTank.isAcceptableOrUnknown(data['full_tank']!, _fullTankMeta),
      );
    } else if (isInserting) {
      context.missing(_fullTankMeta);
    }
    if (data.containsKey('missed_refill')) {
      context.handle(
        _missedRefillMeta,
        missedRefill.isAcceptableOrUnknown(
          data['missed_refill']!,
          _missedRefillMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_missedRefillMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  FuelEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FuelEntry(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      fuelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuel_type'],
      )!,
      fullTank: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}full_tank'],
      )!,
      missedRefill: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}missed_refill'],
      )!,
    );
  }

  @override
  FuelEntries createAlias(String alias) {
    return FuelEntries(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FuelEntry extends DataClass implements Insertable<FuelEntry> {
  final String entryId;
  final int quantity;
  final String unit;
  final String fuelType;
  final bool fullTank;
  final bool missedRefill;
  const FuelEntry({
    required this.entryId,
    required this.quantity,
    required this.unit,
    required this.fuelType,
    required this.fullTank,
    required this.missedRefill,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['quantity'] = Variable<int>(quantity);
    map['unit'] = Variable<String>(unit);
    map['fuel_type'] = Variable<String>(fuelType);
    map['full_tank'] = Variable<bool>(fullTank);
    map['missed_refill'] = Variable<bool>(missedRefill);
    return map;
  }

  FuelEntriesCompanion toCompanion(bool nullToAbsent) {
    return FuelEntriesCompanion(
      entryId: Value(entryId),
      quantity: Value(quantity),
      unit: Value(unit),
      fuelType: Value(fuelType),
      fullTank: Value(fullTank),
      missedRefill: Value(missedRefill),
    );
  }

  factory FuelEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FuelEntry(
      entryId: serializer.fromJson<String>(json['entry_id']),
      quantity: serializer.fromJson<int>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      fuelType: serializer.fromJson<String>(json['fuel_type']),
      fullTank: serializer.fromJson<bool>(json['full_tank']),
      missedRefill: serializer.fromJson<bool>(json['missed_refill']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'quantity': serializer.toJson<int>(quantity),
      'unit': serializer.toJson<String>(unit),
      'fuel_type': serializer.toJson<String>(fuelType),
      'full_tank': serializer.toJson<bool>(fullTank),
      'missed_refill': serializer.toJson<bool>(missedRefill),
    };
  }

  FuelEntry copyWith({
    String? entryId,
    int? quantity,
    String? unit,
    String? fuelType,
    bool? fullTank,
    bool? missedRefill,
  }) => FuelEntry(
    entryId: entryId ?? this.entryId,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    fuelType: fuelType ?? this.fuelType,
    fullTank: fullTank ?? this.fullTank,
    missedRefill: missedRefill ?? this.missedRefill,
  );
  FuelEntry copyWithCompanion(FuelEntriesCompanion data) {
    return FuelEntry(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      fuelType: data.fuelType.present ? data.fuelType.value : this.fuelType,
      fullTank: data.fullTank.present ? data.fullTank.value : this.fullTank,
      missedRefill: data.missedRefill.present
          ? data.missedRefill.value
          : this.missedRefill,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FuelEntry(')
          ..write('entryId: $entryId, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('fuelType: $fuelType, ')
          ..write('fullTank: $fullTank, ')
          ..write('missedRefill: $missedRefill')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(entryId, quantity, unit, fuelType, fullTank, missedRefill);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FuelEntry &&
          other.entryId == this.entryId &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.fuelType == this.fuelType &&
          other.fullTank == this.fullTank &&
          other.missedRefill == this.missedRefill);
}

class FuelEntriesCompanion extends UpdateCompanion<FuelEntry> {
  final Value<String> entryId;
  final Value<int> quantity;
  final Value<String> unit;
  final Value<String> fuelType;
  final Value<bool> fullTank;
  final Value<bool> missedRefill;
  final Value<int> rowid;
  const FuelEntriesCompanion({
    this.entryId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.fullTank = const Value.absent(),
    this.missedRefill = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FuelEntriesCompanion.insert({
    required String entryId,
    required int quantity,
    required String unit,
    required String fuelType,
    required bool fullTank,
    required bool missedRefill,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       quantity = Value(quantity),
       unit = Value(unit),
       fuelType = Value(fuelType),
       fullTank = Value(fullTank),
       missedRefill = Value(missedRefill);
  static Insertable<FuelEntry> custom({
    Expression<String>? entryId,
    Expression<int>? quantity,
    Expression<String>? unit,
    Expression<String>? fuelType,
    Expression<bool>? fullTank,
    Expression<bool>? missedRefill,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (fuelType != null) 'fuel_type': fuelType,
      if (fullTank != null) 'full_tank': fullTank,
      if (missedRefill != null) 'missed_refill': missedRefill,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FuelEntriesCompanion copyWith({
    Value<String>? entryId,
    Value<int>? quantity,
    Value<String>? unit,
    Value<String>? fuelType,
    Value<bool>? fullTank,
    Value<bool>? missedRefill,
    Value<int>? rowid,
  }) {
    return FuelEntriesCompanion(
      entryId: entryId ?? this.entryId,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      fuelType: fuelType ?? this.fuelType,
      fullTank: fullTank ?? this.fullTank,
      missedRefill: missedRefill ?? this.missedRefill,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (fuelType.present) {
      map['fuel_type'] = Variable<String>(fuelType.value);
    }
    if (fullTank.present) {
      map['full_tank'] = Variable<bool>(fullTank.value);
    }
    if (missedRefill.present) {
      map['missed_refill'] = Variable<bool>(missedRefill.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FuelEntriesCompanion(')
          ..write('entryId: $entryId, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('fuelType: $fuelType, ')
          ..write('fullTank: $fullTank, ')
          ..write('missedRefill: $missedRefill, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ChargingEntries extends Table
    with TableInfo<ChargingEntries, ChargingEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ChargingEntries(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (quantity > 0)',
  );
  static const VerificationMeta _batteryBeforeMeta = const VerificationMeta(
    'batteryBefore',
  );
  late final GeneratedColumn<double> batteryBefore = GeneratedColumn<double>(
    'battery_before',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (battery_before >= 0 AND battery_before <= 100)',
  );
  static const VerificationMeta _batteryAfterMeta = const VerificationMeta(
    'batteryAfter',
  );
  late final GeneratedColumn<double> batteryAfter = GeneratedColumn<double>(
    'battery_after',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (battery_after >= 0 AND battery_after <= 100)',
  );
  static const VerificationMeta _missedChargeMeta = const VerificationMeta(
    'missedCharge',
  );
  late final GeneratedColumn<bool> missedCharge = GeneratedColumn<bool>(
    'missed_charge',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (missed_charge IN (0, 1))',
  );
  @override
  List<GeneratedColumn> get $columns => [
    entryId,
    quantity,
    batteryBefore,
    batteryAfter,
    missedCharge,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'charging_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChargingEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('battery_before')) {
      context.handle(
        _batteryBeforeMeta,
        batteryBefore.isAcceptableOrUnknown(
          data['battery_before']!,
          _batteryBeforeMeta,
        ),
      );
    }
    if (data.containsKey('battery_after')) {
      context.handle(
        _batteryAfterMeta,
        batteryAfter.isAcceptableOrUnknown(
          data['battery_after']!,
          _batteryAfterMeta,
        ),
      );
    }
    if (data.containsKey('missed_charge')) {
      context.handle(
        _missedChargeMeta,
        missedCharge.isAcceptableOrUnknown(
          data['missed_charge']!,
          _missedChargeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_missedChargeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  ChargingEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChargingEntry(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      batteryBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}battery_before'],
      ),
      batteryAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}battery_after'],
      ),
      missedCharge: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}missed_charge'],
      )!,
    );
  }

  @override
  ChargingEntries createAlias(String alias) {
    return ChargingEntries(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK(battery_before IS NULL OR battery_after IS NULL OR battery_before <= battery_after)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ChargingEntry extends DataClass implements Insertable<ChargingEntry> {
  final String entryId;
  final int quantity;
  final double? batteryBefore;
  final double? batteryAfter;
  final bool missedCharge;
  const ChargingEntry({
    required this.entryId,
    required this.quantity,
    this.batteryBefore,
    this.batteryAfter,
    required this.missedCharge,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['quantity'] = Variable<int>(quantity);
    if (!nullToAbsent || batteryBefore != null) {
      map['battery_before'] = Variable<double>(batteryBefore);
    }
    if (!nullToAbsent || batteryAfter != null) {
      map['battery_after'] = Variable<double>(batteryAfter);
    }
    map['missed_charge'] = Variable<bool>(missedCharge);
    return map;
  }

  ChargingEntriesCompanion toCompanion(bool nullToAbsent) {
    return ChargingEntriesCompanion(
      entryId: Value(entryId),
      quantity: Value(quantity),
      batteryBefore: batteryBefore == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryBefore),
      batteryAfter: batteryAfter == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryAfter),
      missedCharge: Value(missedCharge),
    );
  }

  factory ChargingEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChargingEntry(
      entryId: serializer.fromJson<String>(json['entry_id']),
      quantity: serializer.fromJson<int>(json['quantity']),
      batteryBefore: serializer.fromJson<double?>(json['battery_before']),
      batteryAfter: serializer.fromJson<double?>(json['battery_after']),
      missedCharge: serializer.fromJson<bool>(json['missed_charge']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'quantity': serializer.toJson<int>(quantity),
      'battery_before': serializer.toJson<double?>(batteryBefore),
      'battery_after': serializer.toJson<double?>(batteryAfter),
      'missed_charge': serializer.toJson<bool>(missedCharge),
    };
  }

  ChargingEntry copyWith({
    String? entryId,
    int? quantity,
    Value<double?> batteryBefore = const Value.absent(),
    Value<double?> batteryAfter = const Value.absent(),
    bool? missedCharge,
  }) => ChargingEntry(
    entryId: entryId ?? this.entryId,
    quantity: quantity ?? this.quantity,
    batteryBefore: batteryBefore.present
        ? batteryBefore.value
        : this.batteryBefore,
    batteryAfter: batteryAfter.present ? batteryAfter.value : this.batteryAfter,
    missedCharge: missedCharge ?? this.missedCharge,
  );
  ChargingEntry copyWithCompanion(ChargingEntriesCompanion data) {
    return ChargingEntry(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      batteryBefore: data.batteryBefore.present
          ? data.batteryBefore.value
          : this.batteryBefore,
      batteryAfter: data.batteryAfter.present
          ? data.batteryAfter.value
          : this.batteryAfter,
      missedCharge: data.missedCharge.present
          ? data.missedCharge.value
          : this.missedCharge,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChargingEntry(')
          ..write('entryId: $entryId, ')
          ..write('quantity: $quantity, ')
          ..write('batteryBefore: $batteryBefore, ')
          ..write('batteryAfter: $batteryAfter, ')
          ..write('missedCharge: $missedCharge')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(entryId, quantity, batteryBefore, batteryAfter, missedCharge);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChargingEntry &&
          other.entryId == this.entryId &&
          other.quantity == this.quantity &&
          other.batteryBefore == this.batteryBefore &&
          other.batteryAfter == this.batteryAfter &&
          other.missedCharge == this.missedCharge);
}

class ChargingEntriesCompanion extends UpdateCompanion<ChargingEntry> {
  final Value<String> entryId;
  final Value<int> quantity;
  final Value<double?> batteryBefore;
  final Value<double?> batteryAfter;
  final Value<bool> missedCharge;
  final Value<int> rowid;
  const ChargingEntriesCompanion({
    this.entryId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.batteryBefore = const Value.absent(),
    this.batteryAfter = const Value.absent(),
    this.missedCharge = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChargingEntriesCompanion.insert({
    required String entryId,
    required int quantity,
    this.batteryBefore = const Value.absent(),
    this.batteryAfter = const Value.absent(),
    required bool missedCharge,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       quantity = Value(quantity),
       missedCharge = Value(missedCharge);
  static Insertable<ChargingEntry> custom({
    Expression<String>? entryId,
    Expression<int>? quantity,
    Expression<double>? batteryBefore,
    Expression<double>? batteryAfter,
    Expression<bool>? missedCharge,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (quantity != null) 'quantity': quantity,
      if (batteryBefore != null) 'battery_before': batteryBefore,
      if (batteryAfter != null) 'battery_after': batteryAfter,
      if (missedCharge != null) 'missed_charge': missedCharge,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChargingEntriesCompanion copyWith({
    Value<String>? entryId,
    Value<int>? quantity,
    Value<double?>? batteryBefore,
    Value<double?>? batteryAfter,
    Value<bool>? missedCharge,
    Value<int>? rowid,
  }) {
    return ChargingEntriesCompanion(
      entryId: entryId ?? this.entryId,
      quantity: quantity ?? this.quantity,
      batteryBefore: batteryBefore ?? this.batteryBefore,
      batteryAfter: batteryAfter ?? this.batteryAfter,
      missedCharge: missedCharge ?? this.missedCharge,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (batteryBefore.present) {
      map['battery_before'] = Variable<double>(batteryBefore.value);
    }
    if (batteryAfter.present) {
      map['battery_after'] = Variable<double>(batteryAfter.value);
    }
    if (missedCharge.present) {
      map['missed_charge'] = Variable<bool>(missedCharge.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChargingEntriesCompanion(')
          ..write('entryId: $entryId, ')
          ..write('quantity: $quantity, ')
          ..write('batteryBefore: $batteryBefore, ')
          ..write('batteryAfter: $batteryAfter, ')
          ..write('missedCharge: $missedCharge, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ServiceRecords extends Table
    with TableInfo<ServiceRecords, ServiceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ServiceRecords(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _serviceCenterMeta = const VerificationMeta(
    'serviceCenter',
  );
  late final GeneratedColumn<String> serviceCenter = GeneratedColumn<String>(
    'service_center',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _labourMinorMeta = const VerificationMeta(
    'labourMinor',
  );
  late final GeneratedColumn<int> labourMinor = GeneratedColumn<int>(
    'labour_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (labour_minor >= 0)',
  );
  static const VerificationMeta _partsMinorMeta = const VerificationMeta(
    'partsMinor',
  );
  late final GeneratedColumn<int> partsMinor = GeneratedColumn<int>(
    'parts_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (parts_minor >= 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    entryId,
    serviceCenter,
    labourMinor,
    partsMinor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('service_center')) {
      context.handle(
        _serviceCenterMeta,
        serviceCenter.isAcceptableOrUnknown(
          data['service_center']!,
          _serviceCenterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serviceCenterMeta);
    }
    if (data.containsKey('labour_minor')) {
      context.handle(
        _labourMinorMeta,
        labourMinor.isAcceptableOrUnknown(
          data['labour_minor']!,
          _labourMinorMeta,
        ),
      );
    }
    if (data.containsKey('parts_minor')) {
      context.handle(
        _partsMinorMeta,
        partsMinor.isAcceptableOrUnknown(data['parts_minor']!, _partsMinorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  ServiceRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceRecord(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      serviceCenter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_center'],
      )!,
      labourMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}labour_minor'],
      ),
      partsMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parts_minor'],
      ),
    );
  }

  @override
  ServiceRecords createAlias(String alias) {
    return ServiceRecords(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ServiceRecord extends DataClass implements Insertable<ServiceRecord> {
  final String entryId;
  final String serviceCenter;
  final int? labourMinor;
  final int? partsMinor;
  const ServiceRecord({
    required this.entryId,
    required this.serviceCenter,
    this.labourMinor,
    this.partsMinor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['service_center'] = Variable<String>(serviceCenter);
    if (!nullToAbsent || labourMinor != null) {
      map['labour_minor'] = Variable<int>(labourMinor);
    }
    if (!nullToAbsent || partsMinor != null) {
      map['parts_minor'] = Variable<int>(partsMinor);
    }
    return map;
  }

  ServiceRecordsCompanion toCompanion(bool nullToAbsent) {
    return ServiceRecordsCompanion(
      entryId: Value(entryId),
      serviceCenter: Value(serviceCenter),
      labourMinor: labourMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(labourMinor),
      partsMinor: partsMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(partsMinor),
    );
  }

  factory ServiceRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceRecord(
      entryId: serializer.fromJson<String>(json['entry_id']),
      serviceCenter: serializer.fromJson<String>(json['service_center']),
      labourMinor: serializer.fromJson<int?>(json['labour_minor']),
      partsMinor: serializer.fromJson<int?>(json['parts_minor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'service_center': serializer.toJson<String>(serviceCenter),
      'labour_minor': serializer.toJson<int?>(labourMinor),
      'parts_minor': serializer.toJson<int?>(partsMinor),
    };
  }

  ServiceRecord copyWith({
    String? entryId,
    String? serviceCenter,
    Value<int?> labourMinor = const Value.absent(),
    Value<int?> partsMinor = const Value.absent(),
  }) => ServiceRecord(
    entryId: entryId ?? this.entryId,
    serviceCenter: serviceCenter ?? this.serviceCenter,
    labourMinor: labourMinor.present ? labourMinor.value : this.labourMinor,
    partsMinor: partsMinor.present ? partsMinor.value : this.partsMinor,
  );
  ServiceRecord copyWithCompanion(ServiceRecordsCompanion data) {
    return ServiceRecord(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      serviceCenter: data.serviceCenter.present
          ? data.serviceCenter.value
          : this.serviceCenter,
      labourMinor: data.labourMinor.present
          ? data.labourMinor.value
          : this.labourMinor,
      partsMinor: data.partsMinor.present
          ? data.partsMinor.value
          : this.partsMinor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceRecord(')
          ..write('entryId: $entryId, ')
          ..write('serviceCenter: $serviceCenter, ')
          ..write('labourMinor: $labourMinor, ')
          ..write('partsMinor: $partsMinor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(entryId, serviceCenter, labourMinor, partsMinor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceRecord &&
          other.entryId == this.entryId &&
          other.serviceCenter == this.serviceCenter &&
          other.labourMinor == this.labourMinor &&
          other.partsMinor == this.partsMinor);
}

class ServiceRecordsCompanion extends UpdateCompanion<ServiceRecord> {
  final Value<String> entryId;
  final Value<String> serviceCenter;
  final Value<int?> labourMinor;
  final Value<int?> partsMinor;
  final Value<int> rowid;
  const ServiceRecordsCompanion({
    this.entryId = const Value.absent(),
    this.serviceCenter = const Value.absent(),
    this.labourMinor = const Value.absent(),
    this.partsMinor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServiceRecordsCompanion.insert({
    required String entryId,
    required String serviceCenter,
    this.labourMinor = const Value.absent(),
    this.partsMinor = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       serviceCenter = Value(serviceCenter);
  static Insertable<ServiceRecord> custom({
    Expression<String>? entryId,
    Expression<String>? serviceCenter,
    Expression<int>? labourMinor,
    Expression<int>? partsMinor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (serviceCenter != null) 'service_center': serviceCenter,
      if (labourMinor != null) 'labour_minor': labourMinor,
      if (partsMinor != null) 'parts_minor': partsMinor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServiceRecordsCompanion copyWith({
    Value<String>? entryId,
    Value<String>? serviceCenter,
    Value<int?>? labourMinor,
    Value<int?>? partsMinor,
    Value<int>? rowid,
  }) {
    return ServiceRecordsCompanion(
      entryId: entryId ?? this.entryId,
      serviceCenter: serviceCenter ?? this.serviceCenter,
      labourMinor: labourMinor ?? this.labourMinor,
      partsMinor: partsMinor ?? this.partsMinor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (serviceCenter.present) {
      map['service_center'] = Variable<String>(serviceCenter.value);
    }
    if (labourMinor.present) {
      map['labour_minor'] = Variable<int>(labourMinor.value);
    }
    if (partsMinor.present) {
      map['parts_minor'] = Variable<int>(partsMinor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceRecordsCompanion(')
          ..write('entryId: $entryId, ')
          ..write('serviceCenter: $serviceCenter, ')
          ..write('labourMinor: $labourMinor, ')
          ..write('partsMinor: $partsMinor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ServiceParts extends Table with TableInfo<ServiceParts, ServicePart> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ServiceParts(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES service_records(entry_id)ON DELETE CASCADE',
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _partNameMeta = const VerificationMeta(
    'partName',
  );
  late final GeneratedColumn<String> partName = GeneratedColumn<String>(
    'part_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [entryId, position, partName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_parts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServicePart> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('part_name')) {
      context.handle(
        _partNameMeta,
        partName.isAcceptableOrUnknown(data['part_name']!, _partNameMeta),
      );
    } else if (isInserting) {
      context.missing(_partNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId, position};
  @override
  ServicePart map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServicePart(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      partName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_name'],
      )!,
    );
  }

  @override
  ServiceParts createAlias(String alias) {
    return ServiceParts(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY(entry_id, position)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ServicePart extends DataClass implements Insertable<ServicePart> {
  final String entryId;
  final int position;
  final String partName;
  const ServicePart({
    required this.entryId,
    required this.position,
    required this.partName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['position'] = Variable<int>(position);
    map['part_name'] = Variable<String>(partName);
    return map;
  }

  ServicePartsCompanion toCompanion(bool nullToAbsent) {
    return ServicePartsCompanion(
      entryId: Value(entryId),
      position: Value(position),
      partName: Value(partName),
    );
  }

  factory ServicePart.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServicePart(
      entryId: serializer.fromJson<String>(json['entry_id']),
      position: serializer.fromJson<int>(json['position']),
      partName: serializer.fromJson<String>(json['part_name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'position': serializer.toJson<int>(position),
      'part_name': serializer.toJson<String>(partName),
    };
  }

  ServicePart copyWith({String? entryId, int? position, String? partName}) =>
      ServicePart(
        entryId: entryId ?? this.entryId,
        position: position ?? this.position,
        partName: partName ?? this.partName,
      );
  ServicePart copyWithCompanion(ServicePartsCompanion data) {
    return ServicePart(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      position: data.position.present ? data.position.value : this.position,
      partName: data.partName.present ? data.partName.value : this.partName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServicePart(')
          ..write('entryId: $entryId, ')
          ..write('position: $position, ')
          ..write('partName: $partName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(entryId, position, partName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServicePart &&
          other.entryId == this.entryId &&
          other.position == this.position &&
          other.partName == this.partName);
}

class ServicePartsCompanion extends UpdateCompanion<ServicePart> {
  final Value<String> entryId;
  final Value<int> position;
  final Value<String> partName;
  final Value<int> rowid;
  const ServicePartsCompanion({
    this.entryId = const Value.absent(),
    this.position = const Value.absent(),
    this.partName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServicePartsCompanion.insert({
    required String entryId,
    required int position,
    required String partName,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       position = Value(position),
       partName = Value(partName);
  static Insertable<ServicePart> custom({
    Expression<String>? entryId,
    Expression<int>? position,
    Expression<String>? partName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (position != null) 'position': position,
      if (partName != null) 'part_name': partName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServicePartsCompanion copyWith({
    Value<String>? entryId,
    Value<int>? position,
    Value<String>? partName,
    Value<int>? rowid,
  }) {
    return ServicePartsCompanion(
      entryId: entryId ?? this.entryId,
      position: position ?? this.position,
      partName: partName ?? this.partName,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (partName.present) {
      map['part_name'] = Variable<String>(partName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServicePartsCompanion(')
          ..write('entryId: $entryId, ')
          ..write('position: $position, ')
          ..write('partName: $partName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Reminders extends Table with TableInfo<Reminders, Reminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Reminders(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _reminderTypeMeta = const VerificationMeta(
    'reminderType',
  );
  late final GeneratedColumn<String> reminderType = GeneratedColumn<String>(
    'reminder_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _repeatDaysMeta = const VerificationMeta(
    'repeatDays',
  );
  late final GeneratedColumn<int> repeatDays = GeneratedColumn<int>(
    'repeat_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (repeat_days > 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    entryId,
    reminderType,
    priority,
    repeatDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('reminder_type')) {
      context.handle(
        _reminderTypeMeta,
        reminderType.isAcceptableOrUnknown(
          data['reminder_type']!,
          _reminderTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reminderTypeMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('repeat_days')) {
      context.handle(
        _repeatDaysMeta,
        repeatDays.isAcceptableOrUnknown(data['repeat_days']!, _repeatDaysMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  Reminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reminder(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      reminderType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_type'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      repeatDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeat_days'],
      ),
    );
  }

  @override
  Reminders createAlias(String alias) {
    return Reminders(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Reminder extends DataClass implements Insertable<Reminder> {
  final String entryId;
  final String reminderType;
  final String priority;
  final int? repeatDays;
  const Reminder({
    required this.entryId,
    required this.reminderType,
    required this.priority,
    this.repeatDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['reminder_type'] = Variable<String>(reminderType);
    map['priority'] = Variable<String>(priority);
    if (!nullToAbsent || repeatDays != null) {
      map['repeat_days'] = Variable<int>(repeatDays);
    }
    return map;
  }

  RemindersCompanion toCompanion(bool nullToAbsent) {
    return RemindersCompanion(
      entryId: Value(entryId),
      reminderType: Value(reminderType),
      priority: Value(priority),
      repeatDays: repeatDays == null && nullToAbsent
          ? const Value.absent()
          : Value(repeatDays),
    );
  }

  factory Reminder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reminder(
      entryId: serializer.fromJson<String>(json['entry_id']),
      reminderType: serializer.fromJson<String>(json['reminder_type']),
      priority: serializer.fromJson<String>(json['priority']),
      repeatDays: serializer.fromJson<int?>(json['repeat_days']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'reminder_type': serializer.toJson<String>(reminderType),
      'priority': serializer.toJson<String>(priority),
      'repeat_days': serializer.toJson<int?>(repeatDays),
    };
  }

  Reminder copyWith({
    String? entryId,
    String? reminderType,
    String? priority,
    Value<int?> repeatDays = const Value.absent(),
  }) => Reminder(
    entryId: entryId ?? this.entryId,
    reminderType: reminderType ?? this.reminderType,
    priority: priority ?? this.priority,
    repeatDays: repeatDays.present ? repeatDays.value : this.repeatDays,
  );
  Reminder copyWithCompanion(RemindersCompanion data) {
    return Reminder(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      reminderType: data.reminderType.present
          ? data.reminderType.value
          : this.reminderType,
      priority: data.priority.present ? data.priority.value : this.priority,
      repeatDays: data.repeatDays.present
          ? data.repeatDays.value
          : this.repeatDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reminder(')
          ..write('entryId: $entryId, ')
          ..write('reminderType: $reminderType, ')
          ..write('priority: $priority, ')
          ..write('repeatDays: $repeatDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(entryId, reminderType, priority, repeatDays);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reminder &&
          other.entryId == this.entryId &&
          other.reminderType == this.reminderType &&
          other.priority == this.priority &&
          other.repeatDays == this.repeatDays);
}

class RemindersCompanion extends UpdateCompanion<Reminder> {
  final Value<String> entryId;
  final Value<String> reminderType;
  final Value<String> priority;
  final Value<int?> repeatDays;
  final Value<int> rowid;
  const RemindersCompanion({
    this.entryId = const Value.absent(),
    this.reminderType = const Value.absent(),
    this.priority = const Value.absent(),
    this.repeatDays = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RemindersCompanion.insert({
    required String entryId,
    required String reminderType,
    required String priority,
    this.repeatDays = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       reminderType = Value(reminderType),
       priority = Value(priority);
  static Insertable<Reminder> custom({
    Expression<String>? entryId,
    Expression<String>? reminderType,
    Expression<String>? priority,
    Expression<int>? repeatDays,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (reminderType != null) 'reminder_type': reminderType,
      if (priority != null) 'priority': priority,
      if (repeatDays != null) 'repeat_days': repeatDays,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RemindersCompanion copyWith({
    Value<String>? entryId,
    Value<String>? reminderType,
    Value<String>? priority,
    Value<int?>? repeatDays,
    Value<int>? rowid,
  }) {
    return RemindersCompanion(
      entryId: entryId ?? this.entryId,
      reminderType: reminderType ?? this.reminderType,
      priority: priority ?? this.priority,
      repeatDays: repeatDays ?? this.repeatDays,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (reminderType.present) {
      map['reminder_type'] = Variable<String>(reminderType.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (repeatDays.present) {
      map['repeat_days'] = Variable<int>(repeatDays.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('entryId: $entryId, ')
          ..write('reminderType: $reminderType, ')
          ..write('priority: $priority, ')
          ..write('repeatDays: $repeatDays, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Documents extends Table with TableInfo<Documents, Document> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Documents(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _documentTypeMeta = const VerificationMeta(
    'documentType',
  );
  late final GeneratedColumn<String> documentType = GeneratedColumn<String>(
    'document_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _documentNumberMeta = const VerificationMeta(
    'documentNumber',
  );
  late final GeneratedColumn<String> documentNumber = GeneratedColumn<String>(
    'document_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _issueDateMeta = const VerificationMeta(
    'issueDate',
  );
  late final GeneratedColumn<String> issueDate = GeneratedColumn<String>(
    'issue_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _fileTypeMeta = const VerificationMeta(
    'fileType',
  );
  late final GeneratedColumn<String> fileType = GeneratedColumn<String>(
    'file_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    entryId,
    documentType,
    documentNumber,
    issueDate,
    fileType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<Document> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('document_type')) {
      context.handle(
        _documentTypeMeta,
        documentType.isAcceptableOrUnknown(
          data['document_type']!,
          _documentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_documentTypeMeta);
    }
    if (data.containsKey('document_number')) {
      context.handle(
        _documentNumberMeta,
        documentNumber.isAcceptableOrUnknown(
          data['document_number']!,
          _documentNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_documentNumberMeta);
    }
    if (data.containsKey('issue_date')) {
      context.handle(
        _issueDateMeta,
        issueDate.isAcceptableOrUnknown(data['issue_date']!, _issueDateMeta),
      );
    }
    if (data.containsKey('file_type')) {
      context.handle(
        _fileTypeMeta,
        fileType.isAcceptableOrUnknown(data['file_type']!, _fileTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_fileTypeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  Document map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Document(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      documentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_type'],
      )!,
      documentNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_number'],
      )!,
      issueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}issue_date'],
      ),
      fileType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_type'],
      )!,
    );
  }

  @override
  Documents createAlias(String alias) {
    return Documents(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Document extends DataClass implements Insertable<Document> {
  final String entryId;
  final String documentType;
  final String documentNumber;
  final String? issueDate;
  final String fileType;
  const Document({
    required this.entryId,
    required this.documentType,
    required this.documentNumber,
    this.issueDate,
    required this.fileType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['document_type'] = Variable<String>(documentType);
    map['document_number'] = Variable<String>(documentNumber);
    if (!nullToAbsent || issueDate != null) {
      map['issue_date'] = Variable<String>(issueDate);
    }
    map['file_type'] = Variable<String>(fileType);
    return map;
  }

  DocumentsCompanion toCompanion(bool nullToAbsent) {
    return DocumentsCompanion(
      entryId: Value(entryId),
      documentType: Value(documentType),
      documentNumber: Value(documentNumber),
      issueDate: issueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(issueDate),
      fileType: Value(fileType),
    );
  }

  factory Document.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Document(
      entryId: serializer.fromJson<String>(json['entry_id']),
      documentType: serializer.fromJson<String>(json['document_type']),
      documentNumber: serializer.fromJson<String>(json['document_number']),
      issueDate: serializer.fromJson<String?>(json['issue_date']),
      fileType: serializer.fromJson<String>(json['file_type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'document_type': serializer.toJson<String>(documentType),
      'document_number': serializer.toJson<String>(documentNumber),
      'issue_date': serializer.toJson<String?>(issueDate),
      'file_type': serializer.toJson<String>(fileType),
    };
  }

  Document copyWith({
    String? entryId,
    String? documentType,
    String? documentNumber,
    Value<String?> issueDate = const Value.absent(),
    String? fileType,
  }) => Document(
    entryId: entryId ?? this.entryId,
    documentType: documentType ?? this.documentType,
    documentNumber: documentNumber ?? this.documentNumber,
    issueDate: issueDate.present ? issueDate.value : this.issueDate,
    fileType: fileType ?? this.fileType,
  );
  Document copyWithCompanion(DocumentsCompanion data) {
    return Document(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      documentType: data.documentType.present
          ? data.documentType.value
          : this.documentType,
      documentNumber: data.documentNumber.present
          ? data.documentNumber.value
          : this.documentNumber,
      issueDate: data.issueDate.present ? data.issueDate.value : this.issueDate,
      fileType: data.fileType.present ? data.fileType.value : this.fileType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Document(')
          ..write('entryId: $entryId, ')
          ..write('documentType: $documentType, ')
          ..write('documentNumber: $documentNumber, ')
          ..write('issueDate: $issueDate, ')
          ..write('fileType: $fileType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(entryId, documentType, documentNumber, issueDate, fileType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Document &&
          other.entryId == this.entryId &&
          other.documentType == this.documentType &&
          other.documentNumber == this.documentNumber &&
          other.issueDate == this.issueDate &&
          other.fileType == this.fileType);
}

class DocumentsCompanion extends UpdateCompanion<Document> {
  final Value<String> entryId;
  final Value<String> documentType;
  final Value<String> documentNumber;
  final Value<String?> issueDate;
  final Value<String> fileType;
  final Value<int> rowid;
  const DocumentsCompanion({
    this.entryId = const Value.absent(),
    this.documentType = const Value.absent(),
    this.documentNumber = const Value.absent(),
    this.issueDate = const Value.absent(),
    this.fileType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DocumentsCompanion.insert({
    required String entryId,
    required String documentType,
    required String documentNumber,
    this.issueDate = const Value.absent(),
    required String fileType,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       documentType = Value(documentType),
       documentNumber = Value(documentNumber),
       fileType = Value(fileType);
  static Insertable<Document> custom({
    Expression<String>? entryId,
    Expression<String>? documentType,
    Expression<String>? documentNumber,
    Expression<String>? issueDate,
    Expression<String>? fileType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (documentType != null) 'document_type': documentType,
      if (documentNumber != null) 'document_number': documentNumber,
      if (issueDate != null) 'issue_date': issueDate,
      if (fileType != null) 'file_type': fileType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DocumentsCompanion copyWith({
    Value<String>? entryId,
    Value<String>? documentType,
    Value<String>? documentNumber,
    Value<String?>? issueDate,
    Value<String>? fileType,
    Value<int>? rowid,
  }) {
    return DocumentsCompanion(
      entryId: entryId ?? this.entryId,
      documentType: documentType ?? this.documentType,
      documentNumber: documentNumber ?? this.documentNumber,
      issueDate: issueDate ?? this.issueDate,
      fileType: fileType ?? this.fileType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (documentType.present) {
      map['document_type'] = Variable<String>(documentType.value);
    }
    if (documentNumber.present) {
      map['document_number'] = Variable<String>(documentNumber.value);
    }
    if (issueDate.present) {
      map['issue_date'] = Variable<String>(issueDate.value);
    }
    if (fileType.present) {
      map['file_type'] = Variable<String>(fileType.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentsCompanion(')
          ..write('entryId: $entryId, ')
          ..write('documentType: $documentType, ')
          ..write('documentNumber: $documentNumber, ')
          ..write('issueDate: $issueDate, ')
          ..write('fileType: $fileType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Warranties extends Table with TableInfo<Warranties, Warranty> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Warranties(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _manufacturerMeta = const VerificationMeta(
    'manufacturer',
  );
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
    'manufacturer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _serialNumberMeta = const VerificationMeta(
    'serialNumber',
  );
  late final GeneratedColumn<String> serialNumber = GeneratedColumn<String>(
    'serial_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _warrantyMonthsMeta = const VerificationMeta(
    'warrantyMonths',
  );
  late final GeneratedColumn<int> warrantyMonths = GeneratedColumn<int>(
    'warranty_months',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (warranty_months > 0)',
  );
  static const VerificationMeta _relatedServiceIdMeta = const VerificationMeta(
    'relatedServiceId',
  );
  late final GeneratedColumn<String> relatedServiceId = GeneratedColumn<String>(
    'related_service_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints:
        'REFERENCES service_records(entry_id)ON DELETE SET NULL',
  );
  static const VerificationMeta _relatedDocumentIdMeta = const VerificationMeta(
    'relatedDocumentId',
  );
  late final GeneratedColumn<String> relatedDocumentId =
      GeneratedColumn<String>(
        'related_document_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'REFERENCES documents(entry_id)ON DELETE SET NULL',
      );
  static const VerificationMeta _purchaseMinorMeta = const VerificationMeta(
    'purchaseMinor',
  );
  late final GeneratedColumn<int> purchaseMinor = GeneratedColumn<int>(
    'purchase_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (purchase_minor >= 0)',
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (currency GLOB \'[A-Z][A-Z][A-Z]\')',
  );
  @override
  List<GeneratedColumn> get $columns => [
    entryId,
    manufacturer,
    serialNumber,
    warrantyMonths,
    relatedServiceId,
    relatedDocumentId,
    purchaseMinor,
    currency,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'warranties';
  @override
  VerificationContext validateIntegrity(
    Insertable<Warranty> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
        _manufacturerMeta,
        manufacturer.isAcceptableOrUnknown(
          data['manufacturer']!,
          _manufacturerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manufacturerMeta);
    }
    if (data.containsKey('serial_number')) {
      context.handle(
        _serialNumberMeta,
        serialNumber.isAcceptableOrUnknown(
          data['serial_number']!,
          _serialNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serialNumberMeta);
    }
    if (data.containsKey('warranty_months')) {
      context.handle(
        _warrantyMonthsMeta,
        warrantyMonths.isAcceptableOrUnknown(
          data['warranty_months']!,
          _warrantyMonthsMeta,
        ),
      );
    }
    if (data.containsKey('related_service_id')) {
      context.handle(
        _relatedServiceIdMeta,
        relatedServiceId.isAcceptableOrUnknown(
          data['related_service_id']!,
          _relatedServiceIdMeta,
        ),
      );
    }
    if (data.containsKey('related_document_id')) {
      context.handle(
        _relatedDocumentIdMeta,
        relatedDocumentId.isAcceptableOrUnknown(
          data['related_document_id']!,
          _relatedDocumentIdMeta,
        ),
      );
    }
    if (data.containsKey('purchase_minor')) {
      context.handle(
        _purchaseMinorMeta,
        purchaseMinor.isAcceptableOrUnknown(
          data['purchase_minor']!,
          _purchaseMinorMeta,
        ),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  Warranty map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Warranty(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      manufacturer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer'],
      )!,
      serialNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serial_number'],
      )!,
      warrantyMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warranty_months'],
      ),
      relatedServiceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}related_service_id'],
      ),
      relatedDocumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}related_document_id'],
      ),
      purchaseMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_minor'],
      ),
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
    );
  }

  @override
  Warranties createAlias(String alias) {
    return Warranties(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Warranty extends DataClass implements Insertable<Warranty> {
  final String entryId;
  final String manufacturer;
  final String serialNumber;
  final int? warrantyMonths;
  final String? relatedServiceId;
  final String? relatedDocumentId;
  final int? purchaseMinor;
  final String currency;
  const Warranty({
    required this.entryId,
    required this.manufacturer,
    required this.serialNumber,
    this.warrantyMonths,
    this.relatedServiceId,
    this.relatedDocumentId,
    this.purchaseMinor,
    required this.currency,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['serial_number'] = Variable<String>(serialNumber);
    if (!nullToAbsent || warrantyMonths != null) {
      map['warranty_months'] = Variable<int>(warrantyMonths);
    }
    if (!nullToAbsent || relatedServiceId != null) {
      map['related_service_id'] = Variable<String>(relatedServiceId);
    }
    if (!nullToAbsent || relatedDocumentId != null) {
      map['related_document_id'] = Variable<String>(relatedDocumentId);
    }
    if (!nullToAbsent || purchaseMinor != null) {
      map['purchase_minor'] = Variable<int>(purchaseMinor);
    }
    map['currency'] = Variable<String>(currency);
    return map;
  }

  WarrantiesCompanion toCompanion(bool nullToAbsent) {
    return WarrantiesCompanion(
      entryId: Value(entryId),
      manufacturer: Value(manufacturer),
      serialNumber: Value(serialNumber),
      warrantyMonths: warrantyMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(warrantyMonths),
      relatedServiceId: relatedServiceId == null && nullToAbsent
          ? const Value.absent()
          : Value(relatedServiceId),
      relatedDocumentId: relatedDocumentId == null && nullToAbsent
          ? const Value.absent()
          : Value(relatedDocumentId),
      purchaseMinor: purchaseMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseMinor),
      currency: Value(currency),
    );
  }

  factory Warranty.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Warranty(
      entryId: serializer.fromJson<String>(json['entry_id']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      serialNumber: serializer.fromJson<String>(json['serial_number']),
      warrantyMonths: serializer.fromJson<int?>(json['warranty_months']),
      relatedServiceId: serializer.fromJson<String?>(
        json['related_service_id'],
      ),
      relatedDocumentId: serializer.fromJson<String?>(
        json['related_document_id'],
      ),
      purchaseMinor: serializer.fromJson<int?>(json['purchase_minor']),
      currency: serializer.fromJson<String>(json['currency']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'serial_number': serializer.toJson<String>(serialNumber),
      'warranty_months': serializer.toJson<int?>(warrantyMonths),
      'related_service_id': serializer.toJson<String?>(relatedServiceId),
      'related_document_id': serializer.toJson<String?>(relatedDocumentId),
      'purchase_minor': serializer.toJson<int?>(purchaseMinor),
      'currency': serializer.toJson<String>(currency),
    };
  }

  Warranty copyWith({
    String? entryId,
    String? manufacturer,
    String? serialNumber,
    Value<int?> warrantyMonths = const Value.absent(),
    Value<String?> relatedServiceId = const Value.absent(),
    Value<String?> relatedDocumentId = const Value.absent(),
    Value<int?> purchaseMinor = const Value.absent(),
    String? currency,
  }) => Warranty(
    entryId: entryId ?? this.entryId,
    manufacturer: manufacturer ?? this.manufacturer,
    serialNumber: serialNumber ?? this.serialNumber,
    warrantyMonths: warrantyMonths.present
        ? warrantyMonths.value
        : this.warrantyMonths,
    relatedServiceId: relatedServiceId.present
        ? relatedServiceId.value
        : this.relatedServiceId,
    relatedDocumentId: relatedDocumentId.present
        ? relatedDocumentId.value
        : this.relatedDocumentId,
    purchaseMinor: purchaseMinor.present
        ? purchaseMinor.value
        : this.purchaseMinor,
    currency: currency ?? this.currency,
  );
  Warranty copyWithCompanion(WarrantiesCompanion data) {
    return Warranty(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      serialNumber: data.serialNumber.present
          ? data.serialNumber.value
          : this.serialNumber,
      warrantyMonths: data.warrantyMonths.present
          ? data.warrantyMonths.value
          : this.warrantyMonths,
      relatedServiceId: data.relatedServiceId.present
          ? data.relatedServiceId.value
          : this.relatedServiceId,
      relatedDocumentId: data.relatedDocumentId.present
          ? data.relatedDocumentId.value
          : this.relatedDocumentId,
      purchaseMinor: data.purchaseMinor.present
          ? data.purchaseMinor.value
          : this.purchaseMinor,
      currency: data.currency.present ? data.currency.value : this.currency,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Warranty(')
          ..write('entryId: $entryId, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('serialNumber: $serialNumber, ')
          ..write('warrantyMonths: $warrantyMonths, ')
          ..write('relatedServiceId: $relatedServiceId, ')
          ..write('relatedDocumentId: $relatedDocumentId, ')
          ..write('purchaseMinor: $purchaseMinor, ')
          ..write('currency: $currency')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    entryId,
    manufacturer,
    serialNumber,
    warrantyMonths,
    relatedServiceId,
    relatedDocumentId,
    purchaseMinor,
    currency,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Warranty &&
          other.entryId == this.entryId &&
          other.manufacturer == this.manufacturer &&
          other.serialNumber == this.serialNumber &&
          other.warrantyMonths == this.warrantyMonths &&
          other.relatedServiceId == this.relatedServiceId &&
          other.relatedDocumentId == this.relatedDocumentId &&
          other.purchaseMinor == this.purchaseMinor &&
          other.currency == this.currency);
}

class WarrantiesCompanion extends UpdateCompanion<Warranty> {
  final Value<String> entryId;
  final Value<String> manufacturer;
  final Value<String> serialNumber;
  final Value<int?> warrantyMonths;
  final Value<String?> relatedServiceId;
  final Value<String?> relatedDocumentId;
  final Value<int?> purchaseMinor;
  final Value<String> currency;
  final Value<int> rowid;
  const WarrantiesCompanion({
    this.entryId = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.serialNumber = const Value.absent(),
    this.warrantyMonths = const Value.absent(),
    this.relatedServiceId = const Value.absent(),
    this.relatedDocumentId = const Value.absent(),
    this.purchaseMinor = const Value.absent(),
    this.currency = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WarrantiesCompanion.insert({
    required String entryId,
    required String manufacturer,
    required String serialNumber,
    this.warrantyMonths = const Value.absent(),
    this.relatedServiceId = const Value.absent(),
    this.relatedDocumentId = const Value.absent(),
    this.purchaseMinor = const Value.absent(),
    required String currency,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       manufacturer = Value(manufacturer),
       serialNumber = Value(serialNumber),
       currency = Value(currency);
  static Insertable<Warranty> custom({
    Expression<String>? entryId,
    Expression<String>? manufacturer,
    Expression<String>? serialNumber,
    Expression<int>? warrantyMonths,
    Expression<String>? relatedServiceId,
    Expression<String>? relatedDocumentId,
    Expression<int>? purchaseMinor,
    Expression<String>? currency,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (serialNumber != null) 'serial_number': serialNumber,
      if (warrantyMonths != null) 'warranty_months': warrantyMonths,
      if (relatedServiceId != null) 'related_service_id': relatedServiceId,
      if (relatedDocumentId != null) 'related_document_id': relatedDocumentId,
      if (purchaseMinor != null) 'purchase_minor': purchaseMinor,
      if (currency != null) 'currency': currency,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WarrantiesCompanion copyWith({
    Value<String>? entryId,
    Value<String>? manufacturer,
    Value<String>? serialNumber,
    Value<int?>? warrantyMonths,
    Value<String?>? relatedServiceId,
    Value<String?>? relatedDocumentId,
    Value<int?>? purchaseMinor,
    Value<String>? currency,
    Value<int>? rowid,
  }) {
    return WarrantiesCompanion(
      entryId: entryId ?? this.entryId,
      manufacturer: manufacturer ?? this.manufacturer,
      serialNumber: serialNumber ?? this.serialNumber,
      warrantyMonths: warrantyMonths ?? this.warrantyMonths,
      relatedServiceId: relatedServiceId ?? this.relatedServiceId,
      relatedDocumentId: relatedDocumentId ?? this.relatedDocumentId,
      purchaseMinor: purchaseMinor ?? this.purchaseMinor,
      currency: currency ?? this.currency,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (serialNumber.present) {
      map['serial_number'] = Variable<String>(serialNumber.value);
    }
    if (warrantyMonths.present) {
      map['warranty_months'] = Variable<int>(warrantyMonths.value);
    }
    if (relatedServiceId.present) {
      map['related_service_id'] = Variable<String>(relatedServiceId.value);
    }
    if (relatedDocumentId.present) {
      map['related_document_id'] = Variable<String>(relatedDocumentId.value);
    }
    if (purchaseMinor.present) {
      map['purchase_minor'] = Variable<int>(purchaseMinor.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WarrantiesCompanion(')
          ..write('entryId: $entryId, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('serialNumber: $serialNumber, ')
          ..write('warrantyMonths: $warrantyMonths, ')
          ..write('relatedServiceId: $relatedServiceId, ')
          ..write('relatedDocumentId: $relatedDocumentId, ')
          ..write('purchaseMinor: $purchaseMinor, ')
          ..write('currency: $currency, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Attachments extends Table with TableInfo<Attachments, Attachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Attachments(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (role IN (\'primary\', \'receipt\', \'warranty\', \'vehicleImage\'))',
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES vehicles(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES entries(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(trim(path)) > 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    ownerId,
    role,
    vehicleId,
    entryId,
    path,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Attachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ownerId, role};
  @override
  Attachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Attachment(
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      ),
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      ),
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
    );
  }

  @override
  Attachments createAlias(String alias) {
    return Attachments(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY(owner_id, role)',
    'CHECK((vehicle_id IS NULL AND entry_id = owner_id AND role <> \'vehicleImage\')OR(entry_id IS NULL AND vehicle_id = owner_id AND role = \'vehicleImage\'))',
    'CHECK(vehicle_id IS NOT NULL OR entry_id IS NOT NULL)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class Attachment extends DataClass implements Insertable<Attachment> {
  final String ownerId;
  final String role;
  final String? vehicleId;
  final String? entryId;
  final String path;
  const Attachment({
    required this.ownerId,
    required this.role,
    this.vehicleId,
    this.entryId,
    required this.path,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['owner_id'] = Variable<String>(ownerId);
    map['role'] = Variable<String>(role);
    if (!nullToAbsent || vehicleId != null) {
      map['vehicle_id'] = Variable<String>(vehicleId);
    }
    if (!nullToAbsent || entryId != null) {
      map['entry_id'] = Variable<String>(entryId);
    }
    map['path'] = Variable<String>(path);
    return map;
  }

  AttachmentsCompanion toCompanion(bool nullToAbsent) {
    return AttachmentsCompanion(
      ownerId: Value(ownerId),
      role: Value(role),
      vehicleId: vehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleId),
      entryId: entryId == null && nullToAbsent
          ? const Value.absent()
          : Value(entryId),
      path: Value(path),
    );
  }

  factory Attachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Attachment(
      ownerId: serializer.fromJson<String>(json['owner_id']),
      role: serializer.fromJson<String>(json['role']),
      vehicleId: serializer.fromJson<String?>(json['vehicle_id']),
      entryId: serializer.fromJson<String?>(json['entry_id']),
      path: serializer.fromJson<String>(json['path']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'owner_id': serializer.toJson<String>(ownerId),
      'role': serializer.toJson<String>(role),
      'vehicle_id': serializer.toJson<String?>(vehicleId),
      'entry_id': serializer.toJson<String?>(entryId),
      'path': serializer.toJson<String>(path),
    };
  }

  Attachment copyWith({
    String? ownerId,
    String? role,
    Value<String?> vehicleId = const Value.absent(),
    Value<String?> entryId = const Value.absent(),
    String? path,
  }) => Attachment(
    ownerId: ownerId ?? this.ownerId,
    role: role ?? this.role,
    vehicleId: vehicleId.present ? vehicleId.value : this.vehicleId,
    entryId: entryId.present ? entryId.value : this.entryId,
    path: path ?? this.path,
  );
  Attachment copyWithCompanion(AttachmentsCompanion data) {
    return Attachment(
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      role: data.role.present ? data.role.value : this.role,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      path: data.path.present ? data.path.value : this.path,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Attachment(')
          ..write('ownerId: $ownerId, ')
          ..write('role: $role, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('entryId: $entryId, ')
          ..write('path: $path')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ownerId, role, vehicleId, entryId, path);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Attachment &&
          other.ownerId == this.ownerId &&
          other.role == this.role &&
          other.vehicleId == this.vehicleId &&
          other.entryId == this.entryId &&
          other.path == this.path);
}

class AttachmentsCompanion extends UpdateCompanion<Attachment> {
  final Value<String> ownerId;
  final Value<String> role;
  final Value<String?> vehicleId;
  final Value<String?> entryId;
  final Value<String> path;
  final Value<int> rowid;
  const AttachmentsCompanion({
    this.ownerId = const Value.absent(),
    this.role = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.entryId = const Value.absent(),
    this.path = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttachmentsCompanion.insert({
    required String ownerId,
    required String role,
    this.vehicleId = const Value.absent(),
    this.entryId = const Value.absent(),
    required String path,
    this.rowid = const Value.absent(),
  }) : ownerId = Value(ownerId),
       role = Value(role),
       path = Value(path);
  static Insertable<Attachment> custom({
    Expression<String>? ownerId,
    Expression<String>? role,
    Expression<String>? vehicleId,
    Expression<String>? entryId,
    Expression<String>? path,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ownerId != null) 'owner_id': ownerId,
      if (role != null) 'role': role,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (entryId != null) 'entry_id': entryId,
      if (path != null) 'path': path,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttachmentsCompanion copyWith({
    Value<String>? ownerId,
    Value<String>? role,
    Value<String?>? vehicleId,
    Value<String?>? entryId,
    Value<String>? path,
    Value<int>? rowid,
  }) {
    return AttachmentsCompanion(
      ownerId: ownerId ?? this.ownerId,
      role: role ?? this.role,
      vehicleId: vehicleId ?? this.vehicleId,
      entryId: entryId ?? this.entryId,
      path: path ?? this.path,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentsCompanion(')
          ..write('ownerId: $ownerId, ')
          ..write('role: $role, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('entryId: $entryId, ')
          ..write('path: $path, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Budgets extends Table with TableInfo<Budgets, BudgetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Budgets(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES vehicles(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (currency GLOB \'[A-Z][A-Z][A-Z]\')',
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (amount_minor > 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    scope,
    vehicleId,
    currency,
    amountMinor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budgets';
  @override
  VerificationContext validateIntegrity(
    Insertable<BudgetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {scope, currency};
  @override
  BudgetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BudgetRow(
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      ),
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
    );
  }

  @override
  Budgets createAlias(String alias) {
    return Budgets(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY(scope, currency)',
    'CHECK(scope = coalesce(vehicle_id, \'\'))',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class BudgetRow extends DataClass implements Insertable<BudgetRow> {
  final String scope;
  final String? vehicleId;
  final String currency;
  final int amountMinor;
  const BudgetRow({
    required this.scope,
    this.vehicleId,
    required this.currency,
    required this.amountMinor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['scope'] = Variable<String>(scope);
    if (!nullToAbsent || vehicleId != null) {
      map['vehicle_id'] = Variable<String>(vehicleId);
    }
    map['currency'] = Variable<String>(currency);
    map['amount_minor'] = Variable<int>(amountMinor);
    return map;
  }

  BudgetsCompanion toCompanion(bool nullToAbsent) {
    return BudgetsCompanion(
      scope: Value(scope),
      vehicleId: vehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleId),
      currency: Value(currency),
      amountMinor: Value(amountMinor),
    );
  }

  factory BudgetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BudgetRow(
      scope: serializer.fromJson<String>(json['scope']),
      vehicleId: serializer.fromJson<String?>(json['vehicle_id']),
      currency: serializer.fromJson<String>(json['currency']),
      amountMinor: serializer.fromJson<int>(json['amount_minor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'scope': serializer.toJson<String>(scope),
      'vehicle_id': serializer.toJson<String?>(vehicleId),
      'currency': serializer.toJson<String>(currency),
      'amount_minor': serializer.toJson<int>(amountMinor),
    };
  }

  BudgetRow copyWith({
    String? scope,
    Value<String?> vehicleId = const Value.absent(),
    String? currency,
    int? amountMinor,
  }) => BudgetRow(
    scope: scope ?? this.scope,
    vehicleId: vehicleId.present ? vehicleId.value : this.vehicleId,
    currency: currency ?? this.currency,
    amountMinor: amountMinor ?? this.amountMinor,
  );
  BudgetRow copyWithCompanion(BudgetsCompanion data) {
    return BudgetRow(
      scope: data.scope.present ? data.scope.value : this.scope,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      currency: data.currency.present ? data.currency.value : this.currency,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BudgetRow(')
          ..write('scope: $scope, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(scope, vehicleId, currency, amountMinor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BudgetRow &&
          other.scope == this.scope &&
          other.vehicleId == this.vehicleId &&
          other.currency == this.currency &&
          other.amountMinor == this.amountMinor);
}

class BudgetsCompanion extends UpdateCompanion<BudgetRow> {
  final Value<String> scope;
  final Value<String?> vehicleId;
  final Value<String> currency;
  final Value<int> amountMinor;
  final Value<int> rowid;
  const BudgetsCompanion({
    this.scope = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.currency = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BudgetsCompanion.insert({
    required String scope,
    this.vehicleId = const Value.absent(),
    required String currency,
    required int amountMinor,
    this.rowid = const Value.absent(),
  }) : scope = Value(scope),
       currency = Value(currency),
       amountMinor = Value(amountMinor);
  static Insertable<BudgetRow> custom({
    Expression<String>? scope,
    Expression<String>? vehicleId,
    Expression<String>? currency,
    Expression<int>? amountMinor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (scope != null) 'scope': scope,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (currency != null) 'currency': currency,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BudgetsCompanion copyWith({
    Value<String>? scope,
    Value<String?>? vehicleId,
    Value<String>? currency,
    Value<int>? amountMinor,
    Value<int>? rowid,
  }) {
    return BudgetsCompanion(
      scope: scope ?? this.scope,
      vehicleId: vehicleId ?? this.vehicleId,
      currency: currency ?? this.currency,
      amountMinor: amountMinor ?? this.amountMinor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BudgetsCompanion(')
          ..write('scope: $scope, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class RecurringExpenseTemplates extends Table
    with TableInfo<RecurringExpenseTemplates, RecurringExpenseTemplate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  RecurringExpenseTemplates(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES vehicles(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES expense_categories(id)ON DELETE RESTRICT',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(trim(title)) > 0)',
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (currency GLOB \'[A-Z][A-Z][A-Z]\')',
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (amount_minor > 0)',
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (interval_days > 0)',
  );
  static const VerificationMeta _nextDueMeta = const VerificationMeta(
    'nextDue',
  );
  late final GeneratedColumn<String> nextDue = GeneratedColumn<String>(
    'next_due',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    categoryId,
    title,
    currency,
    amountMinor,
    intervalDays,
    nextDue,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_expense_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecurringExpenseTemplate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intervalDaysMeta);
    }
    if (data.containsKey('next_due')) {
      context.handle(
        _nextDueMeta,
        nextDue.isAcceptableOrUnknown(data['next_due']!, _nextDueMeta),
      );
    } else if (isInserting) {
      context.missing(_nextDueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecurringExpenseTemplate map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurringExpenseTemplate(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      nextDue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_due'],
      )!,
    );
  }

  @override
  RecurringExpenseTemplates createAlias(String alias) {
    return RecurringExpenseTemplates(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class RecurringExpenseTemplate extends DataClass
    implements Insertable<RecurringExpenseTemplate> {
  final String id;
  final String vehicleId;
  final String categoryId;
  final String title;
  final String currency;
  final int amountMinor;
  final int intervalDays;
  final String nextDue;
  const RecurringExpenseTemplate({
    required this.id,
    required this.vehicleId,
    required this.categoryId,
    required this.title,
    required this.currency,
    required this.amountMinor,
    required this.intervalDays,
    required this.nextDue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['category_id'] = Variable<String>(categoryId);
    map['title'] = Variable<String>(title);
    map['currency'] = Variable<String>(currency);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['interval_days'] = Variable<int>(intervalDays);
    map['next_due'] = Variable<String>(nextDue);
    return map;
  }

  RecurringExpenseTemplatesCompanion toCompanion(bool nullToAbsent) {
    return RecurringExpenseTemplatesCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      categoryId: Value(categoryId),
      title: Value(title),
      currency: Value(currency),
      amountMinor: Value(amountMinor),
      intervalDays: Value(intervalDays),
      nextDue: Value(nextDue),
    );
  }

  factory RecurringExpenseTemplate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurringExpenseTemplate(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicle_id']),
      categoryId: serializer.fromJson<String>(json['category_id']),
      title: serializer.fromJson<String>(json['title']),
      currency: serializer.fromJson<String>(json['currency']),
      amountMinor: serializer.fromJson<int>(json['amount_minor']),
      intervalDays: serializer.fromJson<int>(json['interval_days']),
      nextDue: serializer.fromJson<String>(json['next_due']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicle_id': serializer.toJson<String>(vehicleId),
      'category_id': serializer.toJson<String>(categoryId),
      'title': serializer.toJson<String>(title),
      'currency': serializer.toJson<String>(currency),
      'amount_minor': serializer.toJson<int>(amountMinor),
      'interval_days': serializer.toJson<int>(intervalDays),
      'next_due': serializer.toJson<String>(nextDue),
    };
  }

  RecurringExpenseTemplate copyWith({
    String? id,
    String? vehicleId,
    String? categoryId,
    String? title,
    String? currency,
    int? amountMinor,
    int? intervalDays,
    String? nextDue,
  }) => RecurringExpenseTemplate(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    categoryId: categoryId ?? this.categoryId,
    title: title ?? this.title,
    currency: currency ?? this.currency,
    amountMinor: amountMinor ?? this.amountMinor,
    intervalDays: intervalDays ?? this.intervalDays,
    nextDue: nextDue ?? this.nextDue,
  );
  RecurringExpenseTemplate copyWithCompanion(
    RecurringExpenseTemplatesCompanion data,
  ) {
    return RecurringExpenseTemplate(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      title: data.title.present ? data.title.value : this.title,
      currency: data.currency.present ? data.currency.value : this.currency,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      nextDue: data.nextDue.present ? data.nextDue.value : this.nextDue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurringExpenseTemplate(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('categoryId: $categoryId, ')
          ..write('title: $title, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('nextDue: $nextDue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    categoryId,
    title,
    currency,
    amountMinor,
    intervalDays,
    nextDue,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurringExpenseTemplate &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.categoryId == this.categoryId &&
          other.title == this.title &&
          other.currency == this.currency &&
          other.amountMinor == this.amountMinor &&
          other.intervalDays == this.intervalDays &&
          other.nextDue == this.nextDue);
}

class RecurringExpenseTemplatesCompanion
    extends UpdateCompanion<RecurringExpenseTemplate> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> categoryId;
  final Value<String> title;
  final Value<String> currency;
  final Value<int> amountMinor;
  final Value<int> intervalDays;
  final Value<String> nextDue;
  final Value<int> rowid;
  const RecurringExpenseTemplatesCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.title = const Value.absent(),
    this.currency = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.nextDue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecurringExpenseTemplatesCompanion.insert({
    required String id,
    required String vehicleId,
    required String categoryId,
    required String title,
    required String currency,
    required int amountMinor,
    required int intervalDays,
    required String nextDue,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       categoryId = Value(categoryId),
       title = Value(title),
       currency = Value(currency),
       amountMinor = Value(amountMinor),
       intervalDays = Value(intervalDays),
       nextDue = Value(nextDue);
  static Insertable<RecurringExpenseTemplate> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? categoryId,
    Expression<String>? title,
    Expression<String>? currency,
    Expression<int>? amountMinor,
    Expression<int>? intervalDays,
    Expression<String>? nextDue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (categoryId != null) 'category_id': categoryId,
      if (title != null) 'title': title,
      if (currency != null) 'currency': currency,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (nextDue != null) 'next_due': nextDue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecurringExpenseTemplatesCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? categoryId,
    Value<String>? title,
    Value<String>? currency,
    Value<int>? amountMinor,
    Value<int>? intervalDays,
    Value<String>? nextDue,
    Value<int>? rowid,
  }) {
    return RecurringExpenseTemplatesCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      currency: currency ?? this.currency,
      amountMinor: amountMinor ?? this.amountMinor,
      intervalDays: intervalDays ?? this.intervalDays,
      nextDue: nextDue ?? this.nextDue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (nextDue.present) {
      map['next_due'] = Variable<String>(nextDue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurringExpenseTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('categoryId: $categoryId, ')
          ..write('title: $title, ')
          ..write('currency: $currency, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('nextDue: $nextDue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final Vehicles vehicles = Vehicles(this);
  late final ExpenseCategories expenseCategories = ExpenseCategories(this);
  late final Entries entries = Entries(this);
  late final Index entriesChronological = Index(
    'entries_chronological',
    'CREATE INDEX entries_chronological ON entries (recorded_at DESC, id DESC)',
  );
  late final Index entriesByVehicle = Index(
    'entries_by_vehicle',
    'CREATE INDEX entries_by_vehicle ON entries (vehicle_id, recorded_at DESC, id DESC)',
  );
  late final Index entriesByKind = Index(
    'entries_by_kind',
    'CREATE INDEX entries_by_kind ON entries (kind, recorded_at DESC, id DESC)',
  );
  late final Index entriesReminderDue = Index(
    'entries_reminder_due',
    'CREATE INDEX entries_reminder_due ON entries (kind, completed, due_date)',
  );
  late final Index entriesBySource = Index(
    'entries_by_source',
    'CREATE INDEX entries_by_source ON entries (source_id)',
  );
  late final OdometerReadings odometerReadings = OdometerReadings(this);
  late final ExpenseLedger expenseLedger = ExpenseLedger(this);
  late final Index ledgerByCategory = Index(
    'ledger_by_category',
    'CREATE INDEX ledger_by_category ON expense_ledger (category_id, currency, entry_id)',
  );
  late final FuelEntries fuelEntries = FuelEntries(this);
  late final ChargingEntries chargingEntries = ChargingEntries(this);
  late final ServiceRecords serviceRecords = ServiceRecords(this);
  late final ServiceParts serviceParts = ServiceParts(this);
  late final Reminders reminders = Reminders(this);
  late final Documents documents = Documents(this);
  late final Warranties warranties = Warranties(this);
  late final Attachments attachments = Attachments(this);
  late final Index attachmentsByEntry = Index(
    'attachments_by_entry',
    'CREATE INDEX attachments_by_entry ON attachments (entry_id)',
  );
  late final Index attachmentsByVehicle = Index(
    'attachments_by_vehicle',
    'CREATE INDEX attachments_by_vehicle ON attachments (vehicle_id)',
  );
  late final Budgets budgets = Budgets(this);
  late final RecurringExpenseTemplates recurringExpenseTemplates =
      RecurringExpenseTemplates(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    vehicles,
    expenseCategories,
    entries,
    entriesChronological,
    entriesByVehicle,
    entriesByKind,
    entriesReminderDue,
    entriesBySource,
    odometerReadings,
    expenseLedger,
    ledgerByCategory,
    fuelEntries,
    chargingEntries,
    serviceRecords,
    serviceParts,
    reminders,
    documents,
    warranties,
    attachments,
    attachmentsByEntry,
    attachmentsByVehicle,
    budgets,
    recurringExpenseTemplates,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('odometer_readings', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('expense_ledger', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fuel_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('charging_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'service_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_parts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reminders', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('documents', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('warranties', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'service_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('warranties', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'documents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('warranties', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('attachments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('attachments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('budgets', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('recurring_expense_templates', kind: UpdateKind.delete),
      ],
    ),
  ]);
}

typedef $VehiclesCreateCompanionBuilder = VehiclesCompanion Function({
  required String id,
  required String name,
  required String type,
  required String fuelType,
  required String manufacturer,
  required String model,
  required String variant,
  required String registration,
  required String transmission,
  required String color,
  required String notes,
  Value<int?> year,
  Value<int?> purchaseMinor,
  required String purchaseCurrency,
  Value<String?> purchasedAt,
  required int initialOdometer,
  Value<int?> tankCapacity,
  Value<int?> batteryCapacity,
  Value<bool> archived,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $VehiclesUpdateCompanionBuilder = VehiclesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> type,
  Value<String> fuelType,
  Value<String> manufacturer,
  Value<String> model,
  Value<String> variant,
  Value<String> registration,
  Value<String> transmission,
  Value<String> color,
  Value<String> notes,
  Value<int?> year,
  Value<int?> purchaseMinor,
  Value<String> purchaseCurrency,
  Value<String?> purchasedAt,
  Value<int> initialOdometer,
  Value<int?> tankCapacity,
  Value<int?> batteryCapacity,
  Value<bool> archived,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $VehiclesReferences
    extends BaseReferences<_$AppDatabase, Vehicles, VehicleRow> {
  $VehiclesReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<Entries, List<EntryRow>> _entriesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.entries,
    aliasName: 'vehicles__id__entries__vehicle_id',
  );

  $EntriesProcessedTableManager get entriesRefs {
    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_entriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<Attachments, List<Attachment>>
  _attachmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attachments,
    aliasName: 'vehicles__id__attachments__vehicle_id',
  );

  $AttachmentsProcessedTableManager get attachmentsRefs {
    final manager = $AttachmentsTableManager(
      $_db,
      $_db.attachments,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_attachmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<Budgets, List<BudgetRow>> _budgetsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.budgets,
    aliasName: 'vehicles__id__budgets__vehicle_id',
  );

  $BudgetsProcessedTableManager get budgetsRefs {
    final manager = $BudgetsTableManager(
      $_db,
      $_db.budgets,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_budgetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    RecurringExpenseTemplates,
    List<RecurringExpenseTemplate>
  >
  _recurringExpenseTemplatesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recurringExpenseTemplates,
        aliasName: 'vehicles__id__recurring_expense_templates__vehicle_id',
      );

  $RecurringExpenseTemplatesProcessedTableManager
  get recurringExpenseTemplatesRefs {
    final manager = $RecurringExpenseTemplatesTableManager(
      $_db,
      $_db.recurringExpenseTemplates,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recurringExpenseTemplatesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $VehiclesFilterComposer extends Composer<_$AppDatabase, Vehicles> {
  $VehiclesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variant => $composableBuilder(
    column: $table.variant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registration => $composableBuilder(
    column: $table.registration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transmission => $composableBuilder(
    column: $table.transmission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get purchaseMinor => $composableBuilder(
    column: $table.purchaseMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purchaseCurrency => $composableBuilder(
    column: $table.purchaseCurrency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get initialOdometer => $composableBuilder(
    column: $table.initialOdometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tankCapacity => $composableBuilder(
    column: $table.tankCapacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batteryCapacity => $composableBuilder(
    column: $table.batteryCapacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> entriesRefs(
    Expression<bool> Function($EntriesFilterComposer f) f,
  ) {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> attachmentsRefs(
    Expression<bool> Function($AttachmentsFilterComposer f) f,
  ) {
    final $AttachmentsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attachments,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AttachmentsFilterComposer(
            $db: $db,
            $table: $db.attachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> budgetsRefs(
    Expression<bool> Function($BudgetsFilterComposer f) f,
  ) {
    final $BudgetsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $BudgetsFilterComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recurringExpenseTemplatesRefs(
    Expression<bool> Function($RecurringExpenseTemplatesFilterComposer f) f,
  ) {
    final $RecurringExpenseTemplatesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recurringExpenseTemplates,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RecurringExpenseTemplatesFilterComposer(
            $db: $db,
            $table: $db.recurringExpenseTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $VehiclesOrderingComposer extends Composer<_$AppDatabase, Vehicles> {
  $VehiclesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variant => $composableBuilder(
    column: $table.variant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registration => $composableBuilder(
    column: $table.registration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transmission => $composableBuilder(
    column: $table.transmission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get purchaseMinor => $composableBuilder(
    column: $table.purchaseMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchaseCurrency => $composableBuilder(
    column: $table.purchaseCurrency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get initialOdometer => $composableBuilder(
    column: $table.initialOdometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tankCapacity => $composableBuilder(
    column: $table.tankCapacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batteryCapacity => $composableBuilder(
    column: $table.batteryCapacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $VehiclesAnnotationComposer extends Composer<_$AppDatabase, Vehicles> {
  $VehiclesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get fuelType =>
      $composableBuilder(column: $table.fuelType, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get variant =>
      $composableBuilder(column: $table.variant, builder: (column) => column);

  GeneratedColumn<String> get registration => $composableBuilder(
    column: $table.registration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transmission => $composableBuilder(
    column: $table.transmission,
    builder: (column) => column,
  );

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get purchaseMinor => $composableBuilder(
    column: $table.purchaseMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get purchaseCurrency => $composableBuilder(
    column: $table.purchaseCurrency,
    builder: (column) => column,
  );

  GeneratedColumn<String> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get initialOdometer => $composableBuilder(
    column: $table.initialOdometer,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tankCapacity => $composableBuilder(
    column: $table.tankCapacity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get batteryCapacity => $composableBuilder(
    column: $table.batteryCapacity,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> entriesRefs<T extends Object>(
    Expression<T> Function($EntriesAnnotationComposer a) f,
  ) {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> attachmentsRefs<T extends Object>(
    Expression<T> Function($AttachmentsAnnotationComposer a) f,
  ) {
    final $AttachmentsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attachments,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AttachmentsAnnotationComposer(
            $db: $db,
            $table: $db.attachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> budgetsRefs<T extends Object>(
    Expression<T> Function($BudgetsAnnotationComposer a) f,
  ) {
    final $BudgetsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $BudgetsAnnotationComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recurringExpenseTemplatesRefs<T extends Object>(
    Expression<T> Function($RecurringExpenseTemplatesAnnotationComposer a) f,
  ) {
    final $RecurringExpenseTemplatesAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recurringExpenseTemplates,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $RecurringExpenseTemplatesAnnotationComposer(
                $db: $db,
                $table: $db.recurringExpenseTemplates,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $VehiclesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Vehicles,
          VehicleRow,
          $VehiclesFilterComposer,
          $VehiclesOrderingComposer,
          $VehiclesAnnotationComposer,
          $VehiclesCreateCompanionBuilder,
          $VehiclesUpdateCompanionBuilder,
          (VehicleRow, $VehiclesReferences),
          VehicleRow,
          PrefetchHooks Function({
            bool entriesRefs,
            bool attachmentsRefs,
            bool budgetsRefs,
            bool recurringExpenseTemplatesRefs,
          })
        > {
  $VehiclesTableManager(_$AppDatabase db, Vehicles table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $VehiclesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $VehiclesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $VehiclesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> fuelType = const Value.absent(),
                Value<String> manufacturer = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<String> variant = const Value.absent(),
                Value<String> registration = const Value.absent(),
                Value<String> transmission = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<int?> purchaseMinor = const Value.absent(),
                Value<String> purchaseCurrency = const Value.absent(),
                Value<String?> purchasedAt = const Value.absent(),
                Value<int> initialOdometer = const Value.absent(),
                Value<int?> tankCapacity = const Value.absent(),
                Value<int?> batteryCapacity = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                name: name,
                type: type,
                fuelType: fuelType,
                manufacturer: manufacturer,
                model: model,
                variant: variant,
                registration: registration,
                transmission: transmission,
                color: color,
                notes: notes,
                year: year,
                purchaseMinor: purchaseMinor,
                purchaseCurrency: purchaseCurrency,
                purchasedAt: purchasedAt,
                initialOdometer: initialOdometer,
                tankCapacity: tankCapacity,
                batteryCapacity: batteryCapacity,
                archived: archived,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String type,
                required String fuelType,
                required String manufacturer,
                required String model,
                required String variant,
                required String registration,
                required String transmission,
                required String color,
                required String notes,
                Value<int?> year = const Value.absent(),
                Value<int?> purchaseMinor = const Value.absent(),
                required String purchaseCurrency,
                Value<String?> purchasedAt = const Value.absent(),
                required int initialOdometer,
                Value<int?> tankCapacity = const Value.absent(),
                Value<int?> batteryCapacity = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                name: name,
                type: type,
                fuelType: fuelType,
                manufacturer: manufacturer,
                model: model,
                variant: variant,
                registration: registration,
                transmission: transmission,
                color: color,
                notes: notes,
                year: year,
                purchaseMinor: purchaseMinor,
                purchaseCurrency: purchaseCurrency,
                purchasedAt: purchasedAt,
                initialOdometer: initialOdometer,
                tankCapacity: tankCapacity,
                batteryCapacity: batteryCapacity,
                archived: archived,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Vehicles, VehicleRow>(table),
                  $VehiclesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                entriesRefs = false,
                attachmentsRefs = false,
                budgetsRefs = false,
                recurringExpenseTemplatesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (entriesRefs) db.entries,
                    if (attachmentsRefs) db.attachments,
                    if (budgetsRefs) db.budgets,
                    if (recurringExpenseTemplatesRefs)
                      db.recurringExpenseTemplates,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (entriesRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          Vehicles,
                          EntryRow,
                          Entries
                        >(
                          currentTable: table,
                          referencedTable: $VehiclesReferences
                              ._entriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $VehiclesReferences(db, table, p0).entriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (attachmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          Vehicles,
                          Attachment,
                          Attachments
                        >(
                          currentTable: table,
                          referencedTable: $VehiclesReferences
                              ._attachmentsRefsTable(db),
                          managerFromTypedResult: (p0) => $VehiclesReferences(
                            db,
                            table,
                            p0,
                          ).attachmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (budgetsRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          Vehicles,
                          BudgetRow,
                          Budgets
                        >(
                          currentTable: table,
                          referencedTable: $VehiclesReferences
                              ._budgetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $VehiclesReferences(db, table, p0).budgetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (recurringExpenseTemplatesRefs)
                        await $_getPrefetchedDataByColumns<
                          VehicleRow,
                          Vehicles,
                          RecurringExpenseTemplate,
                          RecurringExpenseTemplates
                        >(
                          currentTable: table,
                          referencedTable: $VehiclesReferences
                              ._recurringExpenseTemplatesRefsTable(db),
                          managerFromTypedResult: (p0) => $VehiclesReferences(
                            db,
                            table,
                            p0,
                          ).recurringExpenseTemplatesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $VehiclesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Vehicles,
      VehicleRow,
      $VehiclesFilterComposer,
      $VehiclesOrderingComposer,
      $VehiclesAnnotationComposer,
      $VehiclesCreateCompanionBuilder,
      $VehiclesUpdateCompanionBuilder,
      (VehicleRow, $VehiclesReferences),
      VehicleRow,
      PrefetchHooks Function({
        bool entriesRefs,
        bool attachmentsRefs,
        bool budgetsRefs,
        bool recurringExpenseTemplatesRefs,
      })
    >;
typedef $ExpenseCategoriesCreateCompanionBuilder =
    ExpenseCategoriesCompanion Function({
      required String id,
      required String name,
      required int icon,
      required int color,
      Value<bool> builtIn,
      Value<int> rowid,
    });
typedef $ExpenseCategoriesUpdateCompanionBuilder =
    ExpenseCategoriesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> icon,
      Value<int> color,
      Value<bool> builtIn,
      Value<int> rowid,
    });

final class $ExpenseCategoriesReferences
    extends
        BaseReferences<_$AppDatabase, ExpenseCategories, ExpenseCategoryRow> {
  $ExpenseCategoriesReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<ExpenseLedger, List<ExpenseLedgerData>>
  _expenseLedgerRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.expenseLedger,
    aliasName: 'expense_categories__id__expense_ledger__category_id',
  );

  $ExpenseLedgerProcessedTableManager get expenseLedgerRefs {
    final manager = $ExpenseLedgerTableManager(
      $_db,
      $_db.expenseLedger,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_expenseLedgerRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    RecurringExpenseTemplates,
    List<RecurringExpenseTemplate>
  >
  _recurringExpenseTemplatesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recurringExpenseTemplates,
        aliasName:
            'expense_categories__id__recurring_expense_templates__category_id',
      );

  $RecurringExpenseTemplatesProcessedTableManager
  get recurringExpenseTemplatesRefs {
    final manager = $RecurringExpenseTemplatesTableManager(
      $_db,
      $_db.recurringExpenseTemplates,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recurringExpenseTemplatesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $ExpenseCategoriesFilterComposer
    extends Composer<_$AppDatabase, ExpenseCategories> {
  $ExpenseCategoriesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get builtIn => $composableBuilder(
    column: $table.builtIn,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> expenseLedgerRefs(
    Expression<bool> Function($ExpenseLedgerFilterComposer f) f,
  ) {
    final $ExpenseLedgerFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenseLedger,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseLedgerFilterComposer(
            $db: $db,
            $table: $db.expenseLedger,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recurringExpenseTemplatesRefs(
    Expression<bool> Function($RecurringExpenseTemplatesFilterComposer f) f,
  ) {
    final $RecurringExpenseTemplatesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recurringExpenseTemplates,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RecurringExpenseTemplatesFilterComposer(
            $db: $db,
            $table: $db.recurringExpenseTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $ExpenseCategoriesOrderingComposer
    extends Composer<_$AppDatabase, ExpenseCategories> {
  $ExpenseCategoriesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get builtIn => $composableBuilder(
    column: $table.builtIn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ExpenseCategoriesAnnotationComposer
    extends Composer<_$AppDatabase, ExpenseCategories> {
  $ExpenseCategoriesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<bool> get builtIn =>
      $composableBuilder(column: $table.builtIn, builder: (column) => column);

  Expression<T> expenseLedgerRefs<T extends Object>(
    Expression<T> Function($ExpenseLedgerAnnotationComposer a) f,
  ) {
    final $ExpenseLedgerAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenseLedger,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseLedgerAnnotationComposer(
            $db: $db,
            $table: $db.expenseLedger,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recurringExpenseTemplatesRefs<T extends Object>(
    Expression<T> Function($RecurringExpenseTemplatesAnnotationComposer a) f,
  ) {
    final $RecurringExpenseTemplatesAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recurringExpenseTemplates,
          getReferencedColumn: (t) => t.categoryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $RecurringExpenseTemplatesAnnotationComposer(
                $db: $db,
                $table: $db.recurringExpenseTemplates,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $ExpenseCategoriesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ExpenseCategories,
          ExpenseCategoryRow,
          $ExpenseCategoriesFilterComposer,
          $ExpenseCategoriesOrderingComposer,
          $ExpenseCategoriesAnnotationComposer,
          $ExpenseCategoriesCreateCompanionBuilder,
          $ExpenseCategoriesUpdateCompanionBuilder,
          (ExpenseCategoryRow, $ExpenseCategoriesReferences),
          ExpenseCategoryRow,
          PrefetchHooks Function({
            bool expenseLedgerRefs,
            bool recurringExpenseTemplatesRefs,
          })
        > {
  $ExpenseCategoriesTableManager(_$AppDatabase db, ExpenseCategories table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ExpenseCategoriesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ExpenseCategoriesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ExpenseCategoriesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> icon = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<bool> builtIn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpenseCategoriesCompanion(
                id: id,
                name: name,
                icon: icon,
                color: color,
                builtIn: builtIn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int icon,
                required int color,
                Value<bool> builtIn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpenseCategoriesCompanion.insert(
                id: id,
                name: name,
                icon: icon,
                color: color,
                builtIn: builtIn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ExpenseCategories, ExpenseCategoryRow>(table),
                  $ExpenseCategoriesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                expenseLedgerRefs = false,
                recurringExpenseTemplatesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (expenseLedgerRefs) db.expenseLedger,
                    if (recurringExpenseTemplatesRefs)
                      db.recurringExpenseTemplates,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (expenseLedgerRefs)
                        await $_getPrefetchedDataByColumns<
                          ExpenseCategoryRow,
                          ExpenseCategories,
                          ExpenseLedgerData,
                          ExpenseLedger
                        >(
                          currentTable: table,
                          referencedTable: $ExpenseCategoriesReferences
                              ._expenseLedgerRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $ExpenseCategoriesReferences(
                                db,
                                table,
                                p0,
                              ).expenseLedgerRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                      if (recurringExpenseTemplatesRefs)
                        await $_getPrefetchedDataByColumns<
                          ExpenseCategoryRow,
                          ExpenseCategories,
                          RecurringExpenseTemplate,
                          RecurringExpenseTemplates
                        >(
                          currentTable: table,
                          referencedTable: $ExpenseCategoriesReferences
                              ._recurringExpenseTemplatesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $ExpenseCategoriesReferences(
                                db,
                                table,
                                p0,
                              ).recurringExpenseTemplatesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $ExpenseCategoriesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ExpenseCategories,
      ExpenseCategoryRow,
      $ExpenseCategoriesFilterComposer,
      $ExpenseCategoriesOrderingComposer,
      $ExpenseCategoriesAnnotationComposer,
      $ExpenseCategoriesCreateCompanionBuilder,
      $ExpenseCategoriesUpdateCompanionBuilder,
      (ExpenseCategoryRow, $ExpenseCategoriesReferences),
      ExpenseCategoryRow,
      PrefetchHooks Function({
        bool expenseLedgerRefs,
        bool recurringExpenseTemplatesRefs,
      })
    >;
typedef $EntriesCreateCompanionBuilder = EntriesCompanion Function({
  required String id,
  Value<String?> vehicleId,
  required String kind,
  required int recordedAt,
  required String title,
  required String notes,
  Value<String?> dueDate,
  Value<int?> dueOdometer,
  required String details,
  Value<bool> completed,
  Value<String?> sourceId,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $EntriesUpdateCompanionBuilder = EntriesCompanion Function({
  Value<String> id,
  Value<String?> vehicleId,
  Value<String> kind,
  Value<int> recordedAt,
  Value<String> title,
  Value<String> notes,
  Value<String?> dueDate,
  Value<int?> dueOdometer,
  Value<String> details,
  Value<bool> completed,
  Value<String?> sourceId,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $EntriesReferences
    extends BaseReferences<_$AppDatabase, Entries, EntryRow> {
  $EntriesReferences(super.$_db, super.$_table, super.$_typedResult);

  static Vehicles _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('entries__vehicle_id__vehicles__id');

  $VehiclesProcessedTableManager? get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id');
    if ($_column == null) return null;
    final manager = $VehiclesTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static Entries _sourceIdTable(_$AppDatabase db) =>
      db.entries.createAlias('entries__source_id__entries__id');

  $EntriesProcessedTableManager? get sourceId {
    final $_column = $_itemColumn<String>('source_id');
    if ($_column == null) return null;
    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<OdometerReadings, List<OdometerReading>>
  _odometerReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.odometerReadings,
    aliasName: 'entries__id__odometer_readings__entry_id',
  );

  $OdometerReadingsProcessedTableManager get odometerReadingsRefs {
    final manager = $OdometerReadingsTableManager(
      $_db,
      $_db.odometerReadings,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _odometerReadingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<ExpenseLedger, List<ExpenseLedgerData>>
  _expenseLedgerRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.expenseLedger,
    aliasName: 'entries__id__expense_ledger__entry_id',
  );

  $ExpenseLedgerProcessedTableManager get expenseLedgerRefs {
    final manager = $ExpenseLedgerTableManager(
      $_db,
      $_db.expenseLedger,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_expenseLedgerRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<FuelEntries, List<FuelEntry>>
  _fuelEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fuelEntries,
    aliasName: 'entries__id__fuel_entries__entry_id',
  );

  $FuelEntriesProcessedTableManager get fuelEntriesRefs {
    final manager = $FuelEntriesTableManager(
      $_db,
      $_db.fuelEntries,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_fuelEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<ChargingEntries, List<ChargingEntry>>
  _chargingEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.chargingEntries,
    aliasName: 'entries__id__charging_entries__entry_id',
  );

  $ChargingEntriesProcessedTableManager get chargingEntriesRefs {
    final manager = $ChargingEntriesTableManager(
      $_db,
      $_db.chargingEntries,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _chargingEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<ServiceRecords, List<ServiceRecord>>
  _serviceRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.serviceRecords,
    aliasName: 'entries__id__service_records__entry_id',
  );

  $ServiceRecordsProcessedTableManager get serviceRecordsRefs {
    final manager = $ServiceRecordsTableManager(
      $_db,
      $_db.serviceRecords,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_serviceRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<Reminders, List<Reminder>> _remindersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.reminders,
    aliasName: 'entries__id__reminders__entry_id',
  );

  $RemindersProcessedTableManager get remindersRefs {
    final manager = $RemindersTableManager(
      $_db,
      $_db.reminders,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_remindersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<Documents, List<Document>> _documentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.documents,
    aliasName: 'entries__id__documents__entry_id',
  );

  $DocumentsProcessedTableManager get documentsRefs {
    final manager = $DocumentsTableManager(
      $_db,
      $_db.documents,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_documentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<Warranties, List<Warranty>> _warrantiesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.warranties,
    aliasName: 'entries__id__warranties__entry_id',
  );

  $WarrantiesProcessedTableManager get warrantiesRefs {
    final manager = $WarrantiesTableManager(
      $_db,
      $_db.warranties,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_warrantiesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<Attachments, List<Attachment>>
  _attachmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attachments,
    aliasName: 'entries__id__attachments__entry_id',
  );

  $AttachmentsProcessedTableManager get attachmentsRefs {
    final manager = $AttachmentsTableManager(
      $_db,
      $_db.attachments,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_attachmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $EntriesFilterComposer extends Composer<_$AppDatabase, Entries> {
  $EntriesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueOdometer => $composableBuilder(
    column: $table.dueOdometer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $VehiclesFilterComposer get vehicleId {
    final $VehiclesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $EntriesFilterComposer get sourceId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> odometerReadingsRefs(
    Expression<bool> Function($OdometerReadingsFilterComposer f) f,
  ) {
    final $OdometerReadingsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.odometerReadings,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $OdometerReadingsFilterComposer(
            $db: $db,
            $table: $db.odometerReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> expenseLedgerRefs(
    Expression<bool> Function($ExpenseLedgerFilterComposer f) f,
  ) {
    final $ExpenseLedgerFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenseLedger,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseLedgerFilterComposer(
            $db: $db,
            $table: $db.expenseLedger,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fuelEntriesRefs(
    Expression<bool> Function($FuelEntriesFilterComposer f) f,
  ) {
    final $FuelEntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelEntries,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FuelEntriesFilterComposer(
            $db: $db,
            $table: $db.fuelEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> chargingEntriesRefs(
    Expression<bool> Function($ChargingEntriesFilterComposer f) f,
  ) {
    final $ChargingEntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargingEntries,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChargingEntriesFilterComposer(
            $db: $db,
            $table: $db.chargingEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> serviceRecordsRefs(
    Expression<bool> Function($ServiceRecordsFilterComposer f) f,
  ) {
    final $ServiceRecordsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceRecords,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ServiceRecordsFilterComposer(
            $db: $db,
            $table: $db.serviceRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> remindersRefs(
    Expression<bool> Function($RemindersFilterComposer f) f,
  ) {
    final $RemindersFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RemindersFilterComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> documentsRefs(
    Expression<bool> Function($DocumentsFilterComposer f) f,
  ) {
    final $DocumentsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $DocumentsFilterComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> warrantiesRefs(
    Expression<bool> Function($WarrantiesFilterComposer f) f,
  ) {
    final $WarrantiesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.warranties,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WarrantiesFilterComposer(
            $db: $db,
            $table: $db.warranties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> attachmentsRefs(
    Expression<bool> Function($AttachmentsFilterComposer f) f,
  ) {
    final $AttachmentsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attachments,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AttachmentsFilterComposer(
            $db: $db,
            $table: $db.attachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $EntriesOrderingComposer extends Composer<_$AppDatabase, Entries> {
  $EntriesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueOdometer => $composableBuilder(
    column: $table.dueOdometer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $VehiclesOrderingComposer get vehicleId {
    final $VehiclesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $EntriesOrderingComposer get sourceId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $EntriesAnnotationComposer extends Composer<_$AppDatabase, Entries> {
  $EntriesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<int> get dueOdometer => $composableBuilder(
    column: $table.dueOdometer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $VehiclesAnnotationComposer get vehicleId {
    final $VehiclesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $EntriesAnnotationComposer get sourceId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> odometerReadingsRefs<T extends Object>(
    Expression<T> Function($OdometerReadingsAnnotationComposer a) f,
  ) {
    final $OdometerReadingsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.odometerReadings,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $OdometerReadingsAnnotationComposer(
            $db: $db,
            $table: $db.odometerReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> expenseLedgerRefs<T extends Object>(
    Expression<T> Function($ExpenseLedgerAnnotationComposer a) f,
  ) {
    final $ExpenseLedgerAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expenseLedger,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseLedgerAnnotationComposer(
            $db: $db,
            $table: $db.expenseLedger,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fuelEntriesRefs<T extends Object>(
    Expression<T> Function($FuelEntriesAnnotationComposer a) f,
  ) {
    final $FuelEntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelEntries,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FuelEntriesAnnotationComposer(
            $db: $db,
            $table: $db.fuelEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> chargingEntriesRefs<T extends Object>(
    Expression<T> Function($ChargingEntriesAnnotationComposer a) f,
  ) {
    final $ChargingEntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chargingEntries,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ChargingEntriesAnnotationComposer(
            $db: $db,
            $table: $db.chargingEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> serviceRecordsRefs<T extends Object>(
    Expression<T> Function($ServiceRecordsAnnotationComposer a) f,
  ) {
    final $ServiceRecordsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceRecords,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ServiceRecordsAnnotationComposer(
            $db: $db,
            $table: $db.serviceRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> remindersRefs<T extends Object>(
    Expression<T> Function($RemindersAnnotationComposer a) f,
  ) {
    final $RemindersAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $RemindersAnnotationComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> documentsRefs<T extends Object>(
    Expression<T> Function($DocumentsAnnotationComposer a) f,
  ) {
    final $DocumentsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.documents,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $DocumentsAnnotationComposer(
            $db: $db,
            $table: $db.documents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> warrantiesRefs<T extends Object>(
    Expression<T> Function($WarrantiesAnnotationComposer a) f,
  ) {
    final $WarrantiesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.warranties,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $WarrantiesAnnotationComposer(
            $db: $db,
            $table: $db.warranties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> attachmentsRefs<T extends Object>(
    Expression<T> Function($AttachmentsAnnotationComposer a) f,
  ) {
    final $AttachmentsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attachments,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AttachmentsAnnotationComposer(
            $db: $db,
            $table: $db.attachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $EntriesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Entries,
          EntryRow,
          $EntriesFilterComposer,
          $EntriesOrderingComposer,
          $EntriesAnnotationComposer,
          $EntriesCreateCompanionBuilder,
          $EntriesUpdateCompanionBuilder,
          (EntryRow, $EntriesReferences),
          EntryRow,
          PrefetchHooks Function({
            bool vehicleId,
            bool sourceId,
            bool odometerReadingsRefs,
            bool expenseLedgerRefs,
            bool fuelEntriesRefs,
            bool chargingEntriesRefs,
            bool serviceRecordsRefs,
            bool remindersRefs,
            bool documentsRefs,
            bool warrantiesRefs,
            bool attachmentsRefs,
          })
        > {
  $EntriesTableManager(_$AppDatabase db, Entries table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $EntriesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $EntriesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $EntriesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> vehicleId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> recordedAt = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> dueDate = const Value.absent(),
                Value<int?> dueOdometer = const Value.absent(),
                Value<String> details = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<String?> sourceId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EntriesCompanion(
                id: id,
                vehicleId: vehicleId,
                kind: kind,
                recordedAt: recordedAt,
                title: title,
                notes: notes,
                dueDate: dueDate,
                dueOdometer: dueOdometer,
                details: details,
                completed: completed,
                sourceId: sourceId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> vehicleId = const Value.absent(),
                required String kind,
                required int recordedAt,
                required String title,
                required String notes,
                Value<String?> dueDate = const Value.absent(),
                Value<int?> dueOdometer = const Value.absent(),
                required String details,
                Value<bool> completed = const Value.absent(),
                Value<String?> sourceId = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => EntriesCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                kind: kind,
                recordedAt: recordedAt,
                title: title,
                notes: notes,
                dueDate: dueDate,
                dueOdometer: dueOdometer,
                details: details,
                completed: completed,
                sourceId: sourceId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Entries, EntryRow>(table),
                  $EntriesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vehicleId = false,
                sourceId = false,
                odometerReadingsRefs = false,
                expenseLedgerRefs = false,
                fuelEntriesRefs = false,
                chargingEntriesRefs = false,
                serviceRecordsRefs = false,
                remindersRefs = false,
                documentsRefs = false,
                warrantiesRefs = false,
                attachmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (odometerReadingsRefs) db.odometerReadings,
                    if (expenseLedgerRefs) db.expenseLedger,
                    if (fuelEntriesRefs) db.fuelEntries,
                    if (chargingEntriesRefs) db.chargingEntries,
                    if (serviceRecordsRefs) db.serviceRecords,
                    if (remindersRefs) db.reminders,
                    if (documentsRefs) db.documents,
                    if (warrantiesRefs) db.warranties,
                    if (attachmentsRefs) db.attachments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (vehicleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.vehicleId,
                            referencedTable: $EntriesReferences._vehicleIdTable(
                              db,
                            ),
                            referencedColumn: $EntriesReferences
                                ._vehicleIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (sourceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sourceId,
                            referencedTable: $EntriesReferences._sourceIdTable(
                              db,
                            ),
                            referencedColumn: $EntriesReferences
                                ._sourceIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (odometerReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          EntryRow,
                          Entries,
                          OdometerReading,
                          OdometerReadings
                        >(
                          currentTable: table,
                          referencedTable: $EntriesReferences
                              ._odometerReadingsRefsTable(db),
                          managerFromTypedResult: (p0) => $EntriesReferences(
                            db,
                            table,
                            p0,
                          ).odometerReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (expenseLedgerRefs)
                        await $_getPrefetchedDataByColumns<
                          EntryRow,
                          Entries,
                          ExpenseLedgerData,
                          ExpenseLedger
                        >(
                          currentTable: table,
                          referencedTable: $EntriesReferences
                              ._expenseLedgerRefsTable(db),
                          managerFromTypedResult: (p0) => $EntriesReferences(
                            db,
                            table,
                            p0,
                          ).expenseLedgerRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (fuelEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          EntryRow,
                          Entries,
                          FuelEntry,
                          FuelEntries
                        >(
                          currentTable: table,
                          referencedTable: $EntriesReferences
                              ._fuelEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $EntriesReferences(db, table, p0).fuelEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (chargingEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          EntryRow,
                          Entries,
                          ChargingEntry,
                          ChargingEntries
                        >(
                          currentTable: table,
                          referencedTable: $EntriesReferences
                              ._chargingEntriesRefsTable(db),
                          managerFromTypedResult: (p0) => $EntriesReferences(
                            db,
                            table,
                            p0,
                          ).chargingEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (serviceRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          EntryRow,
                          Entries,
                          ServiceRecord,
                          ServiceRecords
                        >(
                          currentTable: table,
                          referencedTable: $EntriesReferences
                              ._serviceRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $EntriesReferences(
                            db,
                            table,
                            p0,
                          ).serviceRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (remindersRefs)
                        await $_getPrefetchedDataByColumns<
                          EntryRow,
                          Entries,
                          Reminder,
                          Reminders
                        >(
                          currentTable: table,
                          referencedTable: $EntriesReferences
                              ._remindersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $EntriesReferences(db, table, p0).remindersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (documentsRefs)
                        await $_getPrefetchedDataByColumns<
                          EntryRow,
                          Entries,
                          Document,
                          Documents
                        >(
                          currentTable: table,
                          referencedTable: $EntriesReferences
                              ._documentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $EntriesReferences(db, table, p0).documentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (warrantiesRefs)
                        await $_getPrefetchedDataByColumns<
                          EntryRow,
                          Entries,
                          Warranty,
                          Warranties
                        >(
                          currentTable: table,
                          referencedTable: $EntriesReferences
                              ._warrantiesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $EntriesReferences(db, table, p0).warrantiesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (attachmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          EntryRow,
                          Entries,
                          Attachment,
                          Attachments
                        >(
                          currentTable: table,
                          referencedTable: $EntriesReferences
                              ._attachmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $EntriesReferences(db, table, p0).attachmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $EntriesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Entries,
      EntryRow,
      $EntriesFilterComposer,
      $EntriesOrderingComposer,
      $EntriesAnnotationComposer,
      $EntriesCreateCompanionBuilder,
      $EntriesUpdateCompanionBuilder,
      (EntryRow, $EntriesReferences),
      EntryRow,
      PrefetchHooks Function({
        bool vehicleId,
        bool sourceId,
        bool odometerReadingsRefs,
        bool expenseLedgerRefs,
        bool fuelEntriesRefs,
        bool chargingEntriesRefs,
        bool serviceRecordsRefs,
        bool remindersRefs,
        bool documentsRefs,
        bool warrantiesRefs,
        bool attachmentsRefs,
      })
    >;
typedef $OdometerReadingsCreateCompanionBuilder =
    OdometerReadingsCompanion Function({
      required String entryId,
      required int reading,
      required bool isReset,
      Value<int> rowid,
    });
typedef $OdometerReadingsUpdateCompanionBuilder =
    OdometerReadingsCompanion Function({
      Value<String> entryId,
      Value<int> reading,
      Value<bool> isReset,
      Value<int> rowid,
    });

final class $OdometerReadingsReferences
    extends BaseReferences<_$AppDatabase, OdometerReadings, OdometerReading> {
  $OdometerReadingsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Entries _entryIdTable(_$AppDatabase db) =>
      db.entries.createAlias('odometer_readings__entry_id__entries__id');

  $EntriesProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $OdometerReadingsFilterComposer
    extends Composer<_$AppDatabase, OdometerReadings> {
  $OdometerReadingsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get reading => $composableBuilder(
    column: $table.reading,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReset => $composableBuilder(
    column: $table.isReset,
    builder: (column) => ColumnFilters(column),
  );

  $EntriesFilterComposer get entryId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $OdometerReadingsOrderingComposer
    extends Composer<_$AppDatabase, OdometerReadings> {
  $OdometerReadingsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get reading => $composableBuilder(
    column: $table.reading,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReset => $composableBuilder(
    column: $table.isReset,
    builder: (column) => ColumnOrderings(column),
  );

  $EntriesOrderingComposer get entryId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $OdometerReadingsAnnotationComposer
    extends Composer<_$AppDatabase, OdometerReadings> {
  $OdometerReadingsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get reading =>
      $composableBuilder(column: $table.reading, builder: (column) => column);

  GeneratedColumn<bool> get isReset =>
      $composableBuilder(column: $table.isReset, builder: (column) => column);

  $EntriesAnnotationComposer get entryId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $OdometerReadingsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          OdometerReadings,
          OdometerReading,
          $OdometerReadingsFilterComposer,
          $OdometerReadingsOrderingComposer,
          $OdometerReadingsAnnotationComposer,
          $OdometerReadingsCreateCompanionBuilder,
          $OdometerReadingsUpdateCompanionBuilder,
          (OdometerReading, $OdometerReadingsReferences),
          OdometerReading,
          PrefetchHooks Function({bool entryId})
        > {
  $OdometerReadingsTableManager(_$AppDatabase db, OdometerReadings table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $OdometerReadingsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $OdometerReadingsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $OdometerReadingsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<int> reading = const Value.absent(),
                Value<bool> isReset = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OdometerReadingsCompanion(
                entryId: entryId,
                reading: reading,
                isReset: isReset,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required int reading,
                required bool isReset,
                Value<int> rowid = const Value.absent(),
              }) => OdometerReadingsCompanion.insert(
                entryId: entryId,
                reading: reading,
                isReset: isReset,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<OdometerReadings, OdometerReading>(table),
                  $OdometerReadingsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entryId,
                        referencedTable: $OdometerReadingsReferences
                            ._entryIdTable(db),
                        referencedColumn: $OdometerReadingsReferences
                            ._entryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $OdometerReadingsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      OdometerReadings,
      OdometerReading,
      $OdometerReadingsFilterComposer,
      $OdometerReadingsOrderingComposer,
      $OdometerReadingsAnnotationComposer,
      $OdometerReadingsCreateCompanionBuilder,
      $OdometerReadingsUpdateCompanionBuilder,
      (OdometerReading, $OdometerReadingsReferences),
      OdometerReading,
      PrefetchHooks Function({bool entryId})
    >;
typedef $ExpenseLedgerCreateCompanionBuilder = ExpenseLedgerCompanion Function({
  required String entryId,
  required String categoryId,
  required int amountMinor,
  required String currency,
  Value<int> rowid,
});
typedef $ExpenseLedgerUpdateCompanionBuilder = ExpenseLedgerCompanion Function({
  Value<String> entryId,
  Value<String> categoryId,
  Value<int> amountMinor,
  Value<String> currency,
  Value<int> rowid,
});

final class $ExpenseLedgerReferences
    extends BaseReferences<_$AppDatabase, ExpenseLedger, ExpenseLedgerData> {
  $ExpenseLedgerReferences(super.$_db, super.$_table, super.$_typedResult);

  static Entries _entryIdTable(_$AppDatabase db) =>
      db.entries.createAlias('expense_ledger__entry_id__entries__id');

  $EntriesProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static ExpenseCategories _categoryIdTable(_$AppDatabase db) => db
      .expenseCategories
      .createAlias('expense_ledger__category_id__expense_categories__id');

  $ExpenseCategoriesProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $ExpenseCategoriesTableManager(
      $_db,
      $_db.expenseCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $ExpenseLedgerFilterComposer
    extends Composer<_$AppDatabase, ExpenseLedger> {
  $ExpenseLedgerFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  $EntriesFilterComposer get entryId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExpenseCategoriesFilterComposer get categoryId {
    final $ExpenseCategoriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseCategoriesFilterComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExpenseLedgerOrderingComposer
    extends Composer<_$AppDatabase, ExpenseLedger> {
  $ExpenseLedgerOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  $EntriesOrderingComposer get entryId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExpenseCategoriesOrderingComposer get categoryId {
    final $ExpenseCategoriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseCategoriesOrderingComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExpenseLedgerAnnotationComposer
    extends Composer<_$AppDatabase, ExpenseLedger> {
  $ExpenseLedgerAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  $EntriesAnnotationComposer get entryId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExpenseCategoriesAnnotationComposer get categoryId {
    final $ExpenseCategoriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseCategoriesAnnotationComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ExpenseLedgerTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ExpenseLedger,
          ExpenseLedgerData,
          $ExpenseLedgerFilterComposer,
          $ExpenseLedgerOrderingComposer,
          $ExpenseLedgerAnnotationComposer,
          $ExpenseLedgerCreateCompanionBuilder,
          $ExpenseLedgerUpdateCompanionBuilder,
          (ExpenseLedgerData, $ExpenseLedgerReferences),
          ExpenseLedgerData,
          PrefetchHooks Function({bool entryId, bool categoryId})
        > {
  $ExpenseLedgerTableManager(_$AppDatabase db, ExpenseLedger table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ExpenseLedgerFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ExpenseLedgerOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ExpenseLedgerAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpenseLedgerCompanion(
                entryId: entryId,
                categoryId: categoryId,
                amountMinor: amountMinor,
                currency: currency,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required String categoryId,
                required int amountMinor,
                required String currency,
                Value<int> rowid = const Value.absent(),
              }) => ExpenseLedgerCompanion.insert(
                entryId: entryId,
                categoryId: categoryId,
                amountMinor: amountMinor,
                currency: currency,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ExpenseLedger, ExpenseLedgerData>(table),
                  $ExpenseLedgerReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false, categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entryId,
                        referencedTable: $ExpenseLedgerReferences._entryIdTable(
                          db,
                        ),
                        referencedColumn: $ExpenseLedgerReferences
                            ._entryIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (categoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.categoryId,
                        referencedTable: $ExpenseLedgerReferences
                            ._categoryIdTable(db),
                        referencedColumn: $ExpenseLedgerReferences
                            ._categoryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $ExpenseLedgerProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ExpenseLedger,
      ExpenseLedgerData,
      $ExpenseLedgerFilterComposer,
      $ExpenseLedgerOrderingComposer,
      $ExpenseLedgerAnnotationComposer,
      $ExpenseLedgerCreateCompanionBuilder,
      $ExpenseLedgerUpdateCompanionBuilder,
      (ExpenseLedgerData, $ExpenseLedgerReferences),
      ExpenseLedgerData,
      PrefetchHooks Function({bool entryId, bool categoryId})
    >;
typedef $FuelEntriesCreateCompanionBuilder = FuelEntriesCompanion Function({
  required String entryId,
  required int quantity,
  required String unit,
  required String fuelType,
  required bool fullTank,
  required bool missedRefill,
  Value<int> rowid,
});
typedef $FuelEntriesUpdateCompanionBuilder = FuelEntriesCompanion Function({
  Value<String> entryId,
  Value<int> quantity,
  Value<String> unit,
  Value<String> fuelType,
  Value<bool> fullTank,
  Value<bool> missedRefill,
  Value<int> rowid,
});

final class $FuelEntriesReferences
    extends BaseReferences<_$AppDatabase, FuelEntries, FuelEntry> {
  $FuelEntriesReferences(super.$_db, super.$_table, super.$_typedResult);

  static Entries _entryIdTable(_$AppDatabase db) =>
      db.entries.createAlias('fuel_entries__entry_id__entries__id');

  $EntriesProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $FuelEntriesFilterComposer extends Composer<_$AppDatabase, FuelEntries> {
  $FuelEntriesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get fullTank => $composableBuilder(
    column: $table.fullTank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get missedRefill => $composableBuilder(
    column: $table.missedRefill,
    builder: (column) => ColumnFilters(column),
  );

  $EntriesFilterComposer get entryId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FuelEntriesOrderingComposer
    extends Composer<_$AppDatabase, FuelEntries> {
  $FuelEntriesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuelType => $composableBuilder(
    column: $table.fuelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get fullTank => $composableBuilder(
    column: $table.fullTank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get missedRefill => $composableBuilder(
    column: $table.missedRefill,
    builder: (column) => ColumnOrderings(column),
  );

  $EntriesOrderingComposer get entryId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FuelEntriesAnnotationComposer
    extends Composer<_$AppDatabase, FuelEntries> {
  $FuelEntriesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get fuelType =>
      $composableBuilder(column: $table.fuelType, builder: (column) => column);

  GeneratedColumn<bool> get fullTank =>
      $composableBuilder(column: $table.fullTank, builder: (column) => column);

  GeneratedColumn<bool> get missedRefill => $composableBuilder(
    column: $table.missedRefill,
    builder: (column) => column,
  );

  $EntriesAnnotationComposer get entryId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FuelEntriesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          FuelEntries,
          FuelEntry,
          $FuelEntriesFilterComposer,
          $FuelEntriesOrderingComposer,
          $FuelEntriesAnnotationComposer,
          $FuelEntriesCreateCompanionBuilder,
          $FuelEntriesUpdateCompanionBuilder,
          (FuelEntry, $FuelEntriesReferences),
          FuelEntry,
          PrefetchHooks Function({bool entryId})
        > {
  $FuelEntriesTableManager(_$AppDatabase db, FuelEntries table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FuelEntriesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FuelEntriesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FuelEntriesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> fuelType = const Value.absent(),
                Value<bool> fullTank = const Value.absent(),
                Value<bool> missedRefill = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FuelEntriesCompanion(
                entryId: entryId,
                quantity: quantity,
                unit: unit,
                fuelType: fuelType,
                fullTank: fullTank,
                missedRefill: missedRefill,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required int quantity,
                required String unit,
                required String fuelType,
                required bool fullTank,
                required bool missedRefill,
                Value<int> rowid = const Value.absent(),
              }) => FuelEntriesCompanion.insert(
                entryId: entryId,
                quantity: quantity,
                unit: unit,
                fuelType: fuelType,
                fullTank: fullTank,
                missedRefill: missedRefill,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<FuelEntries, FuelEntry>(table),
                  $FuelEntriesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entryId,
                        referencedTable: $FuelEntriesReferences._entryIdTable(
                          db,
                        ),
                        referencedColumn: $FuelEntriesReferences
                            ._entryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $FuelEntriesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      FuelEntries,
      FuelEntry,
      $FuelEntriesFilterComposer,
      $FuelEntriesOrderingComposer,
      $FuelEntriesAnnotationComposer,
      $FuelEntriesCreateCompanionBuilder,
      $FuelEntriesUpdateCompanionBuilder,
      (FuelEntry, $FuelEntriesReferences),
      FuelEntry,
      PrefetchHooks Function({bool entryId})
    >;
typedef $ChargingEntriesCreateCompanionBuilder =
    ChargingEntriesCompanion Function({
      required String entryId,
      required int quantity,
      Value<double?> batteryBefore,
      Value<double?> batteryAfter,
      required bool missedCharge,
      Value<int> rowid,
    });
typedef $ChargingEntriesUpdateCompanionBuilder =
    ChargingEntriesCompanion Function({
      Value<String> entryId,
      Value<int> quantity,
      Value<double?> batteryBefore,
      Value<double?> batteryAfter,
      Value<bool> missedCharge,
      Value<int> rowid,
    });

final class $ChargingEntriesReferences
    extends BaseReferences<_$AppDatabase, ChargingEntries, ChargingEntry> {
  $ChargingEntriesReferences(super.$_db, super.$_table, super.$_typedResult);

  static Entries _entryIdTable(_$AppDatabase db) =>
      db.entries.createAlias('charging_entries__entry_id__entries__id');

  $EntriesProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $ChargingEntriesFilterComposer
    extends Composer<_$AppDatabase, ChargingEntries> {
  $ChargingEntriesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get batteryBefore => $composableBuilder(
    column: $table.batteryBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get batteryAfter => $composableBuilder(
    column: $table.batteryAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get missedCharge => $composableBuilder(
    column: $table.missedCharge,
    builder: (column) => ColumnFilters(column),
  );

  $EntriesFilterComposer get entryId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ChargingEntriesOrderingComposer
    extends Composer<_$AppDatabase, ChargingEntries> {
  $ChargingEntriesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get batteryBefore => $composableBuilder(
    column: $table.batteryBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get batteryAfter => $composableBuilder(
    column: $table.batteryAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get missedCharge => $composableBuilder(
    column: $table.missedCharge,
    builder: (column) => ColumnOrderings(column),
  );

  $EntriesOrderingComposer get entryId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ChargingEntriesAnnotationComposer
    extends Composer<_$AppDatabase, ChargingEntries> {
  $ChargingEntriesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get batteryBefore => $composableBuilder(
    column: $table.batteryBefore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get batteryAfter => $composableBuilder(
    column: $table.batteryAfter,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get missedCharge => $composableBuilder(
    column: $table.missedCharge,
    builder: (column) => column,
  );

  $EntriesAnnotationComposer get entryId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ChargingEntriesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ChargingEntries,
          ChargingEntry,
          $ChargingEntriesFilterComposer,
          $ChargingEntriesOrderingComposer,
          $ChargingEntriesAnnotationComposer,
          $ChargingEntriesCreateCompanionBuilder,
          $ChargingEntriesUpdateCompanionBuilder,
          (ChargingEntry, $ChargingEntriesReferences),
          ChargingEntry,
          PrefetchHooks Function({bool entryId})
        > {
  $ChargingEntriesTableManager(_$AppDatabase db, ChargingEntries table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ChargingEntriesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ChargingEntriesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ChargingEntriesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<double?> batteryBefore = const Value.absent(),
                Value<double?> batteryAfter = const Value.absent(),
                Value<bool> missedCharge = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChargingEntriesCompanion(
                entryId: entryId,
                quantity: quantity,
                batteryBefore: batteryBefore,
                batteryAfter: batteryAfter,
                missedCharge: missedCharge,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required int quantity,
                Value<double?> batteryBefore = const Value.absent(),
                Value<double?> batteryAfter = const Value.absent(),
                required bool missedCharge,
                Value<int> rowid = const Value.absent(),
              }) => ChargingEntriesCompanion.insert(
                entryId: entryId,
                quantity: quantity,
                batteryBefore: batteryBefore,
                batteryAfter: batteryAfter,
                missedCharge: missedCharge,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ChargingEntries, ChargingEntry>(table),
                  $ChargingEntriesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entryId,
                        referencedTable: $ChargingEntriesReferences
                            ._entryIdTable(db),
                        referencedColumn: $ChargingEntriesReferences
                            ._entryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $ChargingEntriesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ChargingEntries,
      ChargingEntry,
      $ChargingEntriesFilterComposer,
      $ChargingEntriesOrderingComposer,
      $ChargingEntriesAnnotationComposer,
      $ChargingEntriesCreateCompanionBuilder,
      $ChargingEntriesUpdateCompanionBuilder,
      (ChargingEntry, $ChargingEntriesReferences),
      ChargingEntry,
      PrefetchHooks Function({bool entryId})
    >;
typedef $ServiceRecordsCreateCompanionBuilder =
    ServiceRecordsCompanion Function({
      required String entryId,
      required String serviceCenter,
      Value<int?> labourMinor,
      Value<int?> partsMinor,
      Value<int> rowid,
    });
typedef $ServiceRecordsUpdateCompanionBuilder =
    ServiceRecordsCompanion Function({
      Value<String> entryId,
      Value<String> serviceCenter,
      Value<int?> labourMinor,
      Value<int?> partsMinor,
      Value<int> rowid,
    });

final class $ServiceRecordsReferences
    extends BaseReferences<_$AppDatabase, ServiceRecords, ServiceRecord> {
  $ServiceRecordsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Entries _entryIdTable(_$AppDatabase db) =>
      db.entries.createAlias('service_records__entry_id__entries__id');

  $EntriesProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $ServiceRecordsFilterComposer
    extends Composer<_$AppDatabase, ServiceRecords> {
  $ServiceRecordsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get serviceCenter => $composableBuilder(
    column: $table.serviceCenter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get labourMinor => $composableBuilder(
    column: $table.labourMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partsMinor => $composableBuilder(
    column: $table.partsMinor,
    builder: (column) => ColumnFilters(column),
  );

  $EntriesFilterComposer get entryId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ServiceRecordsOrderingComposer
    extends Composer<_$AppDatabase, ServiceRecords> {
  $ServiceRecordsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get serviceCenter => $composableBuilder(
    column: $table.serviceCenter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get labourMinor => $composableBuilder(
    column: $table.labourMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partsMinor => $composableBuilder(
    column: $table.partsMinor,
    builder: (column) => ColumnOrderings(column),
  );

  $EntriesOrderingComposer get entryId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ServiceRecordsAnnotationComposer
    extends Composer<_$AppDatabase, ServiceRecords> {
  $ServiceRecordsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get serviceCenter => $composableBuilder(
    column: $table.serviceCenter,
    builder: (column) => column,
  );

  GeneratedColumn<int> get labourMinor => $composableBuilder(
    column: $table.labourMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get partsMinor => $composableBuilder(
    column: $table.partsMinor,
    builder: (column) => column,
  );

  $EntriesAnnotationComposer get entryId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ServiceRecordsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ServiceRecords,
          ServiceRecord,
          $ServiceRecordsFilterComposer,
          $ServiceRecordsOrderingComposer,
          $ServiceRecordsAnnotationComposer,
          $ServiceRecordsCreateCompanionBuilder,
          $ServiceRecordsUpdateCompanionBuilder,
          (ServiceRecord, $ServiceRecordsReferences),
          ServiceRecord,
          PrefetchHooks Function({bool entryId})
        > {
  $ServiceRecordsTableManager(_$AppDatabase db, ServiceRecords table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ServiceRecordsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ServiceRecordsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ServiceRecordsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<String> serviceCenter = const Value.absent(),
                Value<int?> labourMinor = const Value.absent(),
                Value<int?> partsMinor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceRecordsCompanion(
                entryId: entryId,
                serviceCenter: serviceCenter,
                labourMinor: labourMinor,
                partsMinor: partsMinor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required String serviceCenter,
                Value<int?> labourMinor = const Value.absent(),
                Value<int?> partsMinor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceRecordsCompanion.insert(
                entryId: entryId,
                serviceCenter: serviceCenter,
                labourMinor: labourMinor,
                partsMinor: partsMinor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ServiceRecords, ServiceRecord>(table),
                  $ServiceRecordsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entryId,
                        referencedTable: $ServiceRecordsReferences
                            ._entryIdTable(db),
                        referencedColumn: $ServiceRecordsReferences
                            ._entryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $ServiceRecordsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ServiceRecords,
      ServiceRecord,
      $ServiceRecordsFilterComposer,
      $ServiceRecordsOrderingComposer,
      $ServiceRecordsAnnotationComposer,
      $ServiceRecordsCreateCompanionBuilder,
      $ServiceRecordsUpdateCompanionBuilder,
      (ServiceRecord, $ServiceRecordsReferences),
      ServiceRecord,
      PrefetchHooks Function({bool entryId})
    >;
typedef $ServicePartsCreateCompanionBuilder = ServicePartsCompanion Function({
  required String entryId,
  required int position,
  required String partName,
  Value<int> rowid,
});
typedef $ServicePartsUpdateCompanionBuilder = ServicePartsCompanion Function({
  Value<String> entryId,
  Value<int> position,
  Value<String> partName,
  Value<int> rowid,
});

class $ServicePartsFilterComposer
    extends Composer<_$AppDatabase, ServiceParts> {
  $ServicePartsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partName => $composableBuilder(
    column: $table.partName,
    builder: (column) => ColumnFilters(column),
  );
}

class $ServicePartsOrderingComposer
    extends Composer<_$AppDatabase, ServiceParts> {
  $ServicePartsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partName => $composableBuilder(
    column: $table.partName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ServicePartsAnnotationComposer
    extends Composer<_$AppDatabase, ServiceParts> {
  $ServicePartsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get partName =>
      $composableBuilder(column: $table.partName, builder: (column) => column);
}

class $ServicePartsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          ServiceParts,
          ServicePart,
          $ServicePartsFilterComposer,
          $ServicePartsOrderingComposer,
          $ServicePartsAnnotationComposer,
          $ServicePartsCreateCompanionBuilder,
          $ServicePartsUpdateCompanionBuilder,
          (
            ServicePart,
            BaseReferences<_$AppDatabase, ServiceParts, ServicePart>,
          ),
          ServicePart,
          PrefetchHooks Function()
        > {
  $ServicePartsTableManager(_$AppDatabase db, ServiceParts table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ServicePartsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ServicePartsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ServicePartsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> partName = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServicePartsCompanion(
                entryId: entryId,
                position: position,
                partName: partName,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required int position,
                required String partName,
                Value<int> rowid = const Value.absent(),
              }) => ServicePartsCompanion.insert(
                entryId: entryId,
                position: position,
                partName: partName,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ServiceParts, ServicePart>(table),
                  BaseReferences<_$AppDatabase, ServiceParts, ServicePart>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ServicePartsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      ServiceParts,
      ServicePart,
      $ServicePartsFilterComposer,
      $ServicePartsOrderingComposer,
      $ServicePartsAnnotationComposer,
      $ServicePartsCreateCompanionBuilder,
      $ServicePartsUpdateCompanionBuilder,
      (ServicePart, BaseReferences<_$AppDatabase, ServiceParts, ServicePart>),
      ServicePart,
      PrefetchHooks Function()
    >;
typedef $RemindersCreateCompanionBuilder = RemindersCompanion Function({
  required String entryId,
  required String reminderType,
  required String priority,
  Value<int?> repeatDays,
  Value<int> rowid,
});
typedef $RemindersUpdateCompanionBuilder = RemindersCompanion Function({
  Value<String> entryId,
  Value<String> reminderType,
  Value<String> priority,
  Value<int?> repeatDays,
  Value<int> rowid,
});

final class $RemindersReferences
    extends BaseReferences<_$AppDatabase, Reminders, Reminder> {
  $RemindersReferences(super.$_db, super.$_table, super.$_typedResult);

  static Entries _entryIdTable(_$AppDatabase db) =>
      db.entries.createAlias('reminders__entry_id__entries__id');

  $EntriesProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $RemindersFilterComposer extends Composer<_$AppDatabase, Reminders> {
  $RemindersFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnFilters(column),
  );

  $EntriesFilterComposer get entryId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RemindersOrderingComposer extends Composer<_$AppDatabase, Reminders> {
  $RemindersOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnOrderings(column),
  );

  $EntriesOrderingComposer get entryId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RemindersAnnotationComposer extends Composer<_$AppDatabase, Reminders> {
  $RemindersAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<int> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => column,
  );

  $EntriesAnnotationComposer get entryId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RemindersTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Reminders,
          Reminder,
          $RemindersFilterComposer,
          $RemindersOrderingComposer,
          $RemindersAnnotationComposer,
          $RemindersCreateCompanionBuilder,
          $RemindersUpdateCompanionBuilder,
          (Reminder, $RemindersReferences),
          Reminder,
          PrefetchHooks Function({bool entryId})
        > {
  $RemindersTableManager(_$AppDatabase db, Reminders table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RemindersFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RemindersOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RemindersAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<String> reminderType = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<int?> repeatDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion(
                entryId: entryId,
                reminderType: reminderType,
                priority: priority,
                repeatDays: repeatDays,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required String reminderType,
                required String priority,
                Value<int?> repeatDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion.insert(
                entryId: entryId,
                reminderType: reminderType,
                priority: priority,
                repeatDays: repeatDays,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Reminders, Reminder>(table),
                  $RemindersReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entryId,
                        referencedTable: $RemindersReferences._entryIdTable(db),
                        referencedColumn: $RemindersReferences
                            ._entryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $RemindersProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Reminders,
      Reminder,
      $RemindersFilterComposer,
      $RemindersOrderingComposer,
      $RemindersAnnotationComposer,
      $RemindersCreateCompanionBuilder,
      $RemindersUpdateCompanionBuilder,
      (Reminder, $RemindersReferences),
      Reminder,
      PrefetchHooks Function({bool entryId})
    >;
typedef $DocumentsCreateCompanionBuilder = DocumentsCompanion Function({
  required String entryId,
  required String documentType,
  required String documentNumber,
  Value<String?> issueDate,
  required String fileType,
  Value<int> rowid,
});
typedef $DocumentsUpdateCompanionBuilder = DocumentsCompanion Function({
  Value<String> entryId,
  Value<String> documentType,
  Value<String> documentNumber,
  Value<String?> issueDate,
  Value<String> fileType,
  Value<int> rowid,
});

final class $DocumentsReferences
    extends BaseReferences<_$AppDatabase, Documents, Document> {
  $DocumentsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Entries _entryIdTable(_$AppDatabase db) =>
      db.entries.createAlias('documents__entry_id__entries__id');

  $EntriesProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $DocumentsFilterComposer extends Composer<_$AppDatabase, Documents> {
  $DocumentsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get documentNumber => $composableBuilder(
    column: $table.documentNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get issueDate => $composableBuilder(
    column: $table.issueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileType => $composableBuilder(
    column: $table.fileType,
    builder: (column) => ColumnFilters(column),
  );

  $EntriesFilterComposer get entryId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $DocumentsOrderingComposer extends Composer<_$AppDatabase, Documents> {
  $DocumentsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentNumber => $composableBuilder(
    column: $table.documentNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get issueDate => $composableBuilder(
    column: $table.issueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileType => $composableBuilder(
    column: $table.fileType,
    builder: (column) => ColumnOrderings(column),
  );

  $EntriesOrderingComposer get entryId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $DocumentsAnnotationComposer extends Composer<_$AppDatabase, Documents> {
  $DocumentsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get documentNumber => $composableBuilder(
    column: $table.documentNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get issueDate =>
      $composableBuilder(column: $table.issueDate, builder: (column) => column);

  GeneratedColumn<String> get fileType =>
      $composableBuilder(column: $table.fileType, builder: (column) => column);

  $EntriesAnnotationComposer get entryId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $DocumentsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Documents,
          Document,
          $DocumentsFilterComposer,
          $DocumentsOrderingComposer,
          $DocumentsAnnotationComposer,
          $DocumentsCreateCompanionBuilder,
          $DocumentsUpdateCompanionBuilder,
          (Document, $DocumentsReferences),
          Document,
          PrefetchHooks Function({bool entryId})
        > {
  $DocumentsTableManager(_$AppDatabase db, Documents table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DocumentsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DocumentsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DocumentsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<String> documentType = const Value.absent(),
                Value<String> documentNumber = const Value.absent(),
                Value<String?> issueDate = const Value.absent(),
                Value<String> fileType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentsCompanion(
                entryId: entryId,
                documentType: documentType,
                documentNumber: documentNumber,
                issueDate: issueDate,
                fileType: fileType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required String documentType,
                required String documentNumber,
                Value<String?> issueDate = const Value.absent(),
                required String fileType,
                Value<int> rowid = const Value.absent(),
              }) => DocumentsCompanion.insert(
                entryId: entryId,
                documentType: documentType,
                documentNumber: documentNumber,
                issueDate: issueDate,
                fileType: fileType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Documents, Document>(table),
                  $DocumentsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entryId,
                        referencedTable: $DocumentsReferences._entryIdTable(db),
                        referencedColumn: $DocumentsReferences
                            ._entryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $DocumentsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Documents,
      Document,
      $DocumentsFilterComposer,
      $DocumentsOrderingComposer,
      $DocumentsAnnotationComposer,
      $DocumentsCreateCompanionBuilder,
      $DocumentsUpdateCompanionBuilder,
      (Document, $DocumentsReferences),
      Document,
      PrefetchHooks Function({bool entryId})
    >;
typedef $WarrantiesCreateCompanionBuilder = WarrantiesCompanion Function({
  required String entryId,
  required String manufacturer,
  required String serialNumber,
  Value<int?> warrantyMonths,
  Value<String?> relatedServiceId,
  Value<String?> relatedDocumentId,
  Value<int?> purchaseMinor,
  required String currency,
  Value<int> rowid,
});
typedef $WarrantiesUpdateCompanionBuilder = WarrantiesCompanion Function({
  Value<String> entryId,
  Value<String> manufacturer,
  Value<String> serialNumber,
  Value<int?> warrantyMonths,
  Value<String?> relatedServiceId,
  Value<String?> relatedDocumentId,
  Value<int?> purchaseMinor,
  Value<String> currency,
  Value<int> rowid,
});

final class $WarrantiesReferences
    extends BaseReferences<_$AppDatabase, Warranties, Warranty> {
  $WarrantiesReferences(super.$_db, super.$_table, super.$_typedResult);

  static Entries _entryIdTable(_$AppDatabase db) =>
      db.entries.createAlias('warranties__entry_id__entries__id');

  $EntriesProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $WarrantiesFilterComposer extends Composer<_$AppDatabase, Warranties> {
  $WarrantiesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warrantyMonths => $composableBuilder(
    column: $table.warrantyMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get purchaseMinor => $composableBuilder(
    column: $table.purchaseMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  $EntriesFilterComposer get entryId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WarrantiesOrderingComposer extends Composer<_$AppDatabase, Warranties> {
  $WarrantiesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warrantyMonths => $composableBuilder(
    column: $table.warrantyMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get purchaseMinor => $composableBuilder(
    column: $table.purchaseMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  $EntriesOrderingComposer get entryId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WarrantiesAnnotationComposer
    extends Composer<_$AppDatabase, Warranties> {
  $WarrantiesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get manufacturer => $composableBuilder(
    column: $table.manufacturer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get warrantyMonths => $composableBuilder(
    column: $table.warrantyMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get purchaseMinor => $composableBuilder(
    column: $table.purchaseMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  $EntriesAnnotationComposer get entryId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $WarrantiesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Warranties,
          Warranty,
          $WarrantiesFilterComposer,
          $WarrantiesOrderingComposer,
          $WarrantiesAnnotationComposer,
          $WarrantiesCreateCompanionBuilder,
          $WarrantiesUpdateCompanionBuilder,
          (Warranty, $WarrantiesReferences),
          Warranty,
          PrefetchHooks Function({bool entryId})
        > {
  $WarrantiesTableManager(_$AppDatabase db, Warranties table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $WarrantiesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $WarrantiesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $WarrantiesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<String> manufacturer = const Value.absent(),
                Value<String> serialNumber = const Value.absent(),
                Value<int?> warrantyMonths = const Value.absent(),
                Value<String?> relatedServiceId = const Value.absent(),
                Value<String?> relatedDocumentId = const Value.absent(),
                Value<int?> purchaseMinor = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WarrantiesCompanion(
                entryId: entryId,
                manufacturer: manufacturer,
                serialNumber: serialNumber,
                warrantyMonths: warrantyMonths,
                relatedServiceId: relatedServiceId,
                relatedDocumentId: relatedDocumentId,
                purchaseMinor: purchaseMinor,
                currency: currency,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required String manufacturer,
                required String serialNumber,
                Value<int?> warrantyMonths = const Value.absent(),
                Value<String?> relatedServiceId = const Value.absent(),
                Value<String?> relatedDocumentId = const Value.absent(),
                Value<int?> purchaseMinor = const Value.absent(),
                required String currency,
                Value<int> rowid = const Value.absent(),
              }) => WarrantiesCompanion.insert(
                entryId: entryId,
                manufacturer: manufacturer,
                serialNumber: serialNumber,
                warrantyMonths: warrantyMonths,
                relatedServiceId: relatedServiceId,
                relatedDocumentId: relatedDocumentId,
                purchaseMinor: purchaseMinor,
                currency: currency,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Warranties, Warranty>(table),
                  $WarrantiesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entryId,
                        referencedTable: $WarrantiesReferences._entryIdTable(
                          db,
                        ),
                        referencedColumn: $WarrantiesReferences
                            ._entryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $WarrantiesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Warranties,
      Warranty,
      $WarrantiesFilterComposer,
      $WarrantiesOrderingComposer,
      $WarrantiesAnnotationComposer,
      $WarrantiesCreateCompanionBuilder,
      $WarrantiesUpdateCompanionBuilder,
      (Warranty, $WarrantiesReferences),
      Warranty,
      PrefetchHooks Function({bool entryId})
    >;
typedef $AttachmentsCreateCompanionBuilder = AttachmentsCompanion Function({
  required String ownerId,
  required String role,
  Value<String?> vehicleId,
  Value<String?> entryId,
  required String path,
  Value<int> rowid,
});
typedef $AttachmentsUpdateCompanionBuilder = AttachmentsCompanion Function({
  Value<String> ownerId,
  Value<String> role,
  Value<String?> vehicleId,
  Value<String?> entryId,
  Value<String> path,
  Value<int> rowid,
});

final class $AttachmentsReferences
    extends BaseReferences<_$AppDatabase, Attachments, Attachment> {
  $AttachmentsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Vehicles _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('attachments__vehicle_id__vehicles__id');

  $VehiclesProcessedTableManager? get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id');
    if ($_column == null) return null;
    final manager = $VehiclesTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static Entries _entryIdTable(_$AppDatabase db) =>
      db.entries.createAlias('attachments__entry_id__entries__id');

  $EntriesProcessedTableManager? get entryId {
    final $_column = $_itemColumn<String>('entry_id');
    if ($_column == null) return null;
    final manager = $EntriesTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $AttachmentsFilterComposer extends Composer<_$AppDatabase, Attachments> {
  $AttachmentsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  $VehiclesFilterComposer get vehicleId {
    final $VehiclesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $EntriesFilterComposer get entryId {
    final $EntriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $AttachmentsOrderingComposer
    extends Composer<_$AppDatabase, Attachments> {
  $AttachmentsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  $VehiclesOrderingComposer get vehicleId {
    final $VehiclesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $EntriesOrderingComposer get entryId {
    final $EntriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $AttachmentsAnnotationComposer
    extends Composer<_$AppDatabase, Attachments> {
  $AttachmentsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  $VehiclesAnnotationComposer get vehicleId {
    final $VehiclesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $EntriesAnnotationComposer get entryId {
    final $EntriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $EntriesAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $AttachmentsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Attachments,
          Attachment,
          $AttachmentsFilterComposer,
          $AttachmentsOrderingComposer,
          $AttachmentsAnnotationComposer,
          $AttachmentsCreateCompanionBuilder,
          $AttachmentsUpdateCompanionBuilder,
          (Attachment, $AttachmentsReferences),
          Attachment,
          PrefetchHooks Function({bool vehicleId, bool entryId})
        > {
  $AttachmentsTableManager(_$AppDatabase db, Attachments table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $AttachmentsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $AttachmentsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $AttachmentsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> ownerId = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String?> vehicleId = const Value.absent(),
                Value<String?> entryId = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion(
                ownerId: ownerId,
                role: role,
                vehicleId: vehicleId,
                entryId: entryId,
                path: path,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String ownerId,
                required String role,
                Value<String?> vehicleId = const Value.absent(),
                Value<String?> entryId = const Value.absent(),
                required String path,
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion.insert(
                ownerId: ownerId,
                role: role,
                vehicleId: vehicleId,
                entryId: entryId,
                path: path,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Attachments, Attachment>(table),
                  $AttachmentsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false, entryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $AttachmentsReferences._vehicleIdTable(
                          db,
                        ),
                        referencedColumn: $AttachmentsReferences
                            ._vehicleIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (entryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entryId,
                        referencedTable: $AttachmentsReferences._entryIdTable(
                          db,
                        ),
                        referencedColumn: $AttachmentsReferences
                            ._entryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $AttachmentsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Attachments,
      Attachment,
      $AttachmentsFilterComposer,
      $AttachmentsOrderingComposer,
      $AttachmentsAnnotationComposer,
      $AttachmentsCreateCompanionBuilder,
      $AttachmentsUpdateCompanionBuilder,
      (Attachment, $AttachmentsReferences),
      Attachment,
      PrefetchHooks Function({bool vehicleId, bool entryId})
    >;
typedef $BudgetsCreateCompanionBuilder = BudgetsCompanion Function({
  required String scope,
  Value<String?> vehicleId,
  required String currency,
  required int amountMinor,
  Value<int> rowid,
});
typedef $BudgetsUpdateCompanionBuilder = BudgetsCompanion Function({
  Value<String> scope,
  Value<String?> vehicleId,
  Value<String> currency,
  Value<int> amountMinor,
  Value<int> rowid,
});

final class $BudgetsReferences
    extends BaseReferences<_$AppDatabase, Budgets, BudgetRow> {
  $BudgetsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Vehicles _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('budgets__vehicle_id__vehicles__id');

  $VehiclesProcessedTableManager? get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id');
    if ($_column == null) return null;
    final manager = $VehiclesTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $BudgetsFilterComposer extends Composer<_$AppDatabase, Budgets> {
  $BudgetsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  $VehiclesFilterComposer get vehicleId {
    final $VehiclesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $BudgetsOrderingComposer extends Composer<_$AppDatabase, Budgets> {
  $BudgetsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  $VehiclesOrderingComposer get vehicleId {
    final $VehiclesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $BudgetsAnnotationComposer extends Composer<_$AppDatabase, Budgets> {
  $BudgetsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  $VehiclesAnnotationComposer get vehicleId {
    final $VehiclesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $BudgetsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Budgets,
          BudgetRow,
          $BudgetsFilterComposer,
          $BudgetsOrderingComposer,
          $BudgetsAnnotationComposer,
          $BudgetsCreateCompanionBuilder,
          $BudgetsUpdateCompanionBuilder,
          (BudgetRow, $BudgetsReferences),
          BudgetRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $BudgetsTableManager(_$AppDatabase db, Budgets table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $BudgetsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $BudgetsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $BudgetsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> scope = const Value.absent(),
                Value<String?> vehicleId = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetsCompanion(
                scope: scope,
                vehicleId: vehicleId,
                currency: currency,
                amountMinor: amountMinor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String scope,
                Value<String?> vehicleId = const Value.absent(),
                required String currency,
                required int amountMinor,
                Value<int> rowid = const Value.absent(),
              }) => BudgetsCompanion.insert(
                scope: scope,
                vehicleId: vehicleId,
                currency: currency,
                amountMinor: amountMinor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Budgets, BudgetRow>(table),
                  $BudgetsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $BudgetsReferences._vehicleIdTable(db),
                        referencedColumn: $BudgetsReferences
                            ._vehicleIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $BudgetsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Budgets,
      BudgetRow,
      $BudgetsFilterComposer,
      $BudgetsOrderingComposer,
      $BudgetsAnnotationComposer,
      $BudgetsCreateCompanionBuilder,
      $BudgetsUpdateCompanionBuilder,
      (BudgetRow, $BudgetsReferences),
      BudgetRow,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $RecurringExpenseTemplatesCreateCompanionBuilder =
    RecurringExpenseTemplatesCompanion Function({
      required String id,
      required String vehicleId,
      required String categoryId,
      required String title,
      required String currency,
      required int amountMinor,
      required int intervalDays,
      required String nextDue,
      Value<int> rowid,
    });
typedef $RecurringExpenseTemplatesUpdateCompanionBuilder =
    RecurringExpenseTemplatesCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> categoryId,
      Value<String> title,
      Value<String> currency,
      Value<int> amountMinor,
      Value<int> intervalDays,
      Value<String> nextDue,
      Value<int> rowid,
    });

final class $RecurringExpenseTemplatesReferences
    extends
        BaseReferences<
          _$AppDatabase,
          RecurringExpenseTemplates,
          RecurringExpenseTemplate
        > {
  $RecurringExpenseTemplatesReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static Vehicles _vehicleIdTable(_$AppDatabase db) => db.vehicles.createAlias(
    'recurring_expense_templates__vehicle_id__vehicles__id',
  );

  $VehiclesProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $VehiclesTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static ExpenseCategories _categoryIdTable(_$AppDatabase db) =>
      db.expenseCategories.createAlias(
        'recurring_expense_templates__category_id__expense_categories__id',
      );

  $ExpenseCategoriesProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $ExpenseCategoriesTableManager(
      $_db,
      $_db.expenseCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $RecurringExpenseTemplatesFilterComposer
    extends Composer<_$AppDatabase, RecurringExpenseTemplates> {
  $RecurringExpenseTemplatesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextDue => $composableBuilder(
    column: $table.nextDue,
    builder: (column) => ColumnFilters(column),
  );

  $VehiclesFilterComposer get vehicleId {
    final $VehiclesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExpenseCategoriesFilterComposer get categoryId {
    final $ExpenseCategoriesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseCategoriesFilterComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RecurringExpenseTemplatesOrderingComposer
    extends Composer<_$AppDatabase, RecurringExpenseTemplates> {
  $RecurringExpenseTemplatesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextDue => $composableBuilder(
    column: $table.nextDue,
    builder: (column) => ColumnOrderings(column),
  );

  $VehiclesOrderingComposer get vehicleId {
    final $VehiclesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExpenseCategoriesOrderingComposer get categoryId {
    final $ExpenseCategoriesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseCategoriesOrderingComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RecurringExpenseTemplatesAnnotationComposer
    extends Composer<_$AppDatabase, RecurringExpenseTemplates> {
  $RecurringExpenseTemplatesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nextDue =>
      $composableBuilder(column: $table.nextDue, builder: (column) => column);

  $VehiclesAnnotationComposer get vehicleId {
    final $VehiclesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $VehiclesAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $ExpenseCategoriesAnnotationComposer get categoryId {
    final $ExpenseCategoriesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.expenseCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ExpenseCategoriesAnnotationComposer(
            $db: $db,
            $table: $db.expenseCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $RecurringExpenseTemplatesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          RecurringExpenseTemplates,
          RecurringExpenseTemplate,
          $RecurringExpenseTemplatesFilterComposer,
          $RecurringExpenseTemplatesOrderingComposer,
          $RecurringExpenseTemplatesAnnotationComposer,
          $RecurringExpenseTemplatesCreateCompanionBuilder,
          $RecurringExpenseTemplatesUpdateCompanionBuilder,
          (RecurringExpenseTemplate, $RecurringExpenseTemplatesReferences),
          RecurringExpenseTemplate,
          PrefetchHooks Function({bool vehicleId, bool categoryId})
        > {
  $RecurringExpenseTemplatesTableManager(
    _$AppDatabase db,
    RecurringExpenseTemplates table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RecurringExpenseTemplatesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RecurringExpenseTemplatesOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $RecurringExpenseTemplatesAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<String> nextDue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecurringExpenseTemplatesCompanion(
                id: id,
                vehicleId: vehicleId,
                categoryId: categoryId,
                title: title,
                currency: currency,
                amountMinor: amountMinor,
                intervalDays: intervalDays,
                nextDue: nextDue,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String categoryId,
                required String title,
                required String currency,
                required int amountMinor,
                required int intervalDays,
                required String nextDue,
                Value<int> rowid = const Value.absent(),
              }) => RecurringExpenseTemplatesCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                categoryId: categoryId,
                title: title,
                currency: currency,
                amountMinor: amountMinor,
                intervalDays: intervalDays,
                nextDue: nextDue,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    RecurringExpenseTemplates,
                    RecurringExpenseTemplate
                  >(table),
                  $RecurringExpenseTemplatesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false, categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $RecurringExpenseTemplatesReferences
                            ._vehicleIdTable(db),
                        referencedColumn: $RecurringExpenseTemplatesReferences
                            ._vehicleIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (categoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.categoryId,
                        referencedTable: $RecurringExpenseTemplatesReferences
                            ._categoryIdTable(db),
                        referencedColumn: $RecurringExpenseTemplatesReferences
                            ._categoryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $RecurringExpenseTemplatesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      RecurringExpenseTemplates,
      RecurringExpenseTemplate,
      $RecurringExpenseTemplatesFilterComposer,
      $RecurringExpenseTemplatesOrderingComposer,
      $RecurringExpenseTemplatesAnnotationComposer,
      $RecurringExpenseTemplatesCreateCompanionBuilder,
      $RecurringExpenseTemplatesUpdateCompanionBuilder,
      (RecurringExpenseTemplate, $RecurringExpenseTemplatesReferences),
      RecurringExpenseTemplate,
      PrefetchHooks Function({bool vehicleId, bool categoryId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $VehiclesTableManager get vehicles =>
      $VehiclesTableManager(_db, _db.vehicles);
  $ExpenseCategoriesTableManager get expenseCategories =>
      $ExpenseCategoriesTableManager(_db, _db.expenseCategories);
  $EntriesTableManager get entries => $EntriesTableManager(_db, _db.entries);
  $OdometerReadingsTableManager get odometerReadings =>
      $OdometerReadingsTableManager(_db, _db.odometerReadings);
  $ExpenseLedgerTableManager get expenseLedger =>
      $ExpenseLedgerTableManager(_db, _db.expenseLedger);
  $FuelEntriesTableManager get fuelEntries =>
      $FuelEntriesTableManager(_db, _db.fuelEntries);
  $ChargingEntriesTableManager get chargingEntries =>
      $ChargingEntriesTableManager(_db, _db.chargingEntries);
  $ServiceRecordsTableManager get serviceRecords =>
      $ServiceRecordsTableManager(_db, _db.serviceRecords);
  $ServicePartsTableManager get serviceParts =>
      $ServicePartsTableManager(_db, _db.serviceParts);
  $RemindersTableManager get reminders =>
      $RemindersTableManager(_db, _db.reminders);
  $DocumentsTableManager get documents =>
      $DocumentsTableManager(_db, _db.documents);
  $WarrantiesTableManager get warranties =>
      $WarrantiesTableManager(_db, _db.warranties);
  $AttachmentsTableManager get attachments =>
      $AttachmentsTableManager(_db, _db.attachments);
  $BudgetsTableManager get budgets => $BudgetsTableManager(_db, _db.budgets);
  $RecurringExpenseTemplatesTableManager get recurringExpenseTemplates =>
      $RecurringExpenseTemplatesTableManager(
        _db,
        _db.recurringExpenseTemplates,
      );
}
