import 'dart:convert';
import 'dart:isolate';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../domain/garage_repository.dart';
import 'preferences.dart';

enum ReportType {
  expenses('Vehicle expenses', {
    EntryKind.fuel,
    EntryKind.charging,
    EntryKind.expense,
    EntryKind.service,
  }),
  fuel('Fuel consumption', {EntryKind.fuel}),
  charging('EV charging', {EntryKind.charging}),
  maintenance('Maintenance history', {EntryKind.service}),
  ownership('Annual ownership costs', {
    EntryKind.fuel,
    EntryKind.charging,
    EntryKind.expense,
    EntryKind.service,
  }),
  fullHistory('Complete vehicle history', null),
  resale('Resale history', {
    EntryKind.odometer,
    EntryKind.service,
    EntryKind.warranty,
  });

  const ReportType(this.label, this.kinds);

  final String label;
  final Set<EntryKind>? kinds;
}

class ReportRequest {
  const ReportRequest({
    required this.type,
    required this.start,
    required this.end,
    required this.vehicleId,
    required this.includeSensitive,
  });

  final ReportType type;
  final DateTime start;
  final DateTime end;
  final String? vehicleId;
  final bool includeSensitive;
}

class ReportService {
  const ReportService(this._repository, this._preferences);

  final GarageRepository _repository;
  final Preferences _preferences;

  Future<Uint8List> pdf(ReportRequest request) async {
    final data = await _load(request, maximum: 3500);
    final manrope = await rootBundle.load('assets/fonts/Manrope.ttf');
    final supplemental = await rootBundle.load(
      'assets/fonts/NotoSansMalayalam.ttf',
    );
    return Isolate.run(() => _renderPdf(data, manrope, supplemental));
  }

  Future<Uint8List> csv(ReportRequest request) async {
    final data = await _load(request, maximum: 25000);
    return Isolate.run(() => _renderCsv(data));
  }

  Future<_ReportData> _load(
    ReportRequest request, {
    required int maximum,
  }) async {
    final start = DateTime(
      request.start.year,
      request.start.month,
      request.start.day,
    );
    final end = DateTime(
      request.end.year,
      request.end.month,
      request.end.day + 1,
    );
    final candidates = await _repository
        .watchVehicles(includeArchived: true)
        .first;
    final vehicles = candidates
        .where(
          (vehicle) =>
              request.vehicleId == null || vehicle.id == request.vehicleId,
        )
        .toList();
    final summary = await _repository.getSummary(
      EntryFilter(
        vehicleId: request.vehicleId,
        kinds: request.type.kinds,
        start: start,
        end: end,
      ),
    );
    final entries = <Entry>[];
    var offset = 0;
    while (true) {
      final page = await _repository.pageEntries(
        EntryFilter(
          vehicleId: request.vehicleId,
          kinds: request.type.kinds,
          start: start,
          end: end,
          limit: 200,
          offset: offset,
          newestFirst: false,
        ),
      );
      entries.addAll(
        page.where(
          (entry) => entry.kind != EntryKind.reminder || entry.completed,
        ),
      );
      if (entries.length > maximum) {
        throw const FormatException(
          'This report is too large. Select a shorter date range.',
        );
      }
      if (page.length < 200) break;
      offset += page.length;
    }
    return _ReportData(
      request: request,
      summary: summary,
      vehicles: vehicles,
      entries: entries,
      distanceUnit: _preferences.distanceUnit,
      fuelUnit: _preferences.fuelUnit,
      datePattern: _preferences.datePattern,
      generated: DateTime.now(),
    );
  }
}

class _ReportData {
  const _ReportData({
    required this.request,
    required this.summary,
    required this.vehicles,
    required this.entries,
    required this.distanceUnit,
    required this.fuelUnit,
    required this.datePattern,
    required this.generated,
  });

  final ReportRequest request;
  final GarageSnapshot summary;
  final List<Vehicle> vehicles;
  final List<Entry> entries;
  final String distanceUnit;
  final String fuelUnit;
  final String datePattern;
  final DateTime generated;

  String date(DateTime value) =>
      DateFormat(datePattern).format(value.toLocal());

  String distance(double value) => distanceUnit == 'mi'
      ? '${(value / 1.609344).toStringAsFixed(1)} mi'
      : '${value.toStringAsFixed(1)} km';

