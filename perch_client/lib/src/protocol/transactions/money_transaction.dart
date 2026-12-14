/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:serverpod_database/serverpod_database.dart' as _isd;
import '../protocol.dart' as _iv35mfmj;
import '../transactions/transaction_type.dart' as _igem0ql0;

/// A single ledger entry. Named MoneyTransaction because `Transaction` would
/// collide with Serverpod's database transaction class in server code.
///
/// amountMinor is always positive; the sign comes from [type]:
/// income adds to [accountId], expense subtracts from it, and transfer is a
/// single row that subtracts from [accountId] and adds to [counterAccountId]
/// (excluded from income/expense statistics).
abstract class MoneyTransaction extends _iv35mfmj.Base
    implements _isd.TableRow<_isc.UuidValue?>, _isc.ProtocolSerialization {
  MoneyTransaction._({
    this.id,
    super.createdAt,
    super.updatedAt,
    super.deletedAt,
    this.authUserId,
    required this.accountId,
    required this.type,
    required this.amountMinor,
    required this.currency,
    this.categoryId,
    this.counterAccountId,
    this.counterAmountMinor,
    required this.date,
    this.note,
    this.projectId,
    this.recurringRuleId,
  });

  factory MoneyTransaction({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required _isc.UuidValue accountId,
    required _igem0ql0.TransactionType type,
    required int amountMinor,
    required String currency,
    _isc.UuidValue? categoryId,
    _isc.UuidValue? counterAccountId,
    int? counterAmountMinor,
    required DateTime date,
    String? note,
    _isc.UuidValue? projectId,
    _isc.UuidValue? recurringRuleId,
  }) = _MoneyTransactionImpl;

  factory MoneyTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return MoneyTransaction(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      deletedAt: jsonSerialization['deletedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['deletedAt']),
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
      accountId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['accountId'],
      ),
      type: _igem0ql0.TransactionType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      amountMinor: jsonSerialization['amountMinor'] as int,
      currency: jsonSerialization['currency'] as String,
      categoryId: jsonSerialization['categoryId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['categoryId'],
            ),
      counterAccountId: jsonSerialization['counterAccountId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['counterAccountId'],
            ),
      counterAmountMinor: jsonSerialization['counterAmountMinor'] as int?,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      note: jsonSerialization['note'] as String?,
      projectId: jsonSerialization['projectId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['projectId'],
            ),
      recurringRuleId: jsonSerialization['recurringRuleId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['recurringRuleId'],
            ),
    );
  }

  static final t = MoneyTransactionTable();

  static const db = MoneyTransactionRepository._();

  @override
  _isc.UuidValue? id;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  _isc.UuidValue? authUserId;

  /// Owning account; an entry is meaningless without it.
  _isc.UuidValue accountId;

  _igem0ql0.TransactionType type;

  /// Always positive, in minor units of [currency].
  int amountMinor;

  /// Denormalized from the account at write time.
  String currency;

  /// Soft pointer: no cascade so deleting a category keeps history.
  _isc.UuidValue? categoryId;

  /// Transfer destination; soft pointer, only set when [type] is transfer.
  _isc.UuidValue? counterAccountId;

  /// Amount credited to [counterAccountId] in ITS currency, for
  /// cross-currency transfers; null when both accounts share a currency
  /// (the credited amount is then [amountMinor]).
  int? counterAmountMinor;

  DateTime date;

  String? note;

  /// Soft pointer to the savings project this entry contributes to.
  _isc.UuidValue? projectId;

  /// Soft pointer to the recurring rule that posted this entry.
  _isc.UuidValue? recurringRuleId;

  @override
  _isd.Table<_isc.UuidValue?> get table => t;

  /// Returns a shallow copy of this [MoneyTransaction]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  MoneyTransaction copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? accountId,
    _igem0ql0.TransactionType? type,
    int? amountMinor,
    String? currency,
    _isc.UuidValue? categoryId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? counterAccountId = const _isc.$UndefinedUuidValue(),
    int? counterAmountMinor,
    DateTime? date,
    String? note,
    _isc.UuidValue? projectId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? recurringRuleId = const _isc.$UndefinedUuidValue(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MoneyTransaction',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'accountId': accountId.toJson(),
      'type': type.toJson(),
      'amountMinor': amountMinor,
      'currency': currency,
      if (categoryId != null) 'categoryId': categoryId?.toJson(),
      if (counterAccountId != null)
        'counterAccountId': counterAccountId?.toJson(),
      if (counterAmountMinor != null) 'counterAmountMinor': counterAmountMinor,
      'date': date.toJson(),
      if (note != null) 'note': note,
      if (projectId != null) 'projectId': projectId?.toJson(),
      if (recurringRuleId != null) 'recurringRuleId': recurringRuleId?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MoneyTransaction',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'accountId': accountId.toJson(),
      'type': type.toJson(),
      'amountMinor': amountMinor,
      'currency': currency,
      if (categoryId != null) 'categoryId': categoryId?.toJson(),
      if (counterAccountId != null)
        'counterAccountId': counterAccountId?.toJson(),
      if (counterAmountMinor != null) 'counterAmountMinor': counterAmountMinor,
      'date': date.toJson(),
      if (note != null) 'note': note,
      if (projectId != null) 'projectId': projectId?.toJson(),
      if (recurringRuleId != null) 'recurringRuleId': recurringRuleId?.toJson(),
    };
  }

  static MoneyTransactionInclude include() {
    return MoneyTransactionInclude._();
  }

  static MoneyTransactionIncludeList includeList({
    _isd.WhereExpressionBuilder<MoneyTransactionTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<MoneyTransactionTable>? orderBy,
    _isd.OrderByListBuilder<MoneyTransactionTable>? orderByList,
    MoneyTransactionInclude? include,
  }) {
    return MoneyTransactionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MoneyTransaction.t),
      orderByList: orderByList?.call(MoneyTransaction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MoneyTransactionImpl extends MoneyTransaction {
  _MoneyTransactionImpl({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required _isc.UuidValue accountId,
    required _igem0ql0.TransactionType type,
    required int amountMinor,
    required String currency,
    _isc.UuidValue? categoryId,
    _isc.UuidValue? counterAccountId,
    int? counterAmountMinor,
    required DateTime date,
    String? note,
    _isc.UuidValue? projectId,
    _isc.UuidValue? recurringRuleId,
  }) : super._(
         id: id,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
         authUserId: authUserId,
         accountId: accountId,
         type: type,
         amountMinor: amountMinor,
         currency: currency,
         categoryId: categoryId,
         counterAccountId: counterAccountId,
         counterAmountMinor: counterAmountMinor,
         date: date,
         note: note,
         projectId: projectId,
         recurringRuleId: recurringRuleId,
       );

  /// Returns a shallow copy of this [MoneyTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MoneyTransaction copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? accountId,
    _igem0ql0.TransactionType? type,
    int? amountMinor,
    String? currency,
    _isc.UuidValue? categoryId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? counterAccountId = const _isc.$UndefinedUuidValue(),
    Object? counterAmountMinor = _Undefined,
    DateTime? date,
    Object? note = _Undefined,
    _isc.UuidValue? projectId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? recurringRuleId = const _isc.$UndefinedUuidValue(),
  }) {
    return MoneyTransaction(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is _isc.UndefinedSentinel
          ? this.deletedAt
          : deletedAt,
      authUserId: authUserId is _isc.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      accountId: accountId ?? this.accountId,
      type: type ?? this.type,
      amountMinor: amountMinor ?? this.amountMinor,
      currency: currency ?? this.currency,
      categoryId: categoryId is _isc.UndefinedSentinel
          ? this.categoryId
          : categoryId,
      counterAccountId: counterAccountId is _isc.UndefinedSentinel
          ? this.counterAccountId
          : counterAccountId,
      counterAmountMinor: counterAmountMinor is int?
          ? counterAmountMinor
          : this.counterAmountMinor,
      date: date ?? this.date,
      note: note is String? ? note : this.note,
      projectId: projectId is _isc.UndefinedSentinel
          ? this.projectId
          : projectId,
      recurringRuleId: recurringRuleId is _isc.UndefinedSentinel
          ? this.recurringRuleId
          : recurringRuleId,
    );
  }
}

