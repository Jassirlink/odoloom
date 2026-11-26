enum VehicleType {
  car('Car'),
  motorcycle('Motorcycle'),
  scooter('Scooter'),
  electricCar('Electric car'),
  electricTwoWheeler('Electric motorcycle or scooter'),
  other('Other');

  const VehicleType(this.label);

  final String label;
}

enum FuelType {
  petrol('Petrol'),
  diesel('Diesel'),
  cng('CNG'),
  lpg('LPG'),
  electric('Electric'),
  hybrid('Hybrid'),
  other('Other');

  const FuelType(this.label);

  final String label;
}

enum EntryKind {
  fuel('Fuel'),
  charging('Charging'),
  expense('Expense'),
  service('Service'),
  odometer('Odometer'),
  reminder('Reminder'),
  document('Document'),
  warranty('Warranty');

  const EntryKind(this.label);

  final String label;
}

final class Vehicle {
  const Vehicle({
    required this.id,
    required this.name,
    this.type = VehicleType.car,
    this.fuelType = FuelType.petrol,
    this.manufacturer = '',
    this.model = '',
    this.variant = '',
    this.registration = '',
    this.transmission = '',
    this.color = '',
    this.notes = '',
    this.year,
    this.purchaseMinor,
    this.purchaseCurrency = 'INR',
    this.purchasedAt,
    this.initialOdometer = 0,
    this.currentOdometer = 0,
    this.tankCapacity,
    this.batteryCapacity,
    this.imagePath,
    this.archived = false,
  });

  final String id;
  final String name;
  final VehicleType type;
  final FuelType fuelType;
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
  final DateTime? purchasedAt;
  final double initialOdometer;
  final double currentOdometer;
  final double? tankCapacity;
  final double? batteryCapacity;
  final String? imagePath;
  final bool archived;

  bool get isElectric =>
      fuelType == FuelType.electric ||
      type == VehicleType.electricCar ||
      type == VehicleType.electricTwoWheeler;
}

final class Entry {
  const Entry({
    required this.id,
    required this.kind,
    required this.date,
    this.vehicleId,
    this.title = '',
    this.notes = '',
    this.currency = 'INR',
    this.categoryId,
    this.attachmentPath,
    this.amountMinor,
    this.odometer,
    this.quantity,
    this.full = false,
    this.missed = false,
    this.reset = false,
    this.completed = false,
    this.dueDate,
    this.dueOdometer,
    this.details = const {},
  });

  final String id;
  final EntryKind kind;
  final DateTime date;
  final String? vehicleId;
  final String title;
  final String notes;
  final String currency;
  final String? categoryId;
  final String? attachmentPath;
  final int? amountMinor;

  /// Distance in kilometres. Database values are stored in thousandths.
  final double? odometer;

  /// Volume in litres, mass in kilograms or energy in kWh by source.
  final double? quantity;
  final bool full;
  final bool missed;
  final bool reset;
  final bool completed;
  final DateTime? dueDate;
  final double? dueOdometer;
  final Map<String, String> details;

  Entry copyWith({
    Map<String, String>? details,
    DateTime? date,
    DateTime? dueDate,
    bool? completed,
  }) => Entry(
    id: id,
    kind: kind,
    date: date ?? this.date,
    vehicleId: vehicleId,
    title: title,
    notes: notes,
    currency: currency,
    categoryId: categoryId,
    attachmentPath: attachmentPath,
    amountMinor: amountMinor,
    odometer: odometer,
    quantity: quantity,
    full: full,
    missed: missed,
    reset: reset,
    completed: completed ?? this.completed,
    dueDate: dueDate ?? this.dueDate,
    dueOdometer: dueOdometer,
    details: details ?? this.details,
  );
}

final class EntryFilter {
  const EntryFilter({
    this.vehicleId,
    this.kinds,
    this.start,
    this.end,
    this.categoryId,
    this.currency,
    this.search = '',
    this.completed,
    this.useDueDate = false,
    this.newestFirst = true,
    this.limit = 40,
    this.offset = 0,
  });

  final String? vehicleId;
  final Set<EntryKind>? kinds;

  /// Inclusive lower bound on the activity timestamp.
  final DateTime? start;

  /// Exclusive upper bound on the activity timestamp.
  final DateTime? end;
  final String? categoryId;
  final String? currency;
  final String search;
  final bool? completed;
  final bool useDueDate;
  final bool newestFirst;
  final int limit;
  final int offset;
}

final class ExpenseCategory {
  const ExpenseCategory({
    required this.id,
    required this.name,
    this.icon = 0,
    this.color = 0,
    this.builtIn = false,
  });

