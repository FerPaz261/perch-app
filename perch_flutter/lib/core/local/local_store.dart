import 'package:flutter/foundation.dart' hide Category;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;
import 'package:serverpod_database/serverpod_database.dart'
    show ClientDatabaseSession, Constant, Transaction;

/// The device's SQLite store: the same generated models and ORM the server
/// uses, opened over a local file. All repositories read and write here in
/// both guest and synced mode; sync converges this store with the server.
class LocalStore {
  LocalStore._(this.session);

  /// Serverpod client-database session. Local repositories run their
  /// queries and transactions against this.
  final ClientDatabaseSession session;

  /// Bumped by [journal] every time a local write queues an outbox entry —
  /// lets the app trigger a debounced background push (see
  /// `AutoPushListener`) without threading `SyncCubit` through every
  /// repository.
  final ValueNotifier<int> writeTick = ValueNotifier(0);

  static Future<LocalStore> open(Client client) async {
    final path = await _resolveDatabasePath('perch.db');
    final session = await client.createSession(path, isDebugMode: kDebugMode);
    return LocalStore._(session);
  }

  static Future<String> _resolveDatabasePath(String fileName) async {
    if (kIsWeb) return fileName;
    final dir = await getApplicationSupportDirectory();
    return p.join(dir.path, fileName);
  }

  /// Records that [rowId] of [syncTable] changed, in the SAME transaction as
  /// the write itself — the outbox doubles as the offline queue, and entries
  /// clear only when the server acknowledges a push. Call for every insert,
  /// update, and soft delete.
  Future<void> journal(
    Transaction transaction,
    String syncTable,
    UuidValue rowId,
  ) async {
    final existing = await SyncOutboxEntry.db.findFirstRow(
      session,
      where: (t) => t.syncTable.equals(syncTable) & t.rowId.equals(rowId),
      transaction: transaction,
    );
    if (existing != null) return;
    await SyncOutboxEntry.db.insertRow(
      session,
      SyncOutboxEntry(
        syncTable: syncTable,
        rowId: rowId,
        queuedAt: DateTime.now().toUtc(),
      ),
      transaction: transaction,
    );
    writeTick.value++;
  }

  /// Builds a currency converter from local settings and saved exchange rates.
  Future<logic.CurrencyConverterCore> converter() async {
    final settings = await UserSettings.db.findFirstRow(
      session,
      where: (t) => t.deletedAt.equals(null),
    );
    if (settings == null) {
      throw PerchException(
        message: 'Run onboarding before using accounts.',
        code: logic.PerchErrorCode.onboardingRequired.name,
      );
    }
    final rates = await ExchangeRate.db.find(
      session,
      where: (t) => t.deletedAt.equals(null),
    );
    return logic.CurrencyConverterCore(
      baseCurrency: settings.baseCurrency,
      ratesByQuote: {for (final rate in rates) rate.quoteCurrency: rate.rate},
    );
  }

  /// Runs [fn] (typically a `perch_logic` fold) and translates missing-rate
  /// errors into a user-facing [PerchException].
  T guard<T>(T Function() fn) {
    try {
      return fn();
    } on logic.MissingRateException catch (e) {
      throw PerchException(
        message: logic.missingRateMessage(e.currency),
        code: logic.PerchErrorCode.missingExchangeRate.name,
        args: [e.currency],
      );
    }
  }

  /// Wipes every row from this device's local store — used when the
  /// signed-in account is gone or blocked server-side and there is nothing
  /// left to sync. Irreversible; callers should offer an export first.
  Future<void> wipeAll() async {
    await session.db.transaction((transaction) async {
      await ProjectContribution.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
      await MoneyTransaction.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
      await RecurringRule.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
      await Budget.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
      await Project.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
      await Account.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
      await Category.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
      await UserSettings.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
      await ExchangeRate.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
      await SyncOutboxEntry.db.deleteWhere(
        session,
        where: (t) => Constant.bool(true),
        transaction: transaction,
      );
    });
  }
}

/// Adapts persisted [MoneyTransaction] rows into `perch_logic` [logic.TxEntry]
/// records for balance and total calculations.
extension MoneyTransactionAsTxEntry on MoneyTransaction {
  logic.TxEntry get asTxEntry => logic.TxEntry(
    accountId: accountId,
    kind: logic.TxKind.values.byName(type.name),
    amountMinor: amountMinor,
    currency: currency,
    date: date,
    categoryId: categoryId,
    counterAccountId: counterAccountId,
    counterAmountMinor: counterAmountMinor,
  );
}

extension MoneyTransactionsAsTxEntries on Iterable<MoneyTransaction> {
  List<logic.TxEntry> get asTxEntries => [for (final tx in this) tx.asTxEntry];
}