class MoneyTransactionUpdateTable
    extends _isd.UpdateTable<MoneyTransactionTable> {
  MoneyTransactionUpdateTable(super.table);

  _isd.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _isd.ColumnValue(
        table.createdAt,
        value,
      );

  _isd.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _isd.ColumnValue(
        table.updatedAt,
        value,
      );

  _isd.ColumnValue<DateTime, DateTime> deletedAt(DateTime? value) =>
      _isd.ColumnValue(
        table.deletedAt,
        value,
      );

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> authUserId(
    _isc.UuidValue? value,
  ) => _isd.ColumnValue(
    table.authUserId,
    value,
  );

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> accountId(
    _isc.UuidValue value,
  ) => _isd.ColumnValue(
    table.accountId,
    value,
  );

  _isd.ColumnValue<_igem0ql0.TransactionType, _igem0ql0.TransactionType> type(
    _igem0ql0.TransactionType value,
  ) => _isd.ColumnValue(
    table.type,
    value,
  );

  _isd.ColumnValue<int, int> amountMinor(int value) => _isd.ColumnValue(
    table.amountMinor,
    value,
  );

  _isd.ColumnValue<String, String> currency(String value) => _isd.ColumnValue(
    table.currency,
    value,
  );

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> categoryId(
    _isc.UuidValue? value,
  ) => _isd.ColumnValue(
    table.categoryId,
    value,
  );

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> counterAccountId(
    _isc.UuidValue? value,
  ) => _isd.ColumnValue(
    table.counterAccountId,
    value,
  );

  _isd.ColumnValue<int, int> counterAmountMinor(int? value) => _isd.ColumnValue(
    table.counterAmountMinor,
    value,
  );

  _isd.ColumnValue<DateTime, DateTime> date(DateTime value) => _isd.ColumnValue(
    table.date,
    value,
  );

  _isd.ColumnValue<String, String> note(String? value) => _isd.ColumnValue(
    table.note,
    value,
  );

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> projectId(
    _isc.UuidValue? value,
  ) => _isd.ColumnValue(
    table.projectId,
    value,
  );

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> recurringRuleId(
    _isc.UuidValue? value,
  ) => _isd.ColumnValue(
    table.recurringRuleId,
    value,
  );
}

