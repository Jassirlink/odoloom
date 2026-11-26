import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/services/backup_service.dart';

class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key, required this.service});

  final BackupService service;

  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  bool _protect = true;
  bool _busy = false;

  Future<void> _run(Future<void> Function() operation) async {
    setState(() => _busy = true);
    try {
      await operation();
    } on FormatException catch (error) {
      _message(error.message);
    } catch (_) {
      _message(
        'The backup operation failed. Check your available storage and try again.',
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

  Future<void> _save() => _run(() async {
    final password = _protect ? await _askPassword(creating: true) : null;
    if (_protect && password == null) return;
    final result = await widget.service.save(password: password);
    if (result.saved) {
      _message(
        result.missingFiles == 0
            ? 'Backup saved.'
            : 'Backup saved. ${result.missingFiles} missing attachments were skipped.',
      );
    }
  });

  Future<void> _restore() => _run(() async {
    final input = await widget.service.choose();
    if (input == null || !mounted) return;
    final password = input.encrypted
        ? await _askPassword(creating: false)
        : null;
    if (input.encrypted && password == null) return;
    final backup = await widget.service.prepare(input, password: password);
    try {
      if (!mounted) return;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Replace garage data?'),
          content: SingleChildScrollView(
            child: ListBody(
              children: [
                Text(input.name),
                const SizedBox(height: 8),
                Text(
                  DateFormat.yMMMd().add_jm().format(
                    backup.createdAt.toLocal(),
                  ),
                ),
                Text(
                  '${backup.rowCount} database rows · ${backup.fileCount} attachments',
                ),
                Text(
                  'OdoLoom ${backup.appVersion} · schema ${backup.schemaVersion}',
                ),
                if (backup.missingFiles > 0)
                  Text(
                    '${backup.missingFiles} attachments were missing when this backup was created.',
                  ),
                const SizedBox(height: 16),
                const Text(
                  'Restoring replaces your current garage, history and preferences. Export your current garage first if you need to keep a copy.',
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
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Replace and restore'),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
      final restoredPreferences = await widget.service.restore(backup);
      _message(
        restoredPreferences
            ? 'Garage restored.'
            : 'Garage restored. Some preferences could not be updated.',
      );
    } finally {
      await backup.dispose();
    }
  });

  Future<String?> _askPassword({required bool creating}) => showDialog<String>(
    context: context,
    builder: (context) => _PasswordDialog(creating: creating),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lastBackup = widget.service.lastBackup;
    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        appBar: AppBar(title: const Text('Backup and restore')),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            Icon(
              Icons.inventory_2_outlined,
              color: theme.colorScheme.primary,
              size: 44,
            ),
            const SizedBox(height: 16),
            Text(
              'Keep a copy of your garage',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'A backup contains vehicle records, documents, receipts and preferences. Store it somewhere you can reach if you change or lose this device.',
            ),
            const SizedBox(height: 24),
            Text(
              lastBackup == null
                  ? 'No backup exported yet'
                  : 'Last exported ${DateFormat.yMMMd().add_jm().format(lastBackup.toLocal())}',
            ),
            const Divider(height: 32),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('Password-protect backup'),
              subtitle: const Text(
                'Keep the password safe. OdoLoom cannot recover it.',
              ),
              value: _protect,
              onChanged: _busy
                  ? null
                  : (value) => setState(() => _protect = value),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _busy ? null : _save,
              icon: const Icon(Icons.save_alt_rounded),
              label: const Text('Export backup'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _busy ? null : _restore,
              icon: const Icon(Icons.restore_rounded),
              label: const Text('Import and restore'),
            ),
            if (_busy) ...[
              const SizedBox(height: 20),
              const LinearProgressIndicator(
                semanticsLabel: 'Processing backup',
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PasswordDialog extends StatefulWidget {
  const _PasswordDialog({required this.creating});

  final bool creating;

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> {
  final _form = GlobalKey<FormState>();
  final _password = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.creating ? 'Choose a backup password' : 'Unlock backup'),
    content: Form(
      key: _form,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _password,
              obscureText: true,
              autofocus: true,
              enableSuggestions: false,
              autocorrect: false,
              decoration: const InputDecoration(labelText: 'Password'),
              validator: (value) {
                final length = value?.length ?? 0;
                if (length == 0) return 'Enter a password';
                if ((widget.creating && length < 8) || length > 256) {
                  return 'Use 8 to 256 characters';
                }
                return null;
              },
            ),
            if (widget.creating)
              TextFormField(
                obscureText: true,
                enableSuggestions: false,
                autocorrect: false,
                decoration: const InputDecoration(
                  labelText: 'Confirm password',
                ),
                validator: (value) =>
                    value == _password.text ? null : 'Passwords must match',
              ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () {
          if (_form.currentState!.validate()) {
            Navigator.pop(context, _password.text);
          }
        },
        child: Text(widget.creating ? 'Continue' : 'Preview backup'),
      ),
    ],
  );
}
