import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:shared_preferences/shared_preferences.dart';

import '../local/local_store.dart';

/// Client half of the delta-sync protocol.
///
/// Push sends the outbox — rows journaled by the local repositories — and
/// clears exactly the acknowledged entries, so writes that land mid-push
/// stay queued. Pull applies server deltas with the same last-writer-wins
/// guard the server uses and never journals them (they are not local
/// changes). The pull cursor is server time from the previous response;
/// the device clock never paces the protocol.
class SyncService {
  SyncService(this._client, this._store, this._prefs);

  static const _cursorKey = 'sync_last_pull_cursor';
  static const _lastSyncedKey = 'sync_last_synced_at';

  final Client _client;
  final LocalStore _store;
  final SharedPreferences _prefs;

  DateTime? get lastPullCursor {
    final raw = _prefs.getString(_cursorKey);
    return raw == null ? null : DateTime.parse(raw);
  }

  DateTime? get lastSyncedAt {
    final raw = _prefs.getString(_lastSyncedKey);
    return raw == null ? null : DateTime.parse(raw);
  }

  Future<int> pendingCount() async {
    final entries = await SyncOutboxEntry.db.find(_store.session);
    return entries.length;
  }

  /// Clears the pull cursor and last-synced marker. Called on sign-out: the
  /// cursor is device-local prefs, not per-account, so leaving it behind
  /// would make a later sign-in (same or a different account) skip straight
  /// to a delta pull instead of the full pull a fresh session needs.
  Future<void> clearCursor() async {
    await _prefs.remove(_cursorKey);
    await _prefs.remove(_lastSyncedKey);
  }

  /// Push-then-pull. On a fresh signed-in device (no cursor yet) the order
  /// flips to pull-first so BootstrapGate sees the account's data before
  /// deciding whether onboarding is needed.
  Future<void> syncNow() async {
    if (lastPullCursor == null) {
      await _pull();
      await _push();
    } else {
      await _push();
      await _pull();
    }
    await _prefs.setString(
      _lastSyncedKey,
      DateTime.now().toUtc().toIso8601String(),
    );
  }

  /// One-time guest -> account move: uploads EVERY local row (ids kept —
  /// UUIDv7 makes them valid server keys), the server stamps ownership.
  /// Afterwards the outbox is cleared (adopt was a full push) and a pull
  /// fetches the server-stamped copies back.
  Future<void> adoptLocalData() async {
    final result = await _client.sync.adopt(await _fullLocalBatch());
    final entries = await SyncOutboxEntry.db.find(_store.session);
    for (final entry in entries) {
      await SyncOutboxEntry.db.deleteRow(_store.session, entry);
    }
    await _prefs.setString(_cursorKey, result.serverNow.toIso8601String());
    await _pull();
    await _prefs.setString(
      _lastSyncedKey,
      DateTime.now().toUtc().toIso8601String(),
    );
  }

  Future<void> _push() async {
    final entries = await SyncOutboxEntry.db.find(_store.session);
    if (entries.isEmpty) return;

    final idsByTable = <String, Set<UuidValue>>{};
    for (final entry in entries) {
      idsByTable.putIfAbsent(entry.syncTable, () => {}).add(entry.rowId);
    }

    Set<UuidValue> idsFor(String table) => idsByTable[table] ?? const {};

    // Tombstones travel too: no deletedAt filter anywhere here.
    final batch = SyncBatch(
      settings: await UserSettings.db.find(
        _store.session,
        where: (t) => t.id.inSet(idsFor(UserSettings.t.tableName)),
      ),
      exchangeRates: await ExchangeRate.db.find(
        _store.session,
        where: (t) => t.id.inSet(idsFor(ExchangeRate.t.tableName)),
      ),
      accounts: await Account.db.find(
        _store.session,
        where: (t) => t.id.inSet(idsFor(Account.t.tableName)),
      ),
      categories: await Category.db.find(
        _store.session,
        where: (t) => t.id.inSet(idsFor(Category.t.tableName)),
      ),
      projects: await Project.db.find(
        _store.session,
        where: (t) => t.id.inSet(idsFor(Project.t.tableName)),
      ),
      budgets: await Budget.db.find(
        _store.session,
        where: (t) => t.id.inSet(idsFor(Budget.t.tableName)),
      ),
      recurringRules: await RecurringRule.db.find(
        _store.session,
        where: (t) => t.id.inSet(idsFor(RecurringRule.t.tableName)),
      ),
      transactions: await MoneyTransaction.db.find(
        _store.session,
        where: (t) => t.id.inSet(idsFor(MoneyTransaction.t.tableName)),
      ),
      contributions: await ProjectContribution.db.find(
        _store.session,
        where: (t) => t.id.inSet(idsFor(ProjectContribution.t.tableName)),
      ),
    );

    await _client.sync.push(batch);

    // Clear exactly what was acknowledged; entries journaled while the push
    // was in flight remain queued for the next round.
    for (final entry in entries) {
      await SyncOutboxEntry.db.deleteRow(_store.session, entry);
    }
  }

  Future<void> _pull() async {
    final result = await _client.sync.pull(lastPullCursor);
    await _applyPull(result.batch);
    await _prefs.setString(_cursorKey, result.serverNow.toIso8601String());
  }

