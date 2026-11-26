import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:integration_test/integration_test.dart';
import 'package:odoloom/app/app.dart';
import 'package:odoloom/core/database/app_database.dart';
import 'package:odoloom/core/domain/garage_repository.dart';
import 'package:odoloom/core/services/attachment_store.dart';
import 'package:odoloom/core/services/backup_service.dart';
import 'package:odoloom/core/services/preferences.dart';
import 'package:odoloom/core/services/report_service.dart';
import 'package:path/path.dart' as path;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'offline onboarding, records, insights, reports, backup and persistence',
    (tester) async {
      final temp = await Directory.systemTemp.createTemp('odo-integration-');
      final databaseFile = File(path.join(temp.path, 'garage.sqlite'));
      SharedPreferences.setMockInitialValues({
        'remindersEnabled': false,
        'reducedMotion': true,
      });
      final bootstrap = OdoLoomBootstrap(
        openDatabase: () =>
            AppDatabase(NativeDatabase.createInBackground(databaseFile)),
        openAttachments: () => AttachmentStore(
          directory: Directory(path.join(temp.path, 'attachments')),
        ),
      );
      await tester.pumpWidget(bootstrap);
      await _waitFor(tester, find.text('Your garage, reimagined'));
      await tester.tap(find.text('Skip'));
      await _waitFor(tester, find.text('Vehicle nickname'));

      await _enter(tester, 'Vehicle nickname', 'Test Roadster');
      await _save(tester);
      await _waitFor(tester, find.text('Add fuel'));
      final repository = GetIt.I<GarageRepository>();
      final vehicle = (await repository.watchVehicles().first).single;
      expect(vehicle.name, 'Test Roadster');

      await tester.tap(find.text('Add fuel'));
      await _waitFor(tester, find.text('Quantity'));
      await _enter(tester, 'Title', 'First fill');
      await _enter(tester, 'Odometer', '100');
      await _enter(tester, 'Quantity', '10');
      await _enter(tester, 'Price per unit', '100');
      await _save(tester);
      await _waitFor(tester, find.text('Add fuel'));
      await tester.tap(find.text('Add fuel'));
      await _waitFor(tester, find.text('Quantity'));
      await _enter(tester, 'Title', 'Second fill');
      await _enter(tester, 'Odometer', '300');
      await _enter(tester, 'Quantity', '10');
      await _enter(tester, 'Price per unit', '100');
      await _save(tester);
      await _waitFor(tester, find.text('Add fuel'));

      final overview = await repository.getSummary(
        EntryFilter(vehicleId: vehicle.id),
      );
      expect(overview.fuelEfficiency, 20);
      expect(overview.totals['INR'], 200000);

      await tester.tap(find.text('Add expense'));
      await _waitFor(tester, find.text('Description'));
      await _enter(tester, 'Description', 'Parking test');
      final category = find.text('Category');
      await tester.ensureVisible(category);
      await tester.pumpAndSettle();
      await tester.tap(category);
      await tester.pumpAndSettle();
      final parking = find.text('Parking').last;
      await tester.ensureVisible(parking);
      await tester.pumpAndSettle();
      await tester.tap(parking);
      await tester.pumpAndSettle();
      await _enter(tester, 'Amount', '75');
      await _save(tester);
      await _waitFor(tester, find.text('Add service'));
      await tester.tap(find.text('Add service'));
      await _waitFor(tester, find.text('Service category'));
      await _enter(tester, 'Title', 'Inspection test');
      await _enter(tester, 'Odometer', '300');
      await _enter(tester, 'Total service cost', '550');
      await _save(tester);
      await _waitFor(tester, find.byTooltip('Quick add'));
      await tester.tap(find.byTooltip('Quick add'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add reminder'));
      await _waitFor(tester, find.text('Due odometer'));
      await _enter(tester, 'Title', 'Service interval test');
      await _enter(tester, 'Due odometer', '600');
      await _save(tester);
      await _waitFor(tester, find.text('Add fuel'));
      final combined = await repository.getSummary(
        EntryFilter(vehicleId: vehicle.id),
      );
      expect(combined.totals['INR'], 262500);
      expect(combined.serviceCount, 1);

      await tester.tap(find.text('Insights'));
      await _waitFor(tester, find.text('Ownership costs'));
      expect(find.text('Total expenses'), findsOneWidget);
      final materialContext = tester.element(find.text('Ownership costs'));
      GoRouter.of(materialContext).push('/reports');
      await _waitFor(tester, find.text('Reports'));

      final today = DateTime.now();
      final request = ReportRequest(
        type: ReportType.fullHistory,
        start: today,
        end: today,
        vehicleId: vehicle.id,
        includeSensitive: true,
      );
      final service = ReportService(repository, GetIt.I<Preferences>());
      expect(utf8.decode(await service.csv(request)), contains('Parking test'));
      final pdf = await service.pdf(request);
      expect(ascii.decode(pdf.take(4).toList()), '%PDF');

      await _verifyBackup(temp, repository, vehicle.id);

      final reopened = AppDatabase(
        NativeDatabase.createInBackground(databaseFile),
      );
      try {
        expect((await reopened.getVehicle(vehicle.id))?.currentOdometer, 300);
        expect(
          (await reopened.pageEntries(EntryFilter(vehicleId: vehicle.id)))
              .length,
          6,
        );
      } finally {
        await reopened.close();
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );
}

Future<void> _verifyBackup(
  Directory temp,
  GarageRepository repository,
  String vehicleId,
) async {
  final store = GetIt.I<AttachmentStore>();
  final attachment = store.newReference('png');
  final image = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+aKSsAAAAASUVORK5CYII=',
  );
  await store.resolve(attachment).writeAsBytes(image);
  await repository.saveEntry(
    Entry(
      id: 'receipt-test',
      kind: EntryKind.document,
      date: DateTime.now(),
      vehicleId: vehicleId,
      title: 'Test document',
      attachmentPath: attachment,
      details: const {'fileType': 'png', 'documentType': 'Other'},
    ),
  );
  final originalPicker = FilePicker.platform;
  FilePicker.platform = _WorkspacePicker(
    File(path.join(temp.path, 'test.odoloom')),
  );
  try {
    final backup = GetIt.I<BackupService>();
    const passphrase = 'controlled-test-passphrase';
    final result = await backup.save(password: passphrase);
    expect(result.saved, isTrue);
    expect(result.missingFiles, 0);
    final input = await backup.choose();
    expect(input!.encrypted, isTrue);
    final ready = await backup.prepare(input, password: passphrase);
    try {
      expect(ready.fileCount, 1);
      expect(ready.missingFiles, 0);
      await repository.deleteVehicle(vehicleId);
      await store.delete(attachment);
      expect(await repository.getVehicle(vehicleId), isNull);
      expect(await backup.restore(ready), isTrue);
      final restored = await repository.getEntry('receipt-test');
      expect(restored?.vehicleId, vehicleId);
      expect(restored?.attachmentPath, isNot(attachment));
      expect(
        await store.resolve(restored!.attachmentPath!).readAsBytes(),
        image,
      );
    } finally {
      await ready.dispose();
    }
  } finally {
    FilePicker.platform = originalPicker;
  }
}

class _WorkspacePicker extends FilePicker {
  _WorkspacePicker(this.file);

  final File file;

  @override
  Future<String?> saveFile({
    String? dialogTitle,
    String? fileName,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Uint8List? bytes,
    bool lockParentWindow = false,
  }) async {
    if (bytes == null) return null;
    return (await file.writeAsBytes(bytes, flush: true)).path;
  }

  @override
  Future<FilePickerResult?> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    bool allowCompression = false,
    int compressionQuality = 0,
    bool allowMultiple = false,
    bool withData = false,
    bool withReadStream = false,
    bool lockParentWindow = false,
    bool readSequential = false,
  }) async {
    return FilePickerResult([
      PlatformFile(
        name: path.basename(file.path),
        size: await file.length(),
        path: file.path,
      ),
    ]);
  }
}

Future<void> _waitFor(WidgetTester tester, Finder finder) async {
  for (var attempt = 0; attempt < 70 && finder.evaluate().isEmpty; attempt++) {
    await tester.pump(const Duration(milliseconds: 100));
    await Future<void>.delayed(const Duration(milliseconds: 30));
  }
  expect(finder, findsWidgets);
  await tester.pumpAndSettle();
}

Future<void> _enter(WidgetTester tester, String label, String value) async {
  final field = find.byWidgetPredicate(
    (widget) => widget is TextField && widget.decoration?.labelText == label,
  );
  await tester.ensureVisible(field.first);
  await tester.pumpAndSettle();
  await tester.enterText(field.first, value);
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();
}

Future<void> _save(WidgetTester tester) async {
  final button = find.text('Save');
  await tester.pumpAndSettle();
  expect(
    button.hitTestable(),
    findsOneWidget,
    reason:
        'Save widgets: ${button.evaluate().length}. Saved banners: ${find.text('Saved').evaluate().length}.',
  );
  await tester.tap(button);
  await tester.pumpAndSettle();
}
