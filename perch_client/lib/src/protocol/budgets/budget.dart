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

/// A monthly spending limit for one category, in the user's base currency.
/// One budget per category; the same amount applies every month (v1).
/// Budgets soft-delete like everything else so deletions can travel as
/// tombstones during sync; one-live-budget-per-category is enforced by the
/// endpoint (a unique index can't see soft-deleted rows).
abstract class Budget extends _iv35mfmj.Base
    implements _isd.TableRow<_isc.UuidValue?>, _isc.ProtocolSerialization {
  Budget._({
    this.id,
    super.createdAt,
    super.updatedAt,
    super.deletedAt,
    this.authUserId,
    required this.categoryId,
    required this.amountMinor,
  });

  factory Budget({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required _isc.UuidValue categoryId,
    required int amountMinor,
  }) = _BudgetImpl;

  factory Budget.fromJson(Map<String, dynamic> jsonSerialization) {
    return Budget(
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
      categoryId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['categoryId'],
      ),
      amountMinor: jsonSerialization['amountMinor'] as int,
    );
  }

  static final t = BudgetTable();

  static const db = BudgetRepository._();

  @override
  _isc.UuidValue? id;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  _isc.UuidValue? authUserId;

  /// A budget is meaningless without its category.
  _isc.UuidValue categoryId;

  /// Minor units of the user's base currency.
  int amountMinor;

  @override
  _isd.Table<_isc.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Budget]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  Budget copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? categoryId,
    int? amountMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Budget',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'categoryId': categoryId.toJson(),
      'amountMinor': amountMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Budget',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'categoryId': categoryId.toJson(),
      'amountMinor': amountMinor,
    };
  }

  static BudgetInclude include() {
    return BudgetInclude._();
  }

  static BudgetIncludeList includeList({
    _isd.WhereExpressionBuilder<BudgetTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<BudgetTable>? orderBy,
    _isd.OrderByListBuilder<BudgetTable>? orderByList,
    BudgetInclude? include,
  }) {
    return BudgetIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Budget.t),
      orderByList: orderByList?.call(Budget.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BudgetImpl extends Budget {
  _BudgetImpl({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required _isc.UuidValue categoryId,
    required int amountMinor,
  }) : super._(
         id: id,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
         authUserId: authUserId,
         categoryId: categoryId,
         amountMinor: amountMinor,
       );

  /// Returns a shallow copy of this [Budget]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Budget copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? categoryId,
    int? amountMinor,
  }) {
    return Budget(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is _isc.UndefinedSentinel
          ? this.deletedAt
          : deletedAt,
      authUserId: authUserId is _isc.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      categoryId: categoryId ?? this.categoryId,
      amountMinor: amountMinor ?? this.amountMinor,
    );
  }
}

class BudgetUpdateTable extends _isd.UpdateTable<BudgetTable> {
  BudgetUpdateTable(super.table);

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

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> categoryId(
    _isc.UuidValue value,
  ) => _isd.ColumnValue(
    table.categoryId,
    value,
  );

  _isd.ColumnValue<int, int> amountMinor(int value) => _isd.ColumnValue(
    table.amountMinor,
    value,
  );
}

class BudgetTable extends _isd.Table<_isc.UuidValue?> {
  BudgetTable({super.tableRelation}) : super(tableName: 'budget') {
    updateTable = BudgetUpdateTable(this);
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
    categoryId = _isd.ColumnUuid(
      'categoryId',
      this,
    );
    amountMinor = _isd.ColumnInt(
      'amountMinor',
      this,
    );
  }

  late final BudgetUpdateTable updateTable;

  late final _isd.ColumnDateTime createdAt;

  late final _isd.ColumnDateTime updatedAt;

  late final _isd.ColumnDateTime deletedAt;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  late final _isd.ColumnUuid authUserId;

  /// A budget is meaningless without its category.
  late final _isd.ColumnUuid categoryId;

  /// Minor units of the user's base currency.
  late final _isd.ColumnInt amountMinor;

  @override
  List<_isd.Column> get columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    authUserId,
    categoryId,
    amountMinor,
  ];
}

class BudgetInclude extends _isd.IncludeObject {
  BudgetInclude._();

  @override
  Map<String, _isd.Include?> get includes => {};

  @override
  _isd.Table<_isc.UuidValue?> get table => Budget.t;
}

class BudgetIncludeList extends _isd.IncludeList {
  BudgetIncludeList._({
    _isd.WhereExpressionBuilder<BudgetTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Budget.t);
  }

  @override
  Map<String, _isd.Include?> get includes => include?.includes ?? {};

  @override
  _isd.Table<_isc.UuidValue?> get table => Budget.t;
}

class BudgetRepository {
  const BudgetRepository._();

