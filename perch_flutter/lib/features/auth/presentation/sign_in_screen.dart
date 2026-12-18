import 'package:material_ui/material_ui.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';

import '../../../core/l10n/l10n.dart';
import '../../../main.dart';
import 'widgets/auth_form_parts.dart';
import 'widgets/log_in_form.dart';
import '../../../core/widgets/scroll_hairline.dart';
import '../../../core/theme/tokens.dart';

/// Gates [child] behind authentication: shows Perch's sign-in until this
/// device is signed in. When [onBack] is given, the screen gets a back
/// button (e.g. returning to the first-run welcome choice).
class SignInScreen extends StatefulWidget {
  final Widget child;
  final VoidCallback? onBack;
  const SignInScreen({super.key, required this.child, this.onBack});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isSignedIn = false;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_updateSignedInState);
    _isSignedIn = client.auth.isAuthenticated;
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_updateSignedInState);
    super.dispose();
  }

  void _updateSignedInState() {
    setState(() {
      _isSignedIn = client.auth.isAuthenticated;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isSignedIn) return widget.child;
    final l10n = context.l10n;
    final onBack = widget.onBack;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: onBack == null
          ? null
          : AppBar(
              bottom: const ScrollHairline(),
              scrolledUnderElevation: 0,
              leading: BackButton(onPressed: onBack),
            ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(PerchSpace.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: authFormMaxWidth),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.signInTitle, style: text.headlineMedium),
                  const SizedBox(height: PerchSpace.sm),
                  Text(
                    l10n.signInSubtitle,
                    style: text.bodyLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: PerchSpace.xxl),
                  const LogInForm(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
