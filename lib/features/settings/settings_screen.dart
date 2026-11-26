import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/domain/garage_repository.dart';
import '../../core/localization/generated/app_localizations.dart';
import '../../core/services/attachment_store.dart';
import '../../core/services/backup_service.dart';
import '../../core/services/notification_scheduler.dart';
import '../../core/services/preferences.dart';
import '../backup/backup_screen.dart';
import '../reports/reports_screen.dart';
import 'app_lock_gate.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.repository,
    required this.preferences,
    required this.attachments,
    required this.notifications,
    required this.backup,
  });

  final GarageRepository repository;
  final Preferences preferences;
  final AttachmentStore attachments;
  final NotificationScheduler notifications;
  final BackupService backup;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late Future<int> _storage = widget.attachments.storageBytes();
  late Future<NotificationPermission> _permission = widget.notifications
      .permission();
  bool _working = false;
  Preferences get _prefs => widget.preferences;

  Future<void> _run(Future<void> Function() operation) async {
    if (_working) return;
    setState(() => _working = true);
    try {
      await operation();
    } on FormatException catch (error) {
      _message(error.message);
    } catch (_) {
      _message('Could not complete the operation. Try again.');
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  void _message(String text) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
    }
  }

  Future<void> _choose(
    String title,
    String key,
    String selected,
    Map<String, String> options,
  ) async {
    final value = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (context) => SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(title, style: Theme.of(context).textTheme.titleLarge),
            ),
            for (final option in options.entries)
              ListTile(
                title: Text(option.value),
                trailing: option.key == selected
                    ? const Icon(Icons.check_rounded)
                    : null,
                selected: option.key == selected,
                onTap: () => Navigator.pop(context, option.key),
              ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
    if (value != null && mounted) {
      await _run(
        () => _prefs.set(key, key == 'lockTimeout' ? int.parse(value) : value),
      );
    }
  }

  Future<void> _editOffsets() async {
    final values = _prefs.reminderOffsets.toSet();
    final result = await showDialog<List<String>>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, update) => AlertDialog(
          title: const Text('Default notification offsets'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final offset in Preferences.notificationOffsetOptions)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: values.contains(offset),
                    title: Text(
                      offset == 0
                          ? 'On the due date'
                          : '$offset ${offset == 1 ? 'day' : 'days'} before',
                    ),
                    onChanged: (selected) => update(() {
                      if (selected == true) {
                        values.add(offset);
                      } else {
                        values.remove(offset);
                      }
                    }),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(
                context,
                values.map((value) => '$value').toList(),
              ),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (result != null && mounted) {
      await _run(() => _prefs.set('reminderOffsets', result));
    }
  }

  Future<void> _toggleLock(bool enabled) => _run(() async {
    final confirmed = await DeviceLock().confirm(
      enabled ? 'Set up OdoLoom app lock' : 'Turn off OdoLoom app lock',
    );
    if (confirmed) await _prefs.set('appLockEnabled', enabled);
  });

  Future<void> _requestPermission() => _run(() async {
    final permission = await widget.notifications.requestPermission();
    if (!mounted) return;
    setState(() => _permission = Future.value(permission));
    if (permission == NotificationPermission.disabled) {
      _message('Enable OdoLoom notifications in Android or iOS settings.');
    }
    if (permission == NotificationPermission.unavailable) {
      _message('Notifications are unavailable on this device.');
    }
  });

  Future<void> _clearData() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const _DeleteDataDialog(),
    );
    if (confirmed != true || !mounted) return;
    await _run(() async {
      if (_prefs.appLockEnabled &&
          !await DeviceLock().confirm('Confirm deletion of OdoLoom data')) {
        return;
      }
      await widget.backup.clearData();
      if (mounted) setState(() => _storage = widget.attachments.storageBytes());
      _message('Garage data deleted.');
    });
  }

  Future<void> _clearCache() => _run(() async {
    if (Platform.isAndroid || Platform.isIOS) {
      await FilePicker.platform.clearTemporaryFiles();
    }
    _message('Temporary picker files cleared.');
  });

  Future<void> _backups() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => BackupScreen(service: widget.backup)),
    );
    if (mounted) setState(() => _storage = widget.attachments.storageBytes());
  }

  void _reports() => Navigator.of(context).push<void>(
    MaterialPageRoute(
      builder: (_) =>
          ReportsScreen(repository: widget.repository, preferences: _prefs),
    ),
  );

  String _notificationLabel(NotificationPermission? value) => switch (value) {
    NotificationPermission.enabled => 'Allowed by device',
    NotificationPermission.disabled => 'Blocked by device',
    NotificationPermission.unavailable => 'Unavailable on this device',
    null => 'Checking permission…',
  };

  Widget _option({
    required IconData icon,
    required String title,
    required String name,
    required String selected,
    required Map<String, String> options,
  }) => ListTile(
    leading: Icon(icon),
    title: Text(title),
    subtitle: Text(options[selected] ?? selected),
    trailing: const Icon(Icons.chevron_right_rounded),
    onTap: _working ? null : () => _choose(title, name, selected, options),
  );

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: _prefs,
      builder: (context, _) => PopScope(
        canPop: !_working,
        child: Scaffold(
          appBar: AppBar(title: Text(strings.settings)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 96),
            children: [
              if (_working) const LinearProgressIndicator(),
              const _Section('Appearance'),
              _option(
                icon: Icons.dark_mode_outlined,
                title: 'Theme',
                name: 'themeMode',
                selected: _prefs.themeMode.name,
                options: const {
                  'system': 'System',
                  'light': 'Light',
                  'dark': 'Dark',
                },
              ),
              SwitchListTile.adaptive(
                secondary: const Icon(Icons.animation_rounded),
                title: const Text('Reduce motion'),
                value: _prefs.reducedMotion,
                onChanged: _working
                    ? null
                    : (value) => _run(() => _prefs.set('reducedMotion', value)),
              ),
              const _Section('Regional preferences'),
              _option(
                icon: Icons.language_outlined,
                title: 'Language',
                name: 'locale',
                selected: _prefs.locale.languageCode,
                options: const {'en': 'English', 'ml': 'മലയാളം'},
              ),
              _option(
                icon: Icons.payments_outlined,
                title: 'Default currency for new records',
                name: 'currency',
                selected: _prefs.currency,
                options: {
                  for (final currency in Preferences.currencies)
                    currency: currency,
                },
              ),
              _option(
                icon: Icons.route_outlined,
                title: 'Distance',
                name: 'distanceUnit',
                selected: _prefs.distanceUnit,
                options: const {'km': 'Kilometres', 'mi': 'Miles'},
              ),
              _option(
                icon: Icons.local_gas_station_outlined,
                title: 'Fuel volume',
                name: 'fuelUnit',
                selected: _prefs.fuelUnit,
                options: const {'L': 'Litres', 'US gal': 'US gallons'},
              ),
              _option(
                icon: Icons.speed_rounded,
                title: 'Fuel efficiency',
                name: 'efficiencyUnit',
                selected: _prefs.efficiencyUnit,
                options: const {
                  'km/L': 'km/L',
                  'L/100 km': 'L/100 km',
                  'mpg (US)': 'mpg (US)',
                },
              ),
              _option(
                icon: Icons.calendar_month_outlined,
                title: 'Date format',
                name: 'datePattern',
                selected: _prefs.datePattern,
                options: {
                  for (final pattern in [
                    'dd MMM yyyy',
                    'dd/MM/yyyy',
                    'MM/dd/yyyy',
                    'yyyy-MM-dd',
                  ])
                    pattern: DateFormat(pattern).format(DateTime(2026, 11, 25)),
                },
              ),
              const _Section('Security'),
              SwitchListTile.adaptive(
                secondary: const Icon(Icons.fingerprint_rounded),
                title: const Text('App lock'),
                subtitle: const Text(
                  'Unlock with biometrics or device credentials.',
                ),
                value: _prefs.appLockEnabled,
                onChanged: _working ? null : _toggleLock,
              ),
              if (_prefs.appLockEnabled)
                _option(
                  icon: Icons.timer_outlined,
                  title: 'Lock after leaving the app',
                  name: 'lockTimeout',
                  selected: '${_prefs.lockTimeout.inMinutes}',
                  options: const {
                    '0': 'Immediately',
                    '1': '1 minute',
                    '5': '5 minutes',
                    '15': '15 minutes',
                  },
                ),
              const _Section('Notifications'),
              SwitchListTile.adaptive(
                secondary: const Icon(Icons.notifications_outlined),
                title: const Text('Reminder notifications'),
                subtitle: const Text(
                  'Delivery depends on device permissions and background settings.',
                ),
                value: _prefs.remindersEnabled,
                onChanged: _working
                    ? null
                    : (value) =>
                          _run(() => _prefs.set('remindersEnabled', value)),
              ),
              FutureBuilder<NotificationPermission>(
                future: _permission,
                builder: (context, snapshot) => ListTile(
                  leading: const Icon(Icons.notifications_active_outlined),
                  title: const Text('Device permission'),
                  subtitle: Text(_notificationLabel(snapshot.data)),
                  onTap:
                      _working ||
                          snapshot.data == NotificationPermission.enabled
                      ? null
                      : _requestPermission,
                ),
              ),
              ListTile(
                leading: const Icon(Icons.alarm_outlined),
                title: const Text('Default notification offsets'),
                subtitle: Text(
                  _prefs.reminderOffsets.isEmpty
                      ? 'No default offsets'
                      : '${_prefs.reminderOffsets.join(', ')} days before',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: _working ? null : _editOffsets,
              ),
              const _Section('Data management'),
              ListTile(
                leading: const Icon(Icons.cloud_off_outlined),
                title: const Text('Backup and restore'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: _working ? null : _backups,
              ),
              ListTile(
                leading: const Icon(Icons.file_download_outlined),
                title: const Text('Export reports'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: _working ? null : _reports,
              ),
              FutureBuilder<int>(
                future: _storage,
                builder: (context, snapshot) => ListTile(
                  leading: const Icon(Icons.storage_outlined),
                  title: const Text('Attachment storage'),
                  subtitle: Text(
                    snapshot.hasError
                        ? 'Storage usage unavailable'
                        : snapshot.hasData
                        ? '${(snapshot.data! / 1048576).toStringAsFixed(2)} MB'
                        : 'Calculating…',
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.cleaning_services_outlined),
                title: const Text('Clear temporary files'),
                onTap: _working ? null : _clearCache,
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded),
                title: const Text('Delete all garage data'),
                textColor: Theme.of(context).colorScheme.error,
                iconColor: Theme.of(context).colorScheme.error,
                onTap: _working ? null : _clearData,
              ),
              const _Section('About'),
              ListTile(
                leading: const Icon(Icons.info_outline_rounded),
                title: const Text('OdoLoom'),
                subtitle: Text('Version ${widget.backup.appVersion}'),
              ),
              ListTile(
                leading: const Icon(Icons.privacy_tip_outlined),
                title: const Text('Privacy and local storage'),
                onTap: () => _showInfo('Privacy and local storage', _privacy),
              ),
              ListTile(
                leading: const Icon(Icons.help_outline_rounded),
                title: const Text('Using OdoLoom'),
                onTap: () => _showInfo('Using OdoLoom', _help),
              ),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('Open-source licenses'),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: 'OdoLoom',
                  applicationVersion: widget.backup.appVersion,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showInfo(String title, String body) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: SingleChildScrollView(child: Text(body)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    ),
  );

  static const _privacy =
      'Garage records and files are stored on your device. OdoLoom requires no account, advertising, analytics, or cloud connection. App lock controls access through this app. The database and local attachments rely on device storage protections. Password-protected backup files are encrypted. You control where exported files go and who receives them. Uninstalling the app or losing the device can remove your garage unless you keep an external backup.';
  static const _help =
      'Add a vehicle to start. Use Quick add to log trips, fuel, charges, expenses or service. Full tank readings help OdoLoom calculate fuel efficiency across valid intervals. Open Insights to see costs and trends. Keep a backup outside the app to restore your garage on another device.';
}

class _Section extends StatelessWidget {
  const _Section(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
    child: Semantics(
      header: true,
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w800,
        ),
      ),
    ),
  );
}

class _DeleteDataDialog extends StatefulWidget {
  const _DeleteDataDialog();

  @override
  State<_DeleteDataDialog> createState() => _DeleteDataDialogState();
}

class _DeleteDataDialogState extends State<_DeleteDataDialog> {
  bool _confirmed = false;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Delete your garage?'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'This permanently removes all vehicles, history, documents, attachments and app preferences from this device. Type DELETE to continue.',
          ),
          const SizedBox(height: 16),
          TextField(
            autofocus: true,
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(labelText: 'Confirmation'),
            onChanged: (value) =>
                setState(() => _confirmed = value.trim() == 'DELETE'),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context, false),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: _confirmed ? () => Navigator.pop(context, true) : null,
        style: FilledButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.error,
          foregroundColor: Theme.of(context).colorScheme.onError,
        ),
        child: const Text('Delete garage'),
      ),
    ],
  );
}
