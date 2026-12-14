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
import '../categories/category_kind.dart' as _itgpqgbk;
import '../protocol.dart' as _iv35mfmj;

/// A transaction category (e.g. Groceries, Salary). Seeded with defaults on
/// first-run bootstrap; archived instead of deleted once used.
abstract class Category extends _iv35mfmj.Base
    implements _isd.TableRow<_isc.UuidValue?>, _isc.ProtocolSerialization {
  Category._({
    this.id,
    super.createdAt,
    super.updatedAt,
    super.deletedAt,
    this.authUserId,
    required this.name,
    required this.iconId,
    required this.kind,
    required this.sortOrder,
    required this.archived,
  });

  factory Category({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required String name,
    required String iconId,
    required _itgpqgbk.CategoryKind kind,
    required int sortOrder,
    required bool archived,
  }) = _CategoryImpl;

  factory Category.fromJson(Map<String, dynamic> jsonSerialization) {
    return Category(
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
      name: jsonSerialization['name'] as String,
      iconId: jsonSerialization['iconId'] as String,
      kind: _itgpqgbk.CategoryKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      sortOrder: jsonSerialization['sortOrder'] as int,
      archived: _isc.BoolJsonExtension.fromJson(jsonSerialization['archived']),
    );
  }

  static final t = CategoryTable();

  static const db = CategoryRepository._();

  @override
  _isc.UuidValue? id;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  _isc.UuidValue? authUserId;

  String name;

  /// Key into the app's icon map (Flutter side).
  String iconId;

  _itgpqgbk.CategoryKind kind;

  int sortOrder;

  bool archived;

  @override
  _isd.Table<_isc.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Category]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  Category copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    String? name,
    String? iconId,
    _itgpqgbk.CategoryKind? kind,
    int? sortOrder,
    bool? archived,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Category',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'name': name,
      'iconId': iconId,
      'kind': kind.toJson(),
      'sortOrder': sortOrder,
      'archived': archived,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Category',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'name': name,
      'iconId': iconId,
      'kind': kind.toJson(),
      'sortOrder': sortOrder,
      'archived': archived,
    };
  }

  static CategoryInclude include() {
    return CategoryInclude._();
  }

  static CategoryIncludeList includeList({
    _isd.WhereExpressionBuilder<CategoryTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<CategoryTable>? orderBy,
    _isd.OrderByListBuilder<CategoryTable>? orderByList,
    CategoryInclude? include,
  }) {
    return CategoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Category.t),
      orderByList: orderByList?.call(Category.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CategoryImpl extends Category {
  _CategoryImpl({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required String name,
    required String iconId,
    required _itgpqgbk.CategoryKind kind,
    required int sortOrder,
    required bool archived,
  }) : super._(
         id: id,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
         authUserId: authUserId,
         name: name,
         iconId: iconId,
         kind: kind,
         sortOrder: sortOrder,
         archived: archived,
       );

  /// Returns a shallow copy of this [Category]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Category copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    String? name,
    String? iconId,
    _itgpqgbk.CategoryKind? kind,
    int? sortOrder,
    bool? archived,
  }) {
    return Category(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is _isc.UndefinedSentinel
          ? this.deletedAt
          : deletedAt,
      authUserId: authUserId is _isc.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      name: name ?? this.name,
      iconId: iconId ?? this.iconId,
      kind: kind ?? this.kind,
      sortOrder: sortOrder ?? this.sortOrder,
      archived: archived ?? this.archived,
    );
  }
}

class CategoryUpdateTable extends _isd.UpdateTable<CategoryTable> {
  CategoryUpdateTable(super.table);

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

  _isd.ColumnValue<String, String> name(String value) => _isd.ColumnValue(
    table.name,
    value,
  );

  _isd.ColumnValue<String, String> iconId(String value) => _isd.ColumnValue(
    table.iconId,
    value,
  );

  _isd.ColumnValue<_itgpqgbk.CategoryKind, _itgpqgbk.CategoryKind> kind(
    _itgpqgbk.CategoryKind value,
  ) => _isd.ColumnValue(
    table.kind,
    value,
  );

  _isd.ColumnValue<int, int> sortOrder(int value) => _isd.ColumnValue(
    table.sortOrder,
    value,
  );

  _isd.ColumnValue<bool, bool> archived(bool value) => _isd.ColumnValue(
    table.archived,
    value,
  );
}

class CategoryTable extends _isd.Table<_isc.UuidValue?> {
  CategoryTable({super.tableRelation}) : super(tableName: 'category') {
    updateTable = CategoryUpdateTable(this);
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
    name = _isd.ColumnString(
      'name',
      this,
    );
    iconId = _isd.ColumnString(
      'iconId',
      this,
    );
    kind = _isd.ColumnEnum(
      'kind',
      this,
      _isd.EnumSerialization.byName,
    );
    sortOrder = _isd.ColumnInt(
      'sortOrder',
      this,
    );
    archived = _isd.ColumnBool(
      'archived',
      this,
    );
  }

  late final CategoryUpdateTable updateTable;

  late final _isd.ColumnDateTime createdAt;

  late final _isd.ColumnDateTime updatedAt;

  late final _isd.ColumnDateTime deletedAt;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  late final _isd.ColumnUuid authUserId;

  late final _isd.ColumnString name;

  /// Key into the app's icon map (Flutter side).
  late final _isd.ColumnString iconId;

  late final _isd.ColumnEnum<_itgpqgbk.CategoryKind> kind;

  late final _isd.ColumnInt sortOrder;

  late final _isd.ColumnBool archived;

  @override
  List<_isd.Column> get columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    authUserId,
    name,
    iconId,
    kind,
    sortOrder,
    archived,
  ];
}

class CategoryInclude extends _isd.IncludeObject {
  CategoryInclude._();