  String quantity(Entry entry) {
    final value = entry.quantity;
    if (value == null) return '';
    if (entry.kind == EntryKind.charging) {
      return '${value.toStringAsFixed(2)} kWh';
    }
    if (entry.details['fuelType'] == 'cng' ||
        entry.details['fuelType'] == 'CNG' ||
        entry.details['unit'] == 'kg') {
      return '${value.toStringAsFixed(2)} kg';
    }
    return fuelUnit == 'US gal'
        ? '${(value / 3.785411784).toStringAsFixed(2)} US gal'
        : '${value.toStringAsFixed(2)} L';
  }

  String title(Entry entry) =>
      request.includeSensitive && entry.title.isNotEmpty
      ? entry.title
      : entry.kind.label;

  String vehicleName(String? id) {
    if (id == null) return 'Owner';
    for (final vehicle in vehicles) {
      if (vehicle.id != id) continue;
      return request.includeSensitive
          ? vehicle.name
          : publicVehicleName(vehicle);
    }
    return 'Vehicle';
  }

  String publicVehicleName(Vehicle vehicle) {
    final descriptor = '${vehicle.manufacturer} ${vehicle.model}'.trim();
    if (descriptor.isEmpty ||
        (vehicle.registration.isNotEmpty &&
            descriptor.toLowerCase().contains(
              vehicle.registration.toLowerCase(),
            ))) {
      return vehicle.type.label;
    }
    return descriptor;
  }
}

String _amount(int minor, String currency, {bool symbol = true}) {
  final formatter = NumberFormat.simpleCurrency(
    name: currency,
    locale: 'en_IN',
  );
  final units = formatter.decimalDigits ?? 2;
  final divisor = List.filled(
    units,
    10,
  ).fold(1, (amount, digit) => amount * digit);
  final value = minor / divisor;
  return symbol ? formatter.format(value) : value.toStringAsFixed(units);
}

String _csvCell(String text) {
  final safe = RegExp(r'^[\s\uFEFF]*[=+\-@]|^[\t\r\n]').hasMatch(text)
      ? "'$text"
      : text;
  return '"${safe.replaceAll('"', '""')}"';
}

Uint8List _renderCsv(_ReportData data) {
  final output = StringBuffer('\ufeff');
  void row(List<String> values) =>
      output.write('${values.map(_csvCell).join(',')}\r\n');
  row([
    'Date',
    'Vehicle',
    'Activity',
    'Description',
    'Odometer',
    'Quantity',
    'Currency',
    'Amount',
    if (data.request.includeSensitive) ...[
      'Registration',
      'Document number',
      'Notes',
    ],
  ]);
  final lookup = {for (final vehicle in data.vehicles) vehicle.id: vehicle};
  for (final entry in data.entries) {
    row([
      entry.date.toLocal().toIso8601String(),
      data.vehicleName(entry.vehicleId),
      entry.kind.label,
      data.title(entry),
      if (entry.odometer == null) '' else data.distance(entry.odometer!),
      data.quantity(entry),
      if (entry.amountMinor == null) '' else entry.currency,
      if (entry.amountMinor == null)
        ''
      else
        _amount(entry.amountMinor!, entry.currency, symbol: false),
      if (data.request.includeSensitive) ...[
        lookup[entry.vehicleId]?.registration ?? '',
        entry.details['documentNumber'] ?? '',
        entry.notes,
      ],
    ]);
  }
  return Uint8List.fromList(utf8.encode(output.toString()));
}