class MoneyTransactionTable extends _isd.Table<_isc.UuidValue?> {
  MoneyTransactionTable({super.tableRelation})
    : super(tableName: 'money_transaction') {
    updateTable = MoneyTransactionUpdateTable(this);
    createdAt = _isd.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _isd.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
    deletedAt = _isd.ColumnDateTime(
      'deletedAt',
      this,
    );
    authUserId = _isd.ColumnUuid(
      'authUserId',
      this,
    );
    accountId = _isd.ColumnUuid(
      'accountId',
      this,
    );
    type = _isd.ColumnEnum(
      'type',
      this,
      _isd.EnumSerialization.byName,
    );
    amountMinor = _isd.ColumnInt(
      'amountMinor',
      this,
    );
    currency = _isd.ColumnString(
      'currency',
      this,
    );
    categoryId = _isd.ColumnUuid(
      'categoryId',
      this,
    );
    counterAccountId = _isd.ColumnUuid(
      'counterAccountId',
      this,
    );
    counterAmountMinor = _isd.ColumnInt(
      'counterAmountMinor',
      this,
    );
    date = _isd.ColumnDateTime(
      'date',
      this,
    );
    note = _isd.ColumnString(
      'note',
      this,
    );
    projectId = _isd.ColumnUuid(
      'projectId',
      this,
    );
    recurringRuleId = _isd.ColumnUuid(
      'recurringRuleId',
      this,
    );
  }

  late final MoneyTransactionUpdateTable updateTable;

  late final _isd.ColumnDateTime createdAt;

  late final _isd.ColumnDateTime updatedAt;

  late final _isd.ColumnDateTime deletedAt;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  late final _isd.ColumnUuid authUserId;

  /// Owning account; an entry is meaningless without it.
  late final _isd.ColumnUuid accountId;

  late final _isd.ColumnEnum<_igem0ql0.TransactionType> type;