  @override
  Map<String, _isd.Include?> get includes => {};

  @override
  _isd.Table<_isc.UuidValue?> get table => Category.t;
}

class CategoryIncludeList extends _isd.IncludeList {
  CategoryIncludeList._({
    _isd.WhereExpressionBuilder<CategoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Category.t);
  }

  @override
  Map<String, _isd.Include?> get includes => include?.includes ?? {};

  @override
  _isd.Table<_isc.UuidValue?> get table => Category.t;
}

class CategoryRepository {
  const CategoryRepository._();

  /// Returns a list of [Category]s matching the given query parameters.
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
  Future<List<Category>> find(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<CategoryTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<CategoryTable>? orderBy,
    _isd.OrderByListBuilder<CategoryTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Category>(
      where: where?.call(Category.t),
      orderBy: orderBy?.call(Category.t),
      orderByList: orderByList?.call(Category.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Category]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Category.t`.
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
  _ida.Stream<List<Category>> watch(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<CategoryTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<CategoryTable>? orderBy,
    _isd.OrderByListBuilder<CategoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_isd.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Category>(
      where: where?.call(Category.t),
      orderBy: orderBy?.call(Category.t),
      orderByList: orderByList?.call(Category.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Category] matching the given query parameters.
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
  Future<Category?> findFirstRow(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<CategoryTable>? where,
    int? offset,
    _isd.OrderByBuilder<CategoryTable>? orderBy,
    _isd.OrderByListBuilder<CategoryTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Category>(
      where: where?.call(Category.t),
      orderBy: orderBy?.call(Category.t),
      orderByList: orderByList?.call(Category.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Category] by its [id] or null if no such row exists.
  Future<Category?> findById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Category>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Category]s in the list and returns the inserted rows.
  ///
  /// The returned [Category]s will have their `id` fields set.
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
  Future<List<Category>> insert(
    _isd.DatabaseSession session,
    List<Category> rows, {
    _isd.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Category>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Category] and returns the inserted row.
  ///
  /// The returned [Category] will have its `id` field set.
  Future<Category> insertRow(
    _isd.DatabaseSession session,
    Category row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.insertRow<Category>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Category]s in the list and returns the resulting rows.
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
  /// The returned [Category]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Category>> upsert(
    _isd.DatabaseSession session,
    List<Category> rows, {
    required _isd.ColumnSelections<CategoryTable> conflictColumns,
    _isd.ColumnSelections<CategoryTable>? updateColumns,
    _isd.WhereExpressionBuilder<CategoryTable>? updateWhere,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Category>(
      rows,
      conflictColumns: conflictColumns(Category.t),
      updateColumns: updateColumns?.call(Category.t),
      updateWhere: updateWhere?.call(Category.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Category] and returns the resulting row.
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
  /// The returned [Category] will have its `id` field set.
  Future<Category?> upsertRow(
    _isd.DatabaseSession session,
    Category row, {
    required _isd.ColumnSelections<CategoryTable> conflictColumns,
    _isd.ColumnSelections<CategoryTable>? updateColumns,
    _isd.WhereExpressionBuilder<CategoryTable>? updateWhere,
    _isd.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Category>(
      row,
      conflictColumns: conflictColumns(Category.t),
      updateColumns: updateColumns?.call(Category.t),
      updateWhere: updateWhere?.call(Category.t),
      transaction: transaction,
    );
  }

  /// Updates all [Category]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Category>> update(
    _isd.DatabaseSession session,
    List<Category> rows, {
    _isd.ColumnSelections<CategoryTable>? columns,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Category>(
      rows,
      columns: columns?.call(Category.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Category]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Category> updateRow(
    _isd.DatabaseSession session,
    Category row, {
    _isd.ColumnSelections<CategoryTable>? columns,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateRow<Category>(
      row,
      columns: columns?.call(Category.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Category] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Category?> updateById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    required _isd.ColumnValueListBuilder<CategoryUpdateTable> columnValues,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateById<Category>(
      id,
      columnValues: columnValues(Category.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Category]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Category>> updateWhere(
    _isd.DatabaseSession session, {
    required _isd.ColumnValueListBuilder<CategoryUpdateTable> columnValues,
    required _isd.WhereExpressionBuilder<CategoryTable> where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<CategoryTable>? orderBy,
    _isd.OrderByListBuilder<CategoryTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Category>(
      columnValues: columnValues(Category.t.updateTable),
      where: where(Category.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Category.t),
      orderByList: orderByList?.call(Category.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Category]s in the list and returns the deleted rows.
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
  Future<List<Category>> delete(
    _isd.DatabaseSession session,
    List<Category> rows, {
    _isd.OrderByBuilder<CategoryTable>? orderBy,
    _isd.OrderByListBuilder<CategoryTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Category>(
      rows,
      orderBy: orderBy?.call(Category.t),
      orderByList: orderByList?.call(Category.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Category].
  Future<Category> deleteRow(
    _isd.DatabaseSession session,
    Category row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Category>(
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
  Future<List<Category>> deleteWhere(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<CategoryTable> where,
    _isd.OrderByBuilder<CategoryTable>? orderBy,
    _isd.OrderByListBuilder<CategoryTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Category>(
      where: where(Category.t),
      orderBy: orderBy?.call(Category.t),
      orderByList: orderByList?.call(Category.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<CategoryTable>? where,
    int? limit,
    _isd.Transaction? transaction,
  }) async {
    return session.db.count<Category>(
      where: where?.call(Category.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Category] rows matching the [where] expression.
  Future<void> lockRows(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<CategoryTable> where,
    required _isd.LockMode lockMode,
    required _isd.Transaction transaction,
    _isd.LockBehavior lockBehavior = _isd.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Category>(
      where: where(Category.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
