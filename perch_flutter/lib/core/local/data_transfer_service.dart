import 'dart:convert';

import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import 'package:perch_logic/perch_logic.dart' as logic;

import 'local_store.dart';

class ImportResult {
  const ImportResult({required this.imported, required this.skipped});

  final int imported;
  final int skipped;
}

/// JSON export/import over the device's SQLite store.
///
/// Export writes every live row (the same [SyncBatch] shape sync uses, so
/// the format is one truth). Import is strictly additive AND re-keyed:
/// every row in the file gets a fresh UUIDv7 with its internal references
/// remapped, so imported data always lands as new entries — nothing that
/// already exists is ever updated, deleted, or collided with. Importing the
/// same file twice therefore adds it twice; that's the contract. Imported
/// rows are journaled into the sync outbox like any local write.
///
/// The only rows not imported unconditionally are the ones the app allows
/// exactly one of: user settings (kept only when this device has none) and
/// one exchange rate per currency.
class DataTransferService {
  DataTransferService(this._store);

  static const formatVersion = 1;

  final LocalStore _store;

  Future<String> exportJson() async {
    final s = _store.session;
    final batch = SyncBatch(
      settings: await UserSettings.db.find(
        s,
        where: (t) => t.deletedAt.equals(null),
      ),
      exchangeRates: await ExchangeRate.db.find(
        s,
        where: (t) => t.deletedAt.equals(null),
      ),
      accounts: await Account.db.find(
        s,
        where: (t) => t.deletedAt.equals(null),
      ),
      categories: await Category.db.find(
        s,
        where: (t) => t.deletedAt.equals(null),
      ),
      projects: await Project.db.find(
        s,
        where: (t) => t.deletedAt.equals(null),
      ),
      budgets: await Budget.db.find(s, where: (t) => t.deletedAt.equals(null)),
      recurringRules: await RecurringRule.db.find(
        s,
        where: (t) => t.deletedAt.equals(null),
      ),
      transactions: await MoneyTransaction.db.find(
        s,
        where: (t) => t.deletedAt.equals(null),
      ),
      contributions: await ProjectContribution.db.find(
        s,
        where: (t) => t.deletedAt.equals(null),
      ),
    );
    return const JsonEncoder.withIndent('  ').convert({
      'app': 'perch',
      'format': formatVersion,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'data': batch.toJson(),
    });
  }

