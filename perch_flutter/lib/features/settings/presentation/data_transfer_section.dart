import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../../../core/local/data_transfer_service.dart';
import '../../../core/local/export_backup.dart';
import '../../../core/local/local_store.dart';
import '../../../core/strings/app_strings.dart';

/// Settings' "Export & import" block: save everything to a JSON file, or
/// merge a Perch export back in. Import is additive — it never changes or
/// deletes what's already here — so the confirm dialog can promise that.
class DataTransferSection extends StatefulWidget {
  const DataTransferSection({super.key});

  @override
  State<DataTransferSection> createState() => _DataTransferSectionState();
}

class _DataTransferSectionState extends State<DataTransferSection> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    Widget tile({
      required IconData icon,
      required String title,
      required String hint,
      required VoidCallback onTap,
    }) {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(
          hint,
          style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        trailing: const Icon(Icons.chevron_right),
        enabled: !_busy,
        onTap: onTap,
      );
    }

    return Column(
      children: [
        tile(
          icon: Icons.file_download_outlined,
          title: AppStrings.exportData,
          hint: AppStrings.exportDataHint,
          onTap: _export,
        ),
        tile(
          icon: Icons.file_upload_outlined,
          title: AppStrings.importData,
          hint: AppStrings.importDataHint,
          onTap: _import,
        ),
      ],
    );
  }

  DataTransferService get _service =>
      DataTransferService(context.read<LocalStore>());

  Future<void> _export() async {
    final messenger = ScaffoldMessenger.of(context);
    final store = context.read<LocalStore>();
    setState(() => _busy = true);
    try {
      final exported = await exportBackupToFile(store);
      if (exported) {
        messenger.showSnackBar(
          const SnackBar(content: Text(AppStrings.exportDone)),
        );
      }
    } catch (e) {
      final failure = e is Failure ? e : failureFrom(e);
      messenger.showSnackBar(SnackBar(content: Text(failure.message)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    final messenger = ScaffoldMessenger.of(context);
    final service = _service;
    setState(() => _busy = true);
    try {
      final file = await openFile(
        acceptedTypeGroups: const [
          XTypeGroup(label: 'JSON', extensions: ['json']),
        ],
      );
      if (file == null) return; // Cancelled.
      final raw = await file.readAsString();

      if (!mounted) return;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text(AppStrings.importConfirmTitle),
          content: const Text(AppStrings.importConfirmMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text(AppStrings.importAction),
            ),
          ],
        ),
      );
      if (confirmed != true) return;

      final result = await service.importJson(raw);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            AppStrings.importSummary(result.imported, result.skipped),
          ),
        ),
      );
    } catch (e) {
      final failure = e is Failure ? e : failureFrom(e);
      messenger.showSnackBar(SnackBar(content: Text(failure.message)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}
