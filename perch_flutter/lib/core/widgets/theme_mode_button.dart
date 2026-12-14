import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../strings/app_strings.dart';
import '../theme/theme_mode_cubit.dart';

/// Appearance toggle button showing the current theme mode icon and label;
/// each tap cycles System → Light → Dark.
class ThemeModeButton extends StatelessWidget {
  const ThemeModeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.watch<ThemeModeCubit>().state;
    return Tooltip(
      message: AppStrings.themeModeTooltip,
      child: TextButton.icon(
        onPressed: context.read<ThemeModeCubit>().cycle,
        icon: Icon(switch (mode) {
          ThemeMode.system => Icons.brightness_auto_outlined,
          ThemeMode.light => Icons.light_mode_outlined,
          ThemeMode.dark => Icons.dark_mode_outlined,
        }),
        label: Text(switch (mode) {
          ThemeMode.system => AppStrings.themeSystem,
          ThemeMode.light => AppStrings.themeLight,
          ThemeMode.dark => AppStrings.themeDark,
        }),
      ),
    );
  }
}
