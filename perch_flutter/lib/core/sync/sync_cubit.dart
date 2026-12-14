import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../errors/failures.dart';
import 'sync_service.dart';

sealed class SyncState extends Equatable {
  const SyncState();

  @override
  List<Object?> get props => [];
}

final class SyncIdle extends SyncState {
  const SyncIdle({this.lastSyncedAt});

  final DateTime? lastSyncedAt;

  @override
  List<Object?> get props => [lastSyncedAt];
}

final class SyncRunning extends SyncState {
  const SyncRunning();
}

final class SyncFailed extends SyncState {
  const SyncFailed(this.message, {this.lastSyncedAt});

  final String message;
  final DateTime? lastSyncedAt;

  @override
  List<Object?> get props => [message, lastSyncedAt];
}

/// A sync call came back 401/403: the signed-in account no longer exists or
/// is blocked server-side. Distinct from [SyncFailed] (a transient network
/// or server error) — this one is terminal for the device's current
/// session and needs a dedicated response, not a retry.
final class SyncAccountGone extends SyncState {
  const SyncAccountGone({this.lastSyncedAt});

  final DateTime? lastSyncedAt;

  @override
  List<Object?> get props => [lastSyncedAt];
}

/// Drives the sync service and surfaces its state quietly (Settings shows
/// "last synced ..."; failures never block the app — the outbox keeps
/// queued writes safe until the next attempt).
class SyncCubit extends Cubit<SyncState> {
  SyncCubit(this._service)
    : super(SyncIdle(lastSyncedAt: _service.lastSyncedAt));

  final SyncService _service;

  Future<void> syncNow() => _run(_service.syncNow);

  /// Guest -> account adoption; the caller flips the session mode on
  /// success.
  Future<bool> adopt() async {
    await _run(_service.adoptLocalData);
    return state is SyncIdle;
  }

  Future<void> _run(Future<void> Function() op) async {
    if (state is SyncRunning) return;
    emit(const SyncRunning());
    try {
      await op();
      emit(SyncIdle(lastSyncedAt: _service.lastSyncedAt));
    } catch (e, stackTrace) {
      final failure = e is Failure ? e : failureFrom(e);
      // The UI shows a concise message, so log the underlying exception
      // for local debugging and `adb logcat`.
      if (failure is! ValidationFailure) {
        debugPrint(
          'SyncCubit: ${failure.runtimeType} sync error: $e\n$stackTrace',
        );
      }
      if (failure is AuthFailure) {
        emit(SyncAccountGone(lastSyncedAt: _service.lastSyncedAt));
        return;
      }
      emit(
        SyncFailed(failure.message, lastSyncedAt: _service.lastSyncedAt),
      );
    }
  }
}
