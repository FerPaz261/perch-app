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
import '../recurring/recurrence_frequency.dart' as _iexm5uw8;
import '../transactions/transaction_type.dart' as _igem0ql0;

/// A scheduled income/expense (salary, rent, subscription). The schedule is
/// carried entirely by [nextDueDate] + [frequency]: confirming or auto-posting
/// creates a MoneyTransaction and advances nextDueDate one period.
abstract class RecurringRule extends _iv35mfmj.Base
    implements _isd.TableRow<_isc.UuidValue?>, _isc.ProtocolSerialization {
  RecurringRule._({
    this.id,
    super.createdAt,
    super.updatedAt,
    super.deletedAt,
    this.authUserId,
    required this.accountId,
    this.categoryId,
    required this.type,
    required this.amountMinor,
    this.foreignAmountMinor,
    this.foreignCurrency,
    required this.description,
    required this.frequency,
    required this.nextDueDate,
    this.endDate,
    required this.autoPost,
    required this.active,
  });

  factory RecurringRule({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required _isc.UuidValue accountId,
    _isc.UuidValue? categoryId,
    required _igem0ql0.TransactionType type,
    required int amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    required String description,
    required _iexm5uw8.RecurrenceFrequency frequency,
    required DateTime nextDueDate,
    DateTime? endDate,
    required bool autoPost,
    required bool active,
  }) = _RecurringRuleImpl;

  factory RecurringRule.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecurringRule(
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
      categoryId: jsonSerialization['categoryId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['categoryId'],
            ),
      type: _igem0ql0.TransactionType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      amountMinor: jsonSerialization['amountMinor'] as int,
      foreignAmountMinor: jsonSerialization['foreignAmountMinor'] as int?,
      foreignCurrency: jsonSerialization['foreignCurrency'] as String?,
      description: jsonSerialization['description'] as String,
      frequency: _iexm5uw8.RecurrenceFrequency.fromJson(
        (jsonSerialization['frequency'] as String),
      ),
      nextDueDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['nextDueDate'],
      ),
      endDate: jsonSerialization['endDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endDate']),
      autoPost: _isc.BoolJsonExtension.fromJson(jsonSerialization['autoPost']),
      active: _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
    );
  }

  static final t = RecurringRuleTable();

  static const db = RecurringRuleRepository._();

  @override
  _isc.UuidValue? id;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  _isc.UuidValue? authUserId;

  /// Account the rule posts into; a rule is meaningless without it.
  _isc.UuidValue accountId;

  /// Soft pointer: no cascade so deleting a category keeps the rule.
  _isc.UuidValue? categoryId;

  _igem0ql0.TransactionType type;

  /// Always positive, in minor units of the account's currency. For a
  /// foreign-priced rule this is the last confirmed/estimated amount, kept
  /// only as a display fallback — [foreignAmountMinor] is the source of
  /// truth for what's actually owed.
  int amountMinor;

  /// Optional reference price in a currency other than the account's (e.g.
  /// a USD subscription billed to a HNL account). Purely informational:
  /// the amount actually posted is always confirmed by hand, since the
  /// local charge moves with the exchange rate day to day. Null/non-null
  /// together with [foreignCurrency].
  int? foreignAmountMinor;

  String? foreignCurrency;

  String description;

  _iexm5uw8.RecurrenceFrequency frequency;

  DateTime nextDueDate;

  DateTime? endDate;

  /// true: posted automatically by the daily future call.
  /// false: shown on Home for one-tap confirmation.
  bool autoPost;

  bool active;

  @override
  _isd.Table<_isc.UuidValue?> get table => t;

  /// Returns a shallow copy of this [RecurringRule]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  RecurringRule copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? accountId,
    _isc.UuidValue? categoryId = const _isc.$UndefinedUuidValue(),
    _igem0ql0.TransactionType? type,
    int? amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    String? description,
    _iexm5uw8.RecurrenceFrequency? frequency,
    DateTime? nextDueDate,
    DateTime? endDate = const _isc.$UndefinedDateTime(),
    bool? autoPost,
    bool? active,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecurringRule',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'accountId': accountId.toJson(),
      if (categoryId != null) 'categoryId': categoryId?.toJson(),
      'type': type.toJson(),
      'amountMinor': amountMinor,
      if (foreignAmountMinor != null) 'foreignAmountMinor': foreignAmountMinor,
      if (foreignCurrency != null) 'foreignCurrency': foreignCurrency,
      'description': description,
      'frequency': frequency.toJson(),
      'nextDueDate': nextDueDate.toJson(),
      if (endDate != null) 'endDate': endDate?.toJson(),
      'autoPost': autoPost,
      'active': active,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecurringRule',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'accountId': accountId.toJson(),
      if (categoryId != null) 'categoryId': categoryId?.toJson(),
      'type': type.toJson(),
      'amountMinor': amountMinor,
      if (foreignAmountMinor != null) 'foreignAmountMinor': foreignAmountMinor,
      if (foreignCurrency != null) 'foreignCurrency': foreignCurrency,
      'description': description,
      'frequency': frequency.toJson(),
      'nextDueDate': nextDueDate.toJson(),
      if (endDate != null) 'endDate': endDate?.toJson(),
      'autoPost': autoPost,
      'active': active,
    };
  }

  static RecurringRuleInclude include() {
    return RecurringRuleInclude._();
  }

  static RecurringRuleIncludeList includeList({
    _isd.WhereExpressionBuilder<RecurringRuleTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<RecurringRuleTable>? orderBy,
    _isd.OrderByListBuilder<RecurringRuleTable>? orderByList,
    RecurringRuleInclude? include,
  }) {
    return RecurringRuleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecurringRule.t),
      orderByList: orderByList?.call(RecurringRule.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecurringRuleImpl extends RecurringRule {
  _RecurringRuleImpl({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required _isc.UuidValue accountId,
    _isc.UuidValue? categoryId,
    required _igem0ql0.TransactionType type,
    required int amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    required String description,
    required _iexm5uw8.RecurrenceFrequency frequency,
    required DateTime nextDueDate,
    DateTime? endDate,
    required bool autoPost,
    required bool active,
  }) : super._(
         id: id,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
         authUserId: authUserId,
         accountId: accountId,
         categoryId: categoryId,
         type: type,
         amountMinor: amountMinor,
         foreignAmountMinor: foreignAmountMinor,
         foreignCurrency: foreignCurrency,
         description: description,
         frequency: frequency,
         nextDueDate: nextDueDate,
         endDate: endDate,
         autoPost: autoPost,
         active: active,
       );

  /// Returns a shallow copy of this [RecurringRule]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecurringRule copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? accountId,
    _isc.UuidValue? categoryId = const _isc.$UndefinedUuidValue(),
    _igem0ql0.TransactionType? type,
    int? amountMinor,
    Object? foreignAmountMinor = _Undefined,
    Object? foreignCurrency = _Undefined,
    String? description,
    _iexm5uw8.RecurrenceFrequency? frequency,
    DateTime? nextDueDate,
    DateTime? endDate = const _isc.$UndefinedDateTime(),
    bool? autoPost,
    bool? active,
  }) {
    return RecurringRule(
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
      categoryId: categoryId is _isc.UndefinedSentinel
          ? this.categoryId
          : categoryId,
      type: type ?? this.type,
      amountMinor: amountMinor ?? this.amountMinor,
      foreignAmountMinor: foreignAmountMinor is int?
          ? foreignAmountMinor
          : this.foreignAmountMinor,
      foreignCurrency: foreignCurrency is String?
          ? foreignCurrency
          : this.foreignCurrency,
      description: description ?? this.description,
      frequency: frequency ?? this.frequency,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      endDate: endDate is _isc.UndefinedSentinel ? this.endDate : endDate,
      autoPost: autoPost ?? this.autoPost,
      active: active ?? this.active,
    );
  }
}