  /// Returns a list of [Budget]s matching the given query parameters.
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
  Future<List<Budget>> find(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<BudgetTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<BudgetTable>? orderBy,
    _isd.OrderByListBuilder<BudgetTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Budget>(
      where: where?.call(Budget.t),
      orderBy: orderBy?.call(Budget.t),
      orderByList: orderByList?.call(Budget.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Budget]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Budget.t`.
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
  _ida.Stream<List<Budget>> watch(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<BudgetTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<BudgetTable>? orderBy,
    _isd.OrderByListBuilder<BudgetTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_isd.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Budget>(
      where: where?.call(Budget.t),
      orderBy: orderBy?.call(Budget.t),
      orderByList: orderByList?.call(Budget.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Budget] matching the given query parameters.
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
  Future<Budget?> findFirstRow(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<BudgetTable>? where,
    int? offset,
    _isd.OrderByBuilder<BudgetTable>? orderBy,
    _isd.OrderByListBuilder<BudgetTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Budget>(
      where: where?.call(Budget.t),
      orderBy: orderBy?.call(Budget.t),
      orderByList: orderByList?.call(Budget.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Budget] by its [id] or null if no such row exists.
  Future<Budget?> findById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Budget>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Budget]s in the list and returns the inserted rows.
  ///
  /// The returned [Budget]s will have their `id` fields set.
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
  Future<List<Budget>> insert(
    _isd.DatabaseSession session,
    List<Budget> rows, {
    _isd.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Budget>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Budget] and returns the inserted row.
  ///
  /// The returned [Budget] will have its `id` field set.
  Future<Budget> insertRow(
    _isd.DatabaseSession session,
    Budget row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.insertRow<Budget>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Budget]s in the list and returns the resulting rows.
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
  /// The returned [Budget]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Budget>> upsert(
    _isd.DatabaseSession session,
    List<Budget> rows, {
    required _isd.ColumnSelections<BudgetTable> conflictColumns,
    _isd.ColumnSelections<BudgetTable>? updateColumns,
    _isd.WhereExpressionBuilder<BudgetTable>? updateWhere,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Budget>(
      rows,
      conflictColumns: conflictColumns(Budget.t),
      updateColumns: updateColumns?.call(Budget.t),
      updateWhere: updateWhere?.call(Budget.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Budget] and returns the resulting row.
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
  /// The returned [Budget] will have its `id` field set.
  Future<Budget?> upsertRow(
    _isd.DatabaseSession session,
    Budget row, {
    required _isd.ColumnSelections<BudgetTable> conflictColumns,
    _isd.ColumnSelections<BudgetTable>? updateColumns,
    _isd.WhereExpressionBuilder<BudgetTable>? updateWhere,
    _isd.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Budget>(
      row,
      conflictColumns: conflictColumns(Budget.t),
      updateColumns: updateColumns?.call(Budget.t),
      updateWhere: updateWhere?.call(Budget.t),
      transaction: transaction,
    );
  }

  /// Updates all [Budget]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Budget>> update(
    _isd.DatabaseSession session,
    List<Budget> rows, {
    _isd.ColumnSelections<BudgetTable>? columns,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Budget>(
      rows,
      columns: columns?.call(Budget.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Budget]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Budget> updateRow(
    _isd.DatabaseSession session,
    Budget row, {
    _isd.ColumnSelections<BudgetTable>? columns,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateRow<Budget>(
      row,
      columns: columns?.call(Budget.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Budget] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Budget?> updateById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    required _isd.ColumnValueListBuilder<BudgetUpdateTable> columnValues,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateById<Budget>(
      id,
      columnValues: columnValues(Budget.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Budget]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Budget>> updateWhere(
    _isd.DatabaseSession session, {
    required _isd.ColumnValueListBuilder<BudgetUpdateTable> columnValues,
    required _isd.WhereExpressionBuilder<BudgetTable> where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<BudgetTable>? orderBy,
    _isd.OrderByListBuilder<BudgetTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Budget>(
      columnValues: columnValues(Budget.t.updateTable),
      where: where(Budget.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Budget.t),
      orderByList: orderByList?.call(Budget.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Budget]s in the list and returns the deleted rows.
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
  Future<List<Budget>> delete(
    _isd.DatabaseSession session,
    List<Budget> rows, {
    _isd.OrderByBuilder<BudgetTable>? orderBy,
    _isd.OrderByListBuilder<BudgetTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Budget>(
      rows,
      orderBy: orderBy?.call(Budget.t),
      orderByList: orderByList?.call(Budget.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Budget].
  Future<Budget> deleteRow(
    _isd.DatabaseSession session,
    Budget row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Budget>(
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
  Future<List<Budget>> deleteWhere(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<BudgetTable> where,
    _isd.OrderByBuilder<BudgetTable>? orderBy,
    _isd.OrderByListBuilder<BudgetTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Budget>(
      where: where(Budget.t),
      orderBy: orderBy?.call(Budget.t),
      orderByList: orderByList?.call(Budget.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<BudgetTable>? where,
    int? limit,
    _isd.Transaction? transaction,
  }) async {
    return session.db.count<Budget>(
      where: where?.call(Budget.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Budget] rows matching the [where] expression.
  Future<void> lockRows(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<BudgetTable> where,
    required _isd.LockMode lockMode,
    required _isd.Transaction transaction,
    _isd.LockBehavior lockBehavior = _isd.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Budget>(
      where: where(Budget.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