  Future<ImportResult> importJson(String raw) async {
    final batch = _decode(raw);
    var imported = 0;
    var skipped = 0;

    // Imports take live rows only; a tombstone in a file must not create
    // (or imply) a deletion here.
    Iterable<T> live<T>(Iterable<T> rows, DateTime? Function(T) deletedAt) =>
        rows.where((r) => deletedAt(r) == null);

    await _store.session.db.transaction((txn) async {
      final s = _store.session;

      // Fresh id for every row in the file, references remapped below —
      // imported data is always NEW data, whatever nest the file came from.
      const uuid = Uuid();
      final idMap = <UuidValue, UuidValue>{};
      UuidValue freshIdFor(UuidValue? oldId) {
        final fresh = UuidValue.fromString(uuid.v7());
        if (oldId != null) idMap[oldId] = fresh;
        return fresh;
      }

      // A reference resolves to the file's re-keyed row when the file
      // carries it, and stays null (soft pointer dropped) when it doesn't —
      // exports are self-contained, so that only happens with partial or
      // hand-edited files.
      UuidValue? remap(UuidValue? ref) => ref == null ? null : idMap[ref];

      final hasSettings =
          (await UserSettings.db.findFirstRow(
            s,
            where: (t) => t.deletedAt.equals(null),
            transaction: txn,
          )) !=
          null;
      final liveRates = await ExchangeRate.db.find(
        s,
        where: (t) => t.deletedAt.equals(null),
        transaction: txn,
      );
      final liveRateQuotes = {for (final r in liveRates) r.quoteCurrency};

      // One settings row per nest — only adopted when this device has none.
      var settingsTaken = hasSettings;
      for (final row in live(batch.settings, (r) => r.deletedAt)) {
        if (settingsTaken) {
          skipped++;
          continue;
        }
        final inserted = await UserSettings.db.insertRow(
          s,
          row.copyWith(id: freshIdFor(row.id)),
          transaction: txn,
        );
        await _store.journal(txn, UserSettings.t.tableName, inserted.id!);
        settingsTaken = true;
        imported++;
      }

      // One rate per currency; an existing rate wins (never overridden).
      for (final row in live(batch.exchangeRates, (r) => r.deletedAt)) {
        if (liveRateQuotes.contains(row.quoteCurrency)) {
          skipped++;
          continue;
        }
        final inserted = await ExchangeRate.db.insertRow(
          s,
          row.copyWith(id: freshIdFor(row.id)),
          transaction: txn,
        );
        await _store.journal(txn, ExchangeRate.t.tableName, inserted.id!);
        liveRateQuotes.add(inserted.quoteCurrency);
        imported++;
      }

      for (final row in live(batch.categories, (r) => r.deletedAt)) {
        final inserted = await Category.db.insertRow(
          s,
          row.copyWith(id: freshIdFor(row.id)),
          transaction: txn,
        );
        await _store.journal(txn, Category.t.tableName, inserted.id!);
        imported++;
      }

      for (final row in live(batch.accounts, (r) => r.deletedAt)) {
        final inserted = await Account.db.insertRow(
          s,
          row.copyWith(id: freshIdFor(row.id)),
          transaction: txn,
        );
        await _store.journal(txn, Account.t.tableName, inserted.id!);
        imported++;
      }

      for (final row in live(batch.projects, (r) => r.deletedAt)) {
        final inserted = await Project.db.insertRow(
          s,
          row.copyWith(id: freshIdFor(row.id)),
          transaction: txn,
        );
        await _store.journal(txn, Project.t.tableName, inserted.id!);
        imported++;
      }

      for (final row in live(batch.budgets, (r) => r.deletedAt)) {
        final categoryId = remap(row.categoryId);
        if (categoryId == null) {
          skipped++; // A budget is meaningless without its category.
          continue;
        }
        final inserted = await Budget.db.insertRow(
          s,
          row.copyWith(id: freshIdFor(row.id), categoryId: categoryId),
          transaction: txn,
        );
        await _store.journal(txn, Budget.t.tableName, inserted.id!);
        imported++;
      }

      for (final row in live(batch.recurringRules, (r) => r.deletedAt)) {
        final accountId = remap(row.accountId);
        if (accountId == null) {
          skipped++; // A rule is meaningless without its account.
          continue;
        }
        final inserted = await RecurringRule.db.insertRow(
          s,
          row.copyWith(
            id: freshIdFor(row.id),
            accountId: accountId,
            categoryId: remap(row.categoryId),
          ),
          transaction: txn,
        );
        await _store.journal(txn, RecurringRule.t.tableName, inserted.id!);
        imported++;
      }

      for (final row in live(batch.transactions, (r) => r.deletedAt)) {
        final accountId = remap(row.accountId);
        if (accountId == null) {
          skipped++; // An entry is meaningless without its account.
          continue;
        }
        final counterAccountId = remap(row.counterAccountId);
        if (row.type == TransactionType.transfer && counterAccountId == null) {
          skipped++; // A transfer needs both sides.
          continue;
        }
        final inserted = await MoneyTransaction.db.insertRow(
          s,
          row.copyWith(
            id: freshIdFor(row.id),
            accountId: accountId,
            counterAccountId: counterAccountId,
            categoryId: remap(row.categoryId),
            projectId: remap(row.projectId),
            recurringRuleId: remap(row.recurringRuleId),
          ),
          transaction: txn,
        );
        await _store.journal(txn, MoneyTransaction.t.tableName, inserted.id!);
        imported++;
      }

      for (final row in live(batch.contributions, (r) => r.deletedAt)) {
        final projectId = remap(row.projectId);
        if (projectId == null) {
          skipped++; // A contribution is meaningless without its plan.
          continue;
        }
        final inserted = await ProjectContribution.db.insertRow(
          s,
          row.copyWith(id: freshIdFor(row.id), projectId: projectId),
          transaction: txn,
        );
        await _store.journal(
          txn,
          ProjectContribution.t.tableName,
          inserted.id!,
        );
        imported++;
      }
    });

    return ImportResult(imported: imported, skipped: skipped);
  }

  static PerchException _invalidFile() => PerchException(
    message: "That file doesn't look like a Perch export.",
    code: logic.PerchErrorCode.importInvalidFile.name,
  );

  SyncBatch _decode(String raw) {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } catch (_) {
      throw _invalidFile();
    }
    if (decoded is! Map<String, dynamic> ||
        decoded['app'] != 'perch' ||
        decoded['format'] is! int ||
        (decoded['format'] as int) > formatVersion ||
        decoded['data'] is! Map<String, dynamic>) {
      throw _invalidFile();
    }
    try {
      return SyncBatch.fromJson(decoded['data'] as Map<String, dynamic>);
    } catch (_) {
      throw _invalidFile();
    }
  }
}
