import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:odoloom/core/database/app_database.dart';
import 'package:odoloom/core/domain/garage_repository.dart';
import 'package:odoloom/core/services/preferences.dart';
import 'package:odoloom/features/garage/presentation/garage_screen.dart';
import 'package:odoloom/features/records/presentation/record_form_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late AppDatabase database;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    database = AppDatabase(NativeDatabase.memory());
    await database.initialize();
    GetIt.I.registerSingleton<GarageRepository>(database);
    GetIt.I.registerSingleton<Preferences>(await Preferences.load());
  });

  tearDown(() async {
    await GetIt.I.reset();
    await database.close();
  });

  Future<void> openForm(WidgetTester tester, Widget form) async {
    tester.view.physicalSize = const Size(450, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final router = GoRouter(
      initialLocation: '/form',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('Home')),
        ),
        GoRoute(path: '/form', builder: (_, _) => form),
        GoRoute(
          path: '/records',
          builder: (_, _) => const Scaffold(body: Text('Records')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
  }

  Finder field(String label) => find.byWidgetPredicate(
    (widget) => widget is TextField && widget.decoration?.labelText == label,
  );

  Future<void> save(WidgetTester tester) async {
    final button = find.text('Save');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'vehicle form validates nickname and persists the first vehicle',
    (tester) async {
      await openForm(tester, const VehicleFormScreen());
      await save(tester);
      expect(find.text('Required'), findsOneWidget);

      await tester.ensureVisible(field('Vehicle nickname'));
      await tester.enterText(field('Vehicle nickname'), 'Monsoon');
      await tester.enterText(field('Registration number'), 'KL 01 AB 1234');
      await tester.enterText(field('Initial odometer'), '100');
      await tester.enterText(field('Current odometer'), '120');
      await save(tester);

      expect(find.text('Home'), findsOneWidget);
      final saved = await tester.runAsync(() => database.watchVehicles().first);
      expect(saved!.single.name, 'Monsoon');
      expect(saved.single.registration, 'KL 01 AB 1234');
      expect(saved.single.currentOdometer, 120);
    },
  );

  testWidgets('expense form validates amount and saves the selected category', (
    tester,
  ) async {
    await tester.runAsync(
      () => database.saveVehicle(const Vehicle(id: 'car', name: 'Monsoon')),
    );
    await openForm(
      tester,
      const RecordFormScreen(vehicleId: 'car', type: EntryKind.expense),
    );
    await tester.enterText(field('Description'), 'Parking charge');
    await tester.tap(find.text('Category'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Parking').last);
    await tester.tap(find.text('Parking').last);
    await tester.pumpAndSettle();

    await tester.enterText(field('Amount'), '-1');
    await save(tester);
    expect(find.text('Enter a valid number'), findsOneWidget);

    await tester.ensureVisible(field('Amount'));
    await tester.enterText(field('Amount'), '25.50');
    await save(tester);
    expect(find.text('Records'), findsOneWidget);
    final entries = await tester.runAsync(
      () => database.pageEntries(const EntryFilter(kinds: {EntryKind.expense})),
    );
    expect(entries!.single.amountMinor, 2550);
    expect(entries.single.categoryId, 'parking');
  });

  testWidgets(
    'fuel form derives total price and records the selected refill mode',
    (tester) async {
      await tester.runAsync(
        () => database.saveVehicle(const Vehicle(id: 'car', name: 'Monsoon')),
      );
      await openForm(
        tester,
        const RecordFormScreen(vehicleId: 'car', type: EntryKind.fuel),
      );
      await tester.enterText(field('Odometer'), '120');
      await tester.enterText(field('Quantity'), '3.5');
      await tester.enterText(field('Price per unit'), '105');
      expect(
        tester.widget<TextField>(field('Total amount')).controller!.text,
        '367.5',
      );

      await tester.tap(find.text('Full tank'));
      await tester.pumpAndSettle();
      expect(find.text('Partial refill'), findsOneWidget);
      await save(tester);
      expect(find.text('Records'), findsOneWidget);

      final entries = await tester.runAsync(
        () => database.pageEntries(const EntryFilter(kinds: {EntryKind.fuel})),
      );
      expect(entries!.single.amountMinor, 36750);
      expect(entries.single.quantity, 3.5);
      expect(entries.single.full, isFalse);
    },
  );
}
