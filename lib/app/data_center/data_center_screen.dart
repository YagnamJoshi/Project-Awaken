import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/data_providers.dart';
import '../../core/security/encryption_service.dart';

class DataCenterScreen extends ConsumerStatefulWidget {
  const DataCenterScreen({super.key});

  @override
  ConsumerState<DataCenterScreen> createState() => _DataCenterScreenState();
}

class _DataCenterScreenState extends ConsumerState<DataCenterScreen> {
  bool _busy = false;

  void _message(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<String?> _password({required bool creating}) {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => BackupPasswordDialog(creating: creating),
    );
  }

  Future<void> _createBackup() async {
    if (_busy) return;

    final password = await _password(creating: true);

    if (password == null || !mounted) return;

    setState(() => _busy = true);

    try {
      final service = ref.read(backupServiceProvider);

      final bytes = await service.createBackup(password);

      if (!mounted) return;

      final date = DateTime.now().toIso8601String().replaceAll(':', '-');

      final location = await FilePicker.saveFile(
        fileName: 'awaken-$date.awakenbackup',
        bytes: bytes,
      );

      if (location != null) {
        _message('Encrypted journal backup saved.');
      }
    } catch (_) {
      _message('Backup failed. Check available storage and backup size.');
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _restoreBackup() async {
    if (_busy) return;

    setState(() => _busy = true);

    try {
      final picked = await FilePicker.pickFile();

      if (picked == null || !mounted) return;

      final path = picked.path;

      if (path == null) {
        _message('Could not access the selected file.');
        return;
      }

      final file = File(path);

      if (await file.length() > EncryptionService.maxEnvelopeBytes) {
        _message('Selected backup exceeds the size limit.');
        return;
      }

      final bytes = await file.readAsBytes();

      if (!mounted) return;

      final password = await _password(creating: false);

      if (password == null || !mounted) return;

      final service = ref.read(backupServiceProvider);

      final preview = await service.inspectBackup(bytes, password);

      if (!mounted) return;

      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Restore journal backup?'),
          content: Text(
            'Records: ${preview.recordCount}\n'
            'Revisions: ${preview.revisionCount}\n'
            'Created: ${preview.createdAtUtc.toLocal()}\n\n'
            'Existing records will not be erased. '
            'Identical revisions will be skipped. '
            'Conflicting revisions will be preserved.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Restore'),
            ),
          ],
        ),
      );

      if (confirmed != true || !mounted) return;

      final imported = await service.restore(preview);

      if (!mounted) return;

      ref.invalidate(databaseDiagnosticsProvider);

      _message('$imported new revisions imported.');
    } catch (_) {
      _message(
        'Restore failed. The password may be incorrect, '
        'or the backup may be damaged or incompatible.',
      );
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final diagnostics = ref.watch(databaseDiagnosticsProvider);

    final identity = ref.watch(deviceIdentityProvider);

    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Data Centre'),
          actions: [
            IconButton(
              tooltip: 'Refresh diagnostics',
              onPressed: _busy
                  ? null
                  : () {
                      ref.invalidate(databaseDiagnosticsProvider);
                      ref.invalidate(deviceIdentityProvider);
                    },
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Your data. Your control.',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            const Text(
              'Manage local storage and protect your '
              'application records.',
            ),
            const SizedBox(height: 20),

            if (_busy) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 16),
            ],

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: identity.when(
                  data: (device) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.fingerprint_rounded, size: 32),
                      const SizedBox(height: 10),
                      Text('This device', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(device.displayName),
                      const SizedBox(height: 8),
                      SelectableText(device.id),
                    ],
                  ),
                  loading: () => const LinearProgressIndicator(),
                  error: (_, _) => const Text(
                    'Could not initialize device identity. '
                    'Refresh to retry.',
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: diagnostics.when(
                  data: (data) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            data['integrity'] == 'ok'
                                ? Icons.check_circle_outline
                                : Icons.error_outline,
                            color: data['integrity'] == 'ok'
                                ? Colors.green
                                : theme.colorScheme.error,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Local database',
                              style: theme.textTheme.titleLarge,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('Integrity: ${data['integrity']}'),
                      Text('Schema: ${data['schemaVersion']}'),
                      Text(
                        'Journal revisions: '
                        '${data['journalEntries']}',
                      ),
                      Text(
                        'Conflicting records: '
                        '${data['conflicts']}',
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'SQLite is not application-level '
                        'encrypted in this build.',
                      ),
                    ],
                  ),
                  loading: () => const LinearProgressIndicator(),
                  error: (_, _) => const Text(
                    'Database diagnostics failed. '
                    'Refresh to retry.',
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.enhanced_encryption_outlined, size: 32),
                    const SizedBox(height: 10),
                    Text(
                      'Encrypted journal backup',
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Protect revision history with a '
                      'personal backup password. This format '
                      'does not yet include attachments or '
                      'complete application settings.',
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilledButton.icon(
                          onPressed: _busy ? null : _createBackup,
                          icon: const Icon(Icons.save_alt_rounded),
                          label: const Text('Create backup'),
                        ),
                        OutlinedButton.icon(
                          onPressed: _busy ? null : _restoreBackup,
                          icon: const Icon(Icons.restore_rounded),
                          label: const Text('Restore backup'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Card(
              child: ListTile(
                leading: Icon(Icons.sync_rounded),
                title: Text('Device synchronization'),
                subtitle: Text(
                  'Secure pairing and live LAN transport '
                  'have not been enabled yet.',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BackupPasswordDialog extends StatefulWidget {
  const BackupPasswordDialog({super.key, required this.creating});

  final bool creating;

  @override
  State<BackupPasswordDialog> createState() => _BackupPasswordDialogState();
}

class _BackupPasswordDialogState extends State<BackupPasswordDialog> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _form = GlobalKey<FormState>();

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;

    Navigator.pop(context, _password.text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.creating ? 'Protect your backup' : 'Unlock your backup',
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.creating) ...[
                const Text(
                  'Choose a strong, unique passphrase. '
                  'AWAKEN cannot recover a forgotten '
                  'backup password.',
                ),
                const SizedBox(height: 16),
              ],
              TextFormField(
                controller: _password,
                obscureText: true,
                autocorrect: false,
                enableSuggestions: false,
                decoration: const InputDecoration(labelText: 'Backup password'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter your password';
                  }

                  if (widget.creating && value.length < 12) {
                    return 'Use at least 12 characters';
                  }

                  if (value.length > 1024) {
                    return 'Password is too long';
                  }

                  return null;
                },
              ),
              if (widget.creating) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _confirm,
                  obscureText: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  decoration: const InputDecoration(
                    labelText: 'Confirm password',
                  ),
                  validator: (value) {
                    return value == _password.text
                        ? null
                        : 'Passwords do not match';
                  },
                ),
              ],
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
          onPressed: _submit,
          child: Text(widget.creating ? 'Continue' : 'Unlock'),
        ),
      ],
    );
  }
}
