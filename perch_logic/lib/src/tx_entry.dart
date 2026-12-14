import 'package:uuid/uuid_value.dart';

/// Mirror of the generated TransactionType enums (server and client generate
/// distinct Dart types); adapters map by name with `TxKind.values.byName`.
enum TxKind { income, expense, transfer }

/// The slice of a MoneyTransaction the shared math needs. Server and client
/// model classes are distinct generated types, so both sides convert their
/// rows into this shape before folding.
class TxEntry {
  const TxEntry({
    required this.accountId,
    required this.kind,
    required this.amountMinor,
    required this.currency,
    required this.date,
    this.categoryId,
    this.counterAccountId,
    this.counterAmountMinor,
  });

  final UuidValue accountId;
  final TxKind kind;

  /// Always positive; the sign comes from [kind].
  final int amountMinor;
  final String currency;
  final DateTime date;
  final UuidValue? categoryId;
  final UuidValue? counterAccountId;

  /// Credited amount for cross-currency transfers, in the destination
  /// account's currency; null when both accounts share a currency.
  final int? counterAmountMinor;
}
