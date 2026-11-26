import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/domain/garage_repository.dart';
import '../../core/services/preferences.dart';
import '../../core/services/report_service.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({
    super.key,
    required this.repository,
    required this.preferences,
    this.vehicleId,
  });

  final GarageRepository repository;
  final Preferences preferences;
  final String? vehicleId;

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  late final _service = ReportService(widget.repository, widget.preferences);
  late final _vehicles = widget.repository.watchVehicles(includeArchived: true);
  late String? _vehicleId = widget.vehicleId;
  late DateTimeRange _range = _defaultRange();
  ReportType _type = ReportType.expenses;
  bool _sensitive = false;
  bool _busy = false;

  DateTimeRange _defaultRange({bool annual = false}) {
    final now = DateUtils.dateOnly(DateTime.now());
    return DateTimeRange(
      start: DateTime(now.year, annual ? 1 : now.month),
      end: now,
    );
  }

  Future<void> _pickRange() async {
    final result = await showDateRangePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(const Duration(days: 366)),
      initialDateRange: _range,
    );
    if (result != null && mounted) setState(() => _range = result);
  }

  Future<void> _generate({required bool csv}) async {
    if (_type == ReportType.resale && _vehicleId == null) {
      _message('Select a vehicle for its resale history.');
      return;
    }
    setState(() => _busy = true);
    final request = ReportRequest(
      type: _type,
      start: _range.start,
      end: _range.end,
      vehicleId: _vehicleId,
      includeSensitive: _sensitive,
    );
    final fileName =
        'OdoLoom-${_type.name}-${DateFormat('yyyyMMdd').format(_range.end)}';
    try {
      if (csv) {
        final bytes = await _service.csv(request);
        if (!mounted) return;
        final saved = await _saveFile(bytes, '$fileName.csv');
        if (saved) _message('CSV saved.');
      } else {
        final bytes = await _service.pdf(request);
        if (!mounted) return;
        await Navigator.of(context).push<void>(
          MaterialPageRoute(
            builder: (_) =>
                _PdfPreviewScreen(bytes: bytes, fileName: '$fileName.pdf'),
          ),
        );
      }
    } on FormatException catch (error) {
      _message(error.message);
    } catch (_) {
      _message(
        'Could not generate the report. Check your available storage and try again.',
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _message(String text) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat(widget.preferences.datePattern);
    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        appBar: AppBar(title: const Text('Reports')),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 64),
          children: [
            DropdownButtonFormField<ReportType>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Report type'),
              isExpanded: true,
              items: [
                for (final type in ReportType.values)
                  DropdownMenuItem(value: type, child: Text(type.label)),
              ],
              onChanged: _busy
                  ? null
                  : (value) {
                      if (value == null) return;
                      setState(() {
                        if (value == ReportType.ownership) {
                          _range = _defaultRange(annual: true);
                        }
                        _type = value;
                      });
                    },
            ),
            const SizedBox(height: 16),
            StreamBuilder<List<Vehicle>>(
              stream: _vehicles,
              builder: (context, snapshot) {
                final vehicles = snapshot.data ?? const [];
                final active =
                    vehicles.any((vehicle) => vehicle.id == _vehicleId)
                    ? _vehicleId
                    : null;
                return DropdownButtonFormField<String?>(
                  key: ValueKey(active),
                  initialValue: active,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Vehicle'),
                  items: [
                    const DropdownMenuItem(
                      value: null,
                      child: Text('All vehicles'),
                    ),
                    for (final vehicle in vehicles)
                      DropdownMenuItem(
                        value: vehicle.id,
                        child: Text(
                          vehicle.name,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: _busy
                      ? null
                      : (value) => setState(() => _vehicleId = value),
                );
              },
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.date_range_outlined),
              title: const Text('Date range'),
              subtitle: Text(
                '${formatter.format(_range.start)} – ${formatter.format(_range.end)}',
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: _busy ? null : _pickRange,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('Include private fields'),
              subtitle: const Text(
                'Vehicle nicknames, registrations, document numbers, descriptions and notes.',
              ),
              value: _sensitive,
              onChanged: _busy
                  ? null
                  : (value) => setState(() => _sensitive = value),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _busy ? null : () => _generate(csv: false),
              icon: const Icon(Icons.picture_as_pdf_outlined),
              label: const Text('Preview PDF'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _busy ? null : () => _generate(csv: true),
              icon: const Icon(Icons.table_view_outlined),
              label: const Text('Export CSV'),
            ),
            if (_busy) ...[
              const SizedBox(height: 16),
              const LinearProgressIndicator(
                semanticsLabel: 'Generating report',
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Future<bool> _saveFile(Uint8List bytes, String fileName) async {
  final path = await FilePicker.platform.saveFile(
    fileName: fileName,
    bytes: bytes,
  );
  if (path == null) return false;
  if (!Platform.isAndroid && !Platform.isIOS) {
    await File(path).writeAsBytes(bytes, flush: true);
  }
  return true;
}

class _PdfPreviewScreen extends StatelessWidget {
  const _PdfPreviewScreen({required this.bytes, required this.fileName});

  final Uint8List bytes;
  final String fileName;

  Future<void> _export(BuildContext context, {required bool share}) async {
    try {
      if (share) {
        final box = context.findRenderObject() as RenderBox?;
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile.fromData(bytes, mimeType: 'application/pdf')],
            fileNameOverrides: [fileName],
            sharePositionOrigin: box == null
                ? null
                : box.localToGlobal(Offset.zero) & box.size,
          ),
        );
      } else if (await _saveFile(bytes, fileName) && context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('PDF saved.')));
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not export the PDF.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('PDF preview'),
      actions: [
        IconButton(
          tooltip: 'Save PDF',
          icon: const Icon(Icons.save_alt_rounded),
          onPressed: () => _export(context, share: false),
        ),
        Builder(
          builder: (context) => IconButton(
            tooltip: 'Share PDF',
            icon: const Icon(Icons.share_outlined),
            onPressed: () => _export(context, share: true),
          ),
        ),
      ],
    ),
    body: PdfPreview(
      build: (_) async => bytes,
      canChangeOrientation: false,
      canChangePageFormat: false,
      allowPrinting: false,
      allowSharing: false,
      canDebug: false,
      useActions: false,
    ),
  );
}
