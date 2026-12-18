import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../l10n/locale_cubit.dart';

/// Language toggle button showing the current language preference; each tap
/// cycles System → English → Español.
class LocaleButton extends StatelessWidget {
  const LocaleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = context.watch<LocaleCubit>().state;
    return Tooltip(
      message: l10n.languageTooltip,
      child: TextButton.icon(
        onPressed: context.read<LocaleCubit>().cycle,
        icon: const Icon(Icons.language),
        label: Text(switch (locale?.languageCode) {
          'en' => l10n.languageEnglish,
          'es' => l10n.languageSpanish,
          _ => l10n.languageSystem,
        }),
      ),
    );
  }
}