  final String id;
  final String name;
  final int icon;
  final int color;
  final bool builtIn;
}

final class Budget {
  const Budget({
    this.vehicleId,
    this.currency = 'INR',
    required this.amountMinor,
  });

  final String? vehicleId;
  final String currency;
  final int amountMinor;
}

final class RecurringExpense {
  const RecurringExpense({
    required this.id,
    required this.vehicleId,
    required this.categoryId,
    required this.title,
    required this.currency,
    required this.amountMinor,
    required this.intervalDays,
    required this.nextDue,
  });

  final String id;
  final String vehicleId;
  final String categoryId;
  final String title;
  final String currency;
  final int amountMinor;
  final int intervalDays;
  final DateTime nextDue;
}

final class ExpenseBreakdown {
  const ExpenseBreakdown({
    required this.key,
    required this.label,
    required this.currency,
    required this.amountMinor,
    required this.count,
  });

  final String key;
  final String label;
  final String currency;
  final int amountMinor;
  final int count;
}

final class EfficiencyInterval {
  const EfficiencyInterval({
    required this.vehicleId,
    required this.unit,
    required this.date,
    required this.distance,
    required this.quantity,
  });

  final String vehicleId;
  final String unit;
  final DateTime date;
  final double distance;
  final double quantity;

  double get efficiency => distance / quantity;
}

final class ConsumptionTotal {
  const ConsumptionTotal({
    required this.fuel,
    required this.unit,
    required this.currency,
    required this.quantity,
    required this.amountMinor,
  });

  final FuelType fuel;
  final String unit;
  final String currency;
  final double quantity;
  final int amountMinor;
}

final class GarageSnapshot {
  const GarageSnapshot({
    this.totals = const {},
    this.categoryTotals = const [],
    this.monthlyTotals = const [],
    this.dailyTotals = const [],
    this.vehicleTotals = const [],
    this.kindTotals = const [],
    this.consumption = const [],
    this.fuelIntervals = const [],
    this.energyIntervals = const [],
    this.fuelEfficiency,
    this.energyEfficiency,
    this.fuelEfficiencyUnit,
    this.distance,
    this.costPerKilometre = const {},
    this.serviceCount = 0,
  });

  final Map<String, int> totals;
  final List<ExpenseBreakdown> categoryTotals;
  final List<ExpenseBreakdown> monthlyTotals;
  final List<ExpenseBreakdown> dailyTotals;
  final List<ExpenseBreakdown> vehicleTotals;
  final List<ExpenseBreakdown> kindTotals;
  final List<ConsumptionTotal> consumption;
  final List<EfficiencyInterval> fuelIntervals;
  final List<EfficiencyInterval> energyIntervals;
  final double? fuelEfficiency;
  final double? energyEfficiency;
  final String? fuelEfficiencyUnit;
  final double? distance;
  final Map<String, double> costPerKilometre;
  final int serviceCount;
}

enum GarageValidationReason { odometer, invalid, dependency, duplicate }

final class GarageValidationException implements Exception {
  const GarageValidationException(
    this.message, {
    this.reason = GarageValidationReason.invalid,
  });

  final String message;
  final GarageValidationReason reason;

  @override
  String toString() => message;
}

abstract interface class GarageRepository {
  Future<Set<String>> attachmentReferences();
  Stream<List<Vehicle>> watchVehicles({bool includeArchived = false});
  Future<Vehicle?> getVehicle(String id);
  Future<void> saveVehicle(Vehicle vehicle);
  Future<void> archiveVehicle(String id, bool archived);
  Future<void> deleteVehicle(String id);
  Future<Entry?> getEntry(String id);
  Future<void> saveEntry(Entry entry);
  Future<void> deleteEntry(String id);
  Future<void> completeReminder(String id, {DateTime? completedOn});
  Future<List<Entry>> pageEntries(EntryFilter filter);
  Stream<List<Entry>> watchEntries(EntryFilter filter);
  Stream<List<ExpenseCategory>> watchCategories();
  Future<void> saveCategory(ExpenseCategory category);
  Future<void> deleteCategory(String id);
  Stream<GarageSnapshot> watchSummary(EntryFilter filter);
  Future<GarageSnapshot> getSummary(EntryFilter filter);
  Stream<Budget?> watchBudget(String? vehicleId, String currency);
  Future<void> saveBudget(Budget budget);
  Stream<List<RecurringExpense>> watchRecurringExpenses();
  Future<void> saveRecurringExpense(RecurringExpense template);
  Future<void> deleteRecurringExpense(String id);
  Future<void> recordRecurringExpense(String id);
}
