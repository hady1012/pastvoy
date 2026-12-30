import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import '../../my_data/my_data.dart';
import 'tool_page.dart';

/// Copies the user's data as text and restores it from such text.
class BackupScreen extends StatefulWidget {
  const BackupScreen({required this.data, super.key});

  final MyData data;

  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  final _backup = TextEditingController();

  @override
  void dispose() {
    _backup.dispose();
    super.dispose();
  }

  void _show(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  /// Puts the backup text on the clipboard.
  Future<void> _copy() async {
    final strings = AppLocalizations.of(context);
    try {
      final backup = await widget.data.createBackup();
      await Clipboard.setData(ClipboardData(text: backup));
      if (mounted) _show(strings.backupCopied);
    } on Exception {
      if (mounted) _show(strings.visitedSaveFailed);
    }
  }

  /// Restores the pasted text after the user has confirmed, because the
  /// current data is replaced.
  Future<void> _restore() async {
    final strings = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        content: Text(strings.backupConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
          ),
          FilledButton(
            key: const Key('backup-confirm'),
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(strings.backupRestore),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final restored = await widget.data.restoreBackup(_backup.text.trim());
    if (!mounted) return;
    if (restored) _backup.clear();
    _show(restored ? strings.backupRestored : strings.backupInvalid);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return ToolPage(
      title: strings.backupTitle,
      children: [
        Text(strings.backupBody),
        const SizedBox(height: 16),
        FilledButton.icon(
          key: const Key('backup-copy'),
          onPressed: _copy,
          icon: const Icon(Icons.copy_rounded),
          label: Text(strings.backupCopy),
        ),
        const SizedBox(height: 28),
        TextField(
          key: const Key('backup-input'),
          controller: _backup,
          minLines: 3,
          maxLines: 6,
          decoration: InputDecoration(labelText: strings.backupPaste),
        ),
        const SizedBox(height: 12),
        ListenableBuilder(
          listenable: _backup,
          builder: (context, _) => OutlinedButton.icon(
            key: const Key('backup-restore'),
            onPressed: _backup.text.trim().isEmpty ? null : _restore,
            icon: const Icon(Icons.restore_rounded),
            label: Text(strings.backupRestore),
          ),
        ),
      ],
    );
  }
}