class RecurringRuleUpdateTable extends _isd.UpdateTable<RecurringRuleTable> {
  RecurringRuleUpdateTable(super.table);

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

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> categoryId(
    _isc.UuidValue? value,
  ) => _isd.ColumnValue(
    table.categoryId,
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

  _isd.ColumnValue<int, int> foreignAmountMinor(int? value) => _isd.ColumnValue(
    table.foreignAmountMinor,
    value,
  );

  _isd.ColumnValue<String, String> foreignCurrency(String? value) =>
      _isd.ColumnValue(
        table.foreignCurrency,
        value,
      );

  _isd.ColumnValue<String, String> description(String value) =>
      _isd.ColumnValue(
        table.description,
        value,
      );

  _isd.ColumnValue<_iexm5uw8.RecurrenceFrequency, _iexm5uw8.RecurrenceFrequency>
  frequency(_iexm5uw8.RecurrenceFrequency value) => _isd.ColumnValue(
    table.frequency,
    value,
  );

  _isd.ColumnValue<DateTime, DateTime> nextDueDate(DateTime value) =>
      _isd.ColumnValue(
        table.nextDueDate,
        value,
      );

  _isd.ColumnValue<DateTime, DateTime> endDate(DateTime? value) =>
      _isd.ColumnValue(
        table.endDate,
        value,
      );

  _isd.ColumnValue<bool, bool> autoPost(bool value) => _isd.ColumnValue(
    table.autoPost,
    value,
  );

  _isd.ColumnValue<bool, bool> active(bool value) => _isd.ColumnValue(
    table.active,
    value,
  );
}

class RecurringRuleTable extends _isd.Table<_isc.UuidValue?> {
  RecurringRuleTable({super.tableRelation})
    : super(tableName: 'recurring_rule') {
    updateTable = RecurringRuleUpdateTable(this);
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
    categoryId = _isd.ColumnUuid(
      'categoryId',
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
    foreignAmountMinor = _isd.ColumnInt(
      'foreignAmountMinor',
      this,
    );
    foreignCurrency = _isd.ColumnString(
      'foreignCurrency',
      this,
    );
    description = _isd.ColumnString(
      'description',
      this,
    );
    frequency = _isd.ColumnEnum(
      'frequency',
      this,
      _isd.EnumSerialization.byName,
    );
    nextDueDate = _isd.ColumnDateTime(
      'nextDueDate',
      this,
    );
    endDate = _isd.ColumnDateTime(
      'endDate',
      this,
    );
    autoPost = _isd.ColumnBool(
      'autoPost',
      this,
    );
    active = _isd.ColumnBool(
      'active',
      this,
    );
  }

  late final RecurringRuleUpdateTable updateTable;

  late final _isd.ColumnDateTime createdAt;

  late final _isd.ColumnDateTime updatedAt;

  late final _isd.ColumnDateTime deletedAt;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  late final _isd.ColumnUuid authUserId;

  /// Account the rule posts into; a rule is meaningless without it.
  late final _isd.ColumnUuid accountId;

  /// Soft pointer: no cascade so deleting a category keeps the rule.
  late final _isd.ColumnUuid categoryId;

  late final _isd.ColumnEnum<_igem0ql0.TransactionType> type;

  /// Always positive, in minor units of the account's currency. For a
  /// foreign-priced rule this is the last confirmed/estimated amount, kept
  /// only as a display fallback — [foreignAmountMinor] is the source of
  /// truth for what's actually owed.
  late final _isd.ColumnInt amountMinor;

  /// Optional reference price in a currency other than the account's (e.g.
  /// a USD subscription billed to a HNL account). Purely informational:
  /// the amount actually posted is always confirmed by hand, since the
  /// local charge moves with the exchange rate day to day. Null/non-null
  /// together with [foreignCurrency].
  late final _isd.ColumnInt foreignAmountMinor;

  late final _isd.ColumnString foreignCurrency;

  late final _isd.ColumnString description;

  late final _isd.ColumnEnum<_iexm5uw8.RecurrenceFrequency> frequency;

  late final _isd.ColumnDateTime nextDueDate;

  late final _isd.ColumnDateTime endDate;

  /// true: posted automatically by the daily future call.
  /// false: shown on Home for one-tap confirmation.
  late final _isd.ColumnBool autoPost;

  late final _isd.ColumnBool active;

  @override
  List<_isd.Column> get columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    authUserId,
    accountId,
    categoryId,
    type,
    amountMinor,
    foreignAmountMinor,
    foreignCurrency,
    description,
    frequency,
    nextDueDate,
    endDate,
    autoPost,
    active,
  ];
}

class RecurringRuleInclude extends _isd.IncludeObject {
  RecurringRuleInclude._();