Future<Uint8List> _renderPdf(
  _ReportData data,
  ByteData manrope,
  ByteData supplemental,
) async {
  final font = pw.Font.ttf(manrope);
  final fallback = pw.Font.ttf(supplemental);
  const green = PdfColor.fromInt(0xff326b28);
  const muted = PdfColor.fromInt(0xff4c5c50);
  const border = PdfColor.fromInt(0xffdde5dc);
  final doc = pw.Document(
    title: 'OdoLoom ${data.request.type.label}',
    creator: 'OdoLoom',
  );
  final heading = pw.TextStyle(font: font, fontSize: 22, color: green);
  final secondary = pw.TextStyle(font: font, fontSize: 13, color: green);
  final copy = pw.TextStyle(
    font: font,
    fontSize: 10,
    color: muted,
    fontFallback: [fallback],
  );
  final amountCells = [
    for (final total in data.summary.totals.entries)
      '${total.key} ${_amount(total.value, total.key)}',
  ];
  String clip(String value) =>
      value.length > 112 ? '${value.substring(0, 112)}…' : value;

  doc.addPage(
    pw.MultiPage(
      maxPages: 400,
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.fromLTRB(38, 32, 38, 32),
      theme: pw.ThemeData.withFont(
        base: font,
        bold: font,
        fontFallback: [fallback],
      ),
      header: (context) => pw.Container(
        padding: const pw.EdgeInsets.only(bottom: 12),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              'odoloom.',
              style: pw.TextStyle(font: font, fontSize: 17, color: green),
            ),
            pw.Text('Every mile. Every detail.', style: copy),
          ],
        ),
      ),
      footer: (context) => pw.Container(
        padding: const pw.EdgeInsets.only(top: 8),
        decoration: const pw.BoxDecoration(
          border: pw.Border(top: pw.BorderSide(color: border)),
        ),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text('Generated ${data.date(data.generated)}', style: copy),
            pw.Text(
              '${context.pageNumber} / ${context.pagesCount}',
              style: copy,
            ),
          ],
        ),
      ),
      build: (_) => [
        pw.Text(data.request.type.label, style: heading),
        pw.SizedBox(height: 4),
        pw.Text(
          '${data.date(data.request.start)} – ${data.date(data.request.end)}',
          style: copy,
        ),
        pw.SizedBox(height: 12),
        for (final vehicle in data.vehicles.take(12))
          pw.Text(
            [
              if (data.request.includeSensitive) clip(vehicle.name),
              clip(data.publicVehicleName(vehicle)),
              if (vehicle.year != null) '${vehicle.year}',
              if (data.request.includeSensitive &&
                  vehicle.registration.isNotEmpty)
                clip(vehicle.registration),
            ].join(' · '),
            style: copy,
          ),
        if (data.vehicles.length > 12)
          pw.Text('${data.vehicles.length} vehicles in report', style: copy),
        if (data.request.type == ReportType.resale) ...[
          pw.SizedBox(height: 10),
          pw.Text(
            'This report contains owner-entered records. It has no independent verification.',
            style: copy,
          ),
        ],
        pw.SizedBox(height: 18),
        pw.Text('Summary', style: secondary),
        pw.SizedBox(height: 4),
        pw.Text('${data.entries.length} records', style: copy),
        if (amountCells.isNotEmpty)
          pw.Text('Expenses · ${amountCells.join('  |  ')}', style: copy),
        if (data.summary.distance case final value?)
          pw.Text('Distance · ${data.distance(value)}', style: copy),
        if (data.summary.fuelEfficiency case final value?)
          pw.Text(
            'Fuel efficiency · ${value.toStringAsFixed(2)} ${data.summary.fuelEfficiencyUnit ?? 'km/L'}',
            style: copy,
          ),
        if (data.summary.energyEfficiency case final value?)
          pw.Text(
            'Energy efficiency · ${value.toStringAsFixed(2)} km/kWh',
            style: copy,
          ),
        if (data.summary.serviceCount > 0)
          pw.Text('Service visits · ${data.summary.serviceCount}', style: copy),
        if (data.summary.categoryTotals.isNotEmpty &&
            data.request.includeSensitive) ...[
          pw.SizedBox(height: 14),
          pw.Text('By expense category', style: secondary),
          for (final item in data.summary.categoryTotals.take(12))
            pw.Text(
              '${clip(item.label)} · ${item.currency} ${_amount(item.amountMinor, item.currency)}',
              style: copy,
            ),
        ],
        pw.SizedBox(height: 18),
        if (data.entries.isNotEmpty)
          pw.TableHelper.fromTextArray(
            headers: const [
              'Date',
              'Vehicle / activity',
              'Odometer',
              'Quantity',
              'Amount',
            ],
            border: const pw.TableBorder(
              horizontalInside: pw.BorderSide(color: border, width: 0.4),
            ),
            headerDecoration: const pw.BoxDecoration(color: green),
            headerStyle: pw.TextStyle(
              font: font,
              color: PdfColors.white,
              fontSize: 9,
            ),
            cellStyle: copy,
            cellPadding: const pw.EdgeInsets.symmetric(
              vertical: 6,
              horizontal: 5,
            ),
            columnWidths: const {1: pw.FlexColumnWidth(2.3)},
            data: [
              for (final entry in data.entries)
                [
                  data.date(entry.date),
                  clip(
                    [
                      data.vehicleName(entry.vehicleId),
                      data.title(entry),
                      if (data.request.includeSensitive &&
                          (entry.details['documentNumber']?.isNotEmpty ??
                              false))
                        entry.details['documentNumber']!,
                    ].join(' · '),
                  ),
                  if (entry.odometer == null)
                    ''
                  else
                    data.distance(entry.odometer!),
                  data.quantity(entry),
                  if (entry.amountMinor == null)
                    ''
                  else
                    '${entry.currency} ${_amount(entry.amountMinor!, entry.currency)}',
                ],
            ],
          )
        else
          pw.Text('No matching records in this date range.', style: copy),
      ],
    ),
  );
  return doc.save();
}