  /// Applies a server delta, parents before children so foreign keys hold.
  /// Never journals: these rows are the server's truth, not local changes.
  Future<void> _applyPull(SyncBatch batch) async {
    await _applyRows<UserSettings>(
      batch.settings,
      table: UserSettings.t.tableName,
      find: (id) => UserSettings.db.findById(_store.session, id),
      insert: (r) => UserSettings.db.insertRow(_store.session, r),
      update: (r) => UserSettings.db.updateRow(_store.session, r),
      meta: (r) => (id: r.id, updatedAt: r.updatedAt),
    );
    await _applyRows<ExchangeRate>(
      batch.exchangeRates,
      table: ExchangeRate.t.tableName,
      find: (id) => ExchangeRate.db.findById(_store.session, id),
      insert: (r) => ExchangeRate.db.insertRow(_store.session, r),
      update: (r) => ExchangeRate.db.updateRow(_store.session, r),
      meta: (r) => (id: r.id, updatedAt: r.updatedAt),
    );
    await _applyRows<Account>(
      batch.accounts,
      table: Account.t.tableName,
      find: (id) => Account.db.findById(_store.session, id),
      insert: (r) => Account.db.insertRow(_store.session, r),
      update: (r) => Account.db.updateRow(_store.session, r),
      meta: (r) => (id: r.id, updatedAt: r.updatedAt),
    );
    await _applyRows<Category>(
      batch.categories,
      table: Category.t.tableName,
      find: (id) => Category.db.findById(_store.session, id),
      insert: (r) => Category.db.insertRow(_store.session, r),
      update: (r) => Category.db.updateRow(_store.session, r),
      meta: (r) => (id: r.id, updatedAt: r.updatedAt),
    );
    await _applyRows<Project>(
      batch.projects,
      table: Project.t.tableName,
      find: (id) => Project.db.findById(_store.session, id),
      insert: (r) => Project.db.insertRow(_store.session, r),
      update: (r) => Project.db.updateRow(_store.session, r),
      meta: (r) => (id: r.id, updatedAt: r.updatedAt),
    );
    await _applyRows<Budget>(
      batch.budgets,
      table: Budget.t.tableName,
      find: (id) => Budget.db.findById(_store.session, id),
      insert: (r) => Budget.db.insertRow(_store.session, r),
      update: (r) => Budget.db.updateRow(_store.session, r),
      meta: (r) => (id: r.id, updatedAt: r.updatedAt),
    );
    await _applyRows<RecurringRule>(
      batch.recurringRules,
      table: RecurringRule.t.tableName,
      find: (id) => RecurringRule.db.findById(_store.session, id),
      insert: (r) => RecurringRule.db.insertRow(_store.session, r),
      update: (r) => RecurringRule.db.updateRow(_store.session, r),
      meta: (r) => (id: r.id, updatedAt: r.updatedAt),
    );
    final pulledAccountIds = {for (final a in batch.accounts) a.id};
    await _applyRows<MoneyTransaction>(
      batch.transactions,
      table: MoneyTransaction.t.tableName,
      describe: (r) =>
          'accountId=${r.accountId} (inBatch=${pulledAccountIds.contains(r.accountId)}) '
          'categoryId=${r.categoryId} '
          'counterAccountId=${r.counterAccountId} '
          '(inBatch=${pulledAccountIds.contains(r.counterAccountId)}) '
          'projectId=${r.projectId} '
          'recurringRuleId=${r.recurringRuleId}',
      find: (id) => MoneyTransaction.db.findById(_store.session, id),
      insert: (r) => MoneyTransaction.db.insertRow(_store.session, r),
      update: (r) => MoneyTransaction.db.updateRow(_store.session, r),
      meta: (r) => (id: r.id, updatedAt: r.updatedAt),
    );
    await _applyRows<ProjectContribution>(
      batch.contributions,
      table: ProjectContribution.t.tableName,
      find: (id) => ProjectContribution.db.findById(_store.session, id),
      insert: (r) => ProjectContribution.db.insertRow(_store.session, r),
      update: (r) => ProjectContribution.db.updateRow(_store.session, r),
      meta: (r) => (id: r.id, updatedAt: r.updatedAt),
    );
  }

  Future<void> _applyRows<T>(
    List<T> rows, {
    required String table,
    required Future<T?> Function(UuidValue id) find,
    required Future<T> Function(T row) insert,
    required Future<T> Function(T row) update,
    required ({UuidValue? id, DateTime updatedAt}) Function(T) meta,
    String Function(T row)? describe,
  }) async {
    for (final row in rows) {
      final incoming = meta(row);
      final id = incoming.id;
      if (id == null) continue;
      try {
        final existing = await find(id);
        if (existing == null) {
          await insert(row);
          continue;
        }
        // Last-writer-wins: the server stamped these with server time, so a
        // strictly-newer local edit (still queued in the outbox) survives.
        if (incoming.updatedAt.isBefore(meta(existing).updatedAt)) continue;
        await update(row);
      } catch (e) {
        // Bare `catch (e)` intentionally: this only adds table/row context
        // before rethrowing, never swallows or reclassifies the error.
        final detail = describe == null ? '' : ' (${describe(row)})';
        throw StateError('Applying pulled $table row $id$detail failed: $e');
      }
    }
  }

  Future<SyncBatch> _fullLocalBatch() async {
    return SyncBatch(
      settings: await UserSettings.db.find(_store.session),
      exchangeRates: await ExchangeRate.db.find(_store.session),
      accounts: await Account.db.find(_store.session),
      categories: await Category.db.find(_store.session),
      projects: await Project.db.find(_store.session),
      budgets: await Budget.db.find(_store.session),
      recurringRules: await RecurringRule.db.find(_store.session),
      transactions: await MoneyTransaction.db.find(_store.session),
      contributions: await ProjectContribution.db.find(_store.session),
    );
  }
}