  /// Always positive, in minor units of [currency].
  late final _isd.ColumnInt amountMinor;

  /// Denormalized from the account at write time.
  late final _isd.ColumnString currency;

  /// Soft pointer: no cascade so deleting a category keeps history.
  late final _isd.ColumnUuid categoryId;

  /// Transfer destination; soft pointer, only set when [type] is transfer.
  late final _isd.ColumnUuid counterAccountId;

  /// Amount credited to [counterAccountId] in ITS currency, for
  /// cross-currency transfers; null when both accounts share a currency
  /// (the credited amount is then [amountMinor]).
  late final _isd.ColumnInt counterAmountMinor;

  late final _isd.ColumnDateTime date;

  late final _isd.ColumnString note;

  /// Soft pointer to the savings project this entry contributes to.
  late final _isd.ColumnUuid projectId;

  /// Soft pointer to the recurring rule that posted this entry.
  late final _isd.ColumnUuid recurringRuleId;

  @override
  List<_isd.Column> get columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    authUserId,
    accountId,
    type,
    amountMinor,
    currency,
    categoryId,
    counterAccountId,
    counterAmountMinor,
    date,
    note,
    projectId,
    recurringRuleId,
  ];
}

class MoneyTransactionInclude extends _isd.IncludeObject {
  MoneyTransactionInclude._();

  @override
  Map<String, _isd.Include?> get includes => {};

  @override
  _isd.Table<_isc.UuidValue?> get table => MoneyTransaction.t;
}

class MoneyTransactionIncludeList extends _isd.IncludeList {
  MoneyTransactionIncludeList._({
    _isd.WhereExpressionBuilder<MoneyTransactionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MoneyTransaction.t);
  }

  @override
  Map<String, _isd.Include?> get includes => include?.includes ?? {};

  @override
  _isd.Table<_isc.UuidValue?> get table => MoneyTransaction.t;
}

class MoneyTransactionRepository {
  const MoneyTransactionRepository._();

