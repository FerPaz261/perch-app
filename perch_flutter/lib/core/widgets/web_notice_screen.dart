import 'package:material_ui/material_ui.dart';

import '../strings/app_strings.dart';
import '../theme/perch_theme.dart';
import '../theme/text_theme.dart';
import '../theme/tokens.dart';
import '../theme/theme.dart';
import 'perch_illustration.dart';

/// Stands in for [PerchApp] on web. Perch is local-first — every repository
/// reads and writes a SQLite mirror opened via `LocalStore.open` — and the
/// web build has no sqlite3 WASM assets, so that open call fails before a
/// single pixel renders. `main()` detects `kIsWeb` and runs this instead,
/// never touching the client, the server, or local storage. It owns its own
/// [MaterialApp] (theme + text theme) since none of the app's providers
/// exist on this path.
class PerchWebNotice extends StatelessWidget {
  const PerchWebNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, 'ABeeZee', 'Ultra');
    final theme = PerchTheme(MaterialTheme(textTheme));
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: theme.light(),
      darkTheme: theme.dark(),
      highContrastTheme: theme.lightHighContrast(),
      highContrastDarkTheme: theme.darkHighContrast(),
      themeMode: ThemeMode.system,
      home: const _WebNoticeScreen(),
    );
  }
}

class _WebNoticeScreen extends StatelessWidget {
  const _WebNoticeScreen();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final reduced = MediaQuery.of(context).disableAnimations;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: reduced
                    ? Duration.zero
                    : const Duration(milliseconds: 260),
                curve: Curves.easeOutQuart,
                builder: (context, settle, child) => Opacity(
                  opacity: settle,
                  child: Transform.translate(
                    offset: Offset(0, (1 - settle) * 12),
                    child: child,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const PerchIllustration(PerchArt.nestAtHome),
                    const SizedBox(height: PerchSpace.xxl),
                    Text(
                      AppStrings.webNoticeTitle,
                      textAlign: TextAlign.center,
                      style: text.displaySmall?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      AppStrings.webNoticeBodyPrimary,
                      textAlign: TextAlign.center,
                      style: text.bodyLarge?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      AppStrings.webNoticeBodySecondary,
                      textAlign: TextAlign.center,
                      style: text.bodyLarge?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