  @override
  Map<String, _isd.Include?> get includes => {};

  @override
  _isd.Table<_isc.UuidValue?> get table => RecurringRule.t;
}

class RecurringRuleIncludeList extends _isd.IncludeList {
  RecurringRuleIncludeList._({
    _isd.WhereExpressionBuilder<RecurringRuleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecurringRule.t);
  }

  @override
  Map<String, _isd.Include?> get includes => include?.includes ?? {};

  @override
  _isd.Table<_isc.UuidValue?> get table => RecurringRule.t;
}

class RecurringRuleRepository {
  const RecurringRuleRepository._();

  /// Returns a list of [RecurringRule]s matching the given query parameters.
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
  Future<List<RecurringRule>> find(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<RecurringRuleTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<RecurringRuleTable>? orderBy,
    _isd.OrderByListBuilder<RecurringRuleTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecurringRule>(
      where: where?.call(RecurringRule.t),
      orderBy: orderBy?.call(RecurringRule.t),
      orderByList: orderByList?.call(RecurringRule.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecurringRule]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RecurringRule.t`.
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
  _ida.Stream<List<RecurringRule>> watch(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<RecurringRuleTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<RecurringRuleTable>? orderBy,
    _isd.OrderByListBuilder<RecurringRuleTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_isd.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecurringRule>(
      where: where?.call(RecurringRule.t),
      orderBy: orderBy?.call(RecurringRule.t),
      orderByList: orderByList?.call(RecurringRule.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecurringRule] matching the given query parameters.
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
  Future<RecurringRule?> findFirstRow(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<RecurringRuleTable>? where,
    int? offset,
    _isd.OrderByBuilder<RecurringRuleTable>? orderBy,
    _isd.OrderByListBuilder<RecurringRuleTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecurringRule>(
      where: where?.call(RecurringRule.t),
      orderBy: orderBy?.call(RecurringRule.t),
      orderByList: orderByList?.call(RecurringRule.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecurringRule] by its [id] or null if no such row exists.
  Future<RecurringRule?> findById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecurringRule>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecurringRule]s in the list and returns the inserted rows.
  ///
  /// The returned [RecurringRule]s will have their `id` fields set.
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
  Future<List<RecurringRule>> insert(
    _isd.DatabaseSession session,
    List<RecurringRule> rows, {
    _isd.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecurringRule>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecurringRule] and returns the inserted row.
  ///
  /// The returned [RecurringRule] will have its `id` field set.
  Future<RecurringRule> insertRow(
    _isd.DatabaseSession session,
    RecurringRule row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecurringRule>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecurringRule]s in the list and returns the resulting rows.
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
  /// The returned [RecurringRule]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringRule>> upsert(
    _isd.DatabaseSession session,
    List<RecurringRule> rows, {
    required _isd.ColumnSelections<RecurringRuleTable> conflictColumns,
    _isd.ColumnSelections<RecurringRuleTable>? updateColumns,
    _isd.WhereExpressionBuilder<RecurringRuleTable>? updateWhere,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecurringRule>(
      rows,
      conflictColumns: conflictColumns(RecurringRule.t),
      updateColumns: updateColumns?.call(RecurringRule.t),
      updateWhere: updateWhere?.call(RecurringRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecurringRule] and returns the resulting row.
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
  /// The returned [RecurringRule] will have its `id` field set.
  Future<RecurringRule?> upsertRow(
    _isd.DatabaseSession session,
    RecurringRule row, {
    required _isd.ColumnSelections<RecurringRuleTable> conflictColumns,
    _isd.ColumnSelections<RecurringRuleTable>? updateColumns,
    _isd.WhereExpressionBuilder<RecurringRuleTable>? updateWhere,
    _isd.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecurringRule>(
      row,
      conflictColumns: conflictColumns(RecurringRule.t),
      updateColumns: updateColumns?.call(RecurringRule.t),
      updateWhere: updateWhere?.call(RecurringRule.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecurringRule]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringRule>> update(
    _isd.DatabaseSession session,
    List<RecurringRule> rows, {
    _isd.ColumnSelections<RecurringRuleTable>? columns,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecurringRule>(
      rows,
      columns: columns?.call(RecurringRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecurringRule]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecurringRule> updateRow(
    _isd.DatabaseSession session,
    RecurringRule row, {
    _isd.ColumnSelections<RecurringRuleTable>? columns,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecurringRule>(
      row,
      columns: columns?.call(RecurringRule.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecurringRule] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecurringRule?> updateById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    required _isd.ColumnValueListBuilder<RecurringRuleUpdateTable> columnValues,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateById<RecurringRule>(
      id,
      columnValues: columnValues(RecurringRule.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecurringRule]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringRule>> updateWhere(
    _isd.DatabaseSession session, {
    required _isd.ColumnValueListBuilder<RecurringRuleUpdateTable> columnValues,
    required _isd.WhereExpressionBuilder<RecurringRuleTable> where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<RecurringRuleTable>? orderBy,
    _isd.OrderByListBuilder<RecurringRuleTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecurringRule>(
      columnValues: columnValues(RecurringRule.t.updateTable),
      where: where(RecurringRule.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecurringRule.t),
      orderByList: orderByList?.call(RecurringRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecurringRule]s in the list and returns the deleted rows.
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
  Future<List<RecurringRule>> delete(
    _isd.DatabaseSession session,
    List<RecurringRule> rows, {
    _isd.OrderByBuilder<RecurringRuleTable>? orderBy,
    _isd.OrderByListBuilder<RecurringRuleTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecurringRule>(
      rows,
      orderBy: orderBy?.call(RecurringRule.t),
      orderByList: orderByList?.call(RecurringRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecurringRule].
  Future<RecurringRule> deleteRow(
    _isd.DatabaseSession session,
    RecurringRule row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecurringRule>(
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
  Future<List<RecurringRule>> deleteWhere(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<RecurringRuleTable> where,
    _isd.OrderByBuilder<RecurringRuleTable>? orderBy,
    _isd.OrderByListBuilder<RecurringRuleTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecurringRule>(
      where: where(RecurringRule.t),
      orderBy: orderBy?.call(RecurringRule.t),
      orderByList: orderByList?.call(RecurringRule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<RecurringRuleTable>? where,
    int? limit,
    _isd.Transaction? transaction,
  }) async {
    return session.db.count<RecurringRule>(
      where: where?.call(RecurringRule.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecurringRule] rows matching the [where] expression.
  Future<void> lockRows(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<RecurringRuleTable> where,
    required _isd.LockMode lockMode,
    required _isd.Transaction transaction,
    _isd.LockBehavior lockBehavior = _isd.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecurringRule>(
      where: where(RecurringRule.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
