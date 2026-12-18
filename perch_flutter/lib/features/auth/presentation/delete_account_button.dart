import 'package:material_ui/material_ui.dart';

import '../../../core/errors/failures.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/sync/device_reset.dart';
import '../../../main.dart';

/// Confirms, then permanently deletes the signed-in user's own account —
/// server-side data and everything on this device. Lives in the auth
/// feature — the one place allowed to talk to the client directly.
///
/// A deliberate escalation past Perch's usual delete-confirm shape (a plain
/// two-choice `AlertDialog`, e.g. deleting a bank account in
/// `account_form_screen.dart`): this is the single most severe action in
/// the app — it deletes the login itself, not one item — so it earns a
/// type-to-confirm gate. Reach for the plain two-button dialog for
/// everything less than this.
Future<void> confirmDeleteMyAccount(BuildContext context) async {
  final l10n = context.l10n;
  final exportFirst = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => const _DeleteMyAccountDialog(),
  );
  if (exportFirst == null || !context.mounted) return; // Cancelled.

  final messenger = ScaffoldMessenger.of(context);
  try {
    await client.settings.deleteMyAccount();
  } catch (e) {
    final failure = e is Failure ? e : failureFrom(e);
    messenger.showSnackBar(SnackBar(content: Text(failure.localize(l10n))));
    return;
  }
  if (!context.mounted) return;
  await resetLocalDevice(context, exportFirst: exportFirst);
  messenger.showSnackBar(SnackBar(content: Text(l10n.deleteMyAccountDone)));
}

/// Type-to-confirm gate: both destructive actions stay disabled until the
/// user types the literal word DELETE, matching the weight of an
/// irreversible full-account wipe.
class _DeleteMyAccountDialog extends StatefulWidget {
  const _DeleteMyAccountDialog();

  @override
  State<_DeleteMyAccountDialog> createState() => _DeleteMyAccountDialogState();
}

class _DeleteMyAccountDialogState extends State<_DeleteMyAccountDialog> {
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
      title: Text(l10n.deleteMyAccountTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.deleteMyAccountMessage),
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
          child: Text(l10n.deleteMyAccountSkipExport),
        ),
        FilledButton(
          onPressed: _matches ? () => Navigator.of(context).pop(true) : null,
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),
          child: Text(l10n.deleteMyAccountExportFirst),
        ),
      ],
    );
  }
}