  /// Returns a list of [MoneyTransaction]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<MoneyTransaction>> find(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<MoneyTransactionTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<MoneyTransactionTable>? orderBy,
    _isd.OrderByListBuilder<MoneyTransactionTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MoneyTransaction>(
      where: where?.call(MoneyTransaction.t),
      orderBy: orderBy?.call(MoneyTransaction.t),
      orderByList: orderByList?.call(MoneyTransaction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MoneyTransaction]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `MoneyTransaction.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<MoneyTransaction>> watch(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<MoneyTransactionTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<MoneyTransactionTable>? orderBy,
    _isd.OrderByListBuilder<MoneyTransactionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_isd.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MoneyTransaction>(
      where: where?.call(MoneyTransaction.t),
      orderBy: orderBy?.call(MoneyTransaction.t),
      orderByList: orderByList?.call(MoneyTransaction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MoneyTransaction] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<MoneyTransaction?> findFirstRow(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<MoneyTransactionTable>? where,
    int? offset,
    _isd.OrderByBuilder<MoneyTransactionTable>? orderBy,
    _isd.OrderByListBuilder<MoneyTransactionTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MoneyTransaction>(
      where: where?.call(MoneyTransaction.t),
      orderBy: orderBy?.call(MoneyTransaction.t),
      orderByList: orderByList?.call(MoneyTransaction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MoneyTransaction] by its [id] or null if no such row exists.
  Future<MoneyTransaction?> findById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MoneyTransaction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MoneyTransaction]s in the list and returns the inserted rows.
  ///
  /// The returned [MoneyTransaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MoneyTransaction>> insert(
    _isd.DatabaseSession session,
    List<MoneyTransaction> rows, {
    _isd.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MoneyTransaction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MoneyTransaction] and returns the inserted row.
  ///
  /// The returned [MoneyTransaction] will have its `id` field set.
  Future<MoneyTransaction> insertRow(
    _isd.DatabaseSession session,
    MoneyTransaction row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.insertRow<MoneyTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MoneyTransaction]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [MoneyTransaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MoneyTransaction>> upsert(
    _isd.DatabaseSession session,
    List<MoneyTransaction> rows, {
    required _isd.ColumnSelections<MoneyTransactionTable> conflictColumns,
    _isd.ColumnSelections<MoneyTransactionTable>? updateColumns,
    _isd.WhereExpressionBuilder<MoneyTransactionTable>? updateWhere,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MoneyTransaction>(
      rows,
      conflictColumns: conflictColumns(MoneyTransaction.t),
      updateColumns: updateColumns?.call(MoneyTransaction.t),
      updateWhere: updateWhere?.call(MoneyTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MoneyTransaction] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [MoneyTransaction] will have its `id` field set.
  Future<MoneyTransaction?> upsertRow(
    _isd.DatabaseSession session,
    MoneyTransaction row, {
    required _isd.ColumnSelections<MoneyTransactionTable> conflictColumns,
    _isd.ColumnSelections<MoneyTransactionTable>? updateColumns,
    _isd.WhereExpressionBuilder<MoneyTransactionTable>? updateWhere,
    _isd.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MoneyTransaction>(
      row,
      conflictColumns: conflictColumns(MoneyTransaction.t),
      updateColumns: updateColumns?.call(MoneyTransaction.t),
      updateWhere: updateWhere?.call(MoneyTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates all [MoneyTransaction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MoneyTransaction>> update(
    _isd.DatabaseSession session,
    List<MoneyTransaction> rows, {
    _isd.ColumnSelections<MoneyTransactionTable>? columns,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MoneyTransaction>(
      rows,
      columns: columns?.call(MoneyTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MoneyTransaction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MoneyTransaction> updateRow(
    _isd.DatabaseSession session,
    MoneyTransaction row, {
    _isd.ColumnSelections<MoneyTransactionTable>? columns,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateRow<MoneyTransaction>(
      row,
      columns: columns?.call(MoneyTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MoneyTransaction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MoneyTransaction?> updateById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    required _isd.ColumnValueListBuilder<MoneyTransactionUpdateTable>
    columnValues,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateById<MoneyTransaction>(
      id,
      columnValues: columnValues(MoneyTransaction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MoneyTransaction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MoneyTransaction>> updateWhere(
    _isd.DatabaseSession session, {
    required _isd.ColumnValueListBuilder<MoneyTransactionUpdateTable>
    columnValues,
    required _isd.WhereExpressionBuilder<MoneyTransactionTable> where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<MoneyTransactionTable>? orderBy,
    _isd.OrderByListBuilder<MoneyTransactionTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MoneyTransaction>(
      columnValues: columnValues(MoneyTransaction.t.updateTable),
      where: where(MoneyTransaction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MoneyTransaction.t),
      orderByList: orderByList?.call(MoneyTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MoneyTransaction]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MoneyTransaction>> delete(
    _isd.DatabaseSession session,
    List<MoneyTransaction> rows, {
    _isd.OrderByBuilder<MoneyTransactionTable>? orderBy,
    _isd.OrderByListBuilder<MoneyTransactionTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MoneyTransaction>(
      rows,
      orderBy: orderBy?.call(MoneyTransaction.t),
      orderByList: orderByList?.call(MoneyTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MoneyTransaction].
  Future<MoneyTransaction> deleteRow(
    _isd.DatabaseSession session,
    MoneyTransaction row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MoneyTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MoneyTransaction>> deleteWhere(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<MoneyTransactionTable> where,
    _isd.OrderByBuilder<MoneyTransactionTable>? orderBy,
    _isd.OrderByListBuilder<MoneyTransactionTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MoneyTransaction>(
      where: where(MoneyTransaction.t),
      orderBy: orderBy?.call(MoneyTransaction.t),
      orderByList: orderByList?.call(MoneyTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<MoneyTransactionTable>? where,
    int? limit,
    _isd.Transaction? transaction,
  }) async {
    return session.db.count<MoneyTransaction>(
      where: where?.call(MoneyTransaction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MoneyTransaction] rows matching the [where] expression.
  Future<void> lockRows(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<MoneyTransactionTable> where,
    required _isd.LockMode lockMode,
    required _isd.Transaction transaction,
    _isd.LockBehavior lockBehavior = _isd.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MoneyTransaction>(
      where: where(MoneyTransaction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
