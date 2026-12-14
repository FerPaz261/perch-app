import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../../core/sync/device_reset.dart';

/// Guest mode's equivalent of sign-out: there's no server account to sign
/// out of, so this clears every local row and drops the device back to the
/// welcome screen. Same severity tier as [confirmDeleteMyAccount] — guest
/// mode has no server copy at all, so this is the only chance to keep the
/// data — hence the same type-to-confirm gate.
Future<void> confirmClearDevice(BuildContext context) async {
  final exportFirst = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => const _ClearDeviceDialog(),
  );
  if (exportFirst == null || !context.mounted) return; // Cancelled.

  final messenger = ScaffoldMessenger.of(context);
  await resetLocalDevice(context, exportFirst: exportFirst);
  messenger.showSnackBar(
    const SnackBar(content: Text(AppStrings.clearDeviceDone)),
  );
}

class _ClearDeviceDialog extends StatefulWidget {
  const _ClearDeviceDialog();

  @override
  State<_ClearDeviceDialog> createState() => _ClearDeviceDialogState();
}

class _ClearDeviceDialogState extends State<_ClearDeviceDialog> {
  static const _confirmWord = 'DELETE';

  final _controller = TextEditingController();
  bool _matches = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    final matches = value.trim() == _confirmWord;
    if (matches != _matches) setState(() => _matches = matches);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AlertDialog(
      title: const Text(AppStrings.clearDeviceTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(AppStrings.clearDeviceMessage),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            onChanged: _onChanged,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: AppStrings.clearDeviceConfirmLabel,
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(AppStrings.cancel),
        ),
        OutlinedButton(
          onPressed: _matches ? () => Navigator.of(context).pop(false) : null,
          style: OutlinedButton.styleFrom(foregroundColor: colors.error),
          child: const Text(AppStrings.clearDeviceSkipExport),
        ),
        FilledButton(
          onPressed: _matches ? () => Navigator.of(context).pop(true) : null,
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),
          child: const Text(AppStrings.clearDeviceExportFirst),
        ),
      ],
    );
  }
}
