import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/sync/device_reset.dart';

/// Guest mode's equivalent of sign-out: there's no server account to sign
/// out of, so this clears every local row and drops the device back to the
/// welcome screen. Same severity tier as [confirmDeleteMyAccount] — guest
/// mode has no server copy at all, so this is the only chance to keep the
/// data — hence the same type-to-confirm gate.
Future<void> confirmClearDevice(BuildContext context) async {
  final l10n = context.l10n;
  final exportFirst = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => const _ClearDeviceDialog(),
  );
  if (exportFirst == null || !context.mounted) return; // Cancelled.

  final messenger = ScaffoldMessenger.of(context);
  await resetLocalDevice(context, exportFirst: exportFirst);
  messenger.showSnackBar(SnackBar(content: Text(l10n.clearDeviceDone)));
}

class _ClearDeviceDialog extends StatefulWidget {
  const _ClearDeviceDialog();

  @override
  State<_ClearDeviceDialog> createState() => _ClearDeviceDialogState();
}

class _ClearDeviceDialogState extends State<_ClearDeviceDialog> {
  final _controller = TextEditingController();
  bool _matches = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value, String confirmWord) {
    final matches = value.trim() == confirmWord;
    if (matches != _matches) setState(() => _matches = matches);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final confirmWord = l10n.deleteConfirmWord;
    return AlertDialog(
      title: Text(l10n.clearDeviceTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.clearDeviceMessage),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            onChanged: (v) => _onChanged(v, confirmWord),
            autofocus: true,
            decoration: InputDecoration(
              labelText: l10n.deleteConfirmLabel(confirmWord),
              border: const OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        OutlinedButton(
          onPressed: _matches ? () => Navigator.of(context).pop(false) : null,
          style: OutlinedButton.styleFrom(foregroundColor: colors.error),
          child: Text(l10n.clearDeviceSkipExport),
        ),
        FilledButton(
          onPressed: _matches ? () => Navigator.of(context).pop(true) : null,
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),
          child: Text(l10n.clearDeviceExportFirst),
        ),
      ],
    );
  }
}
