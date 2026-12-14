import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../local/local_store.dart';
import '../session/session_mode_cubit.dart';
import 'sync_cubit.dart';

/// Watches [LocalStore.writeTick] and fires a debounced background sync
/// whenever a local write journals an outbox entry, so a create/update/
/// delete reaches the server (and from there, other devices) without
/// waiting for the next manual "Sync now" or app relaunch. The debounce
/// coalesces multi-row writes (e.g. a transfer journals two transactions)
/// into a single push. Only runs in [SessionMode.synced] — guest mode has
/// no server to push to.
class AutoPushListener extends StatefulWidget {
  const AutoPushListener({super.key, required this.child});

  final Widget child;

  @override
  State<AutoPushListener> createState() => _AutoPushListenerState();
}

class _AutoPushListenerState extends State<AutoPushListener> {
  static const _debounceDelay = Duration(milliseconds: 800);

  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    context.read<LocalStore>().writeTick.addListener(_onWrite);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    context.read<LocalStore>().writeTick.removeListener(_onWrite);
    super.dispose();
  }

  void _onWrite() {
    if (context.read<SessionModeCubit>().state != SessionMode.synced) return;
    _debounce?.cancel();
    _debounce = Timer(_debounceDelay, () {
      context.read<SyncCubit>().syncNow();
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
