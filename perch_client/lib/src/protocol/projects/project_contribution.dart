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

/// Money put toward a Project. Standalone by default; optionally linked to
/// the MoneyTransaction that funded it.
abstract class ProjectContribution extends _iv35mfmj.Base
    implements _isd.TableRow<_isc.UuidValue?>, _isc.ProtocolSerialization {
  ProjectContribution._({
    this.id,
    super.createdAt,
    super.updatedAt,
    super.deletedAt,
    this.authUserId,
    required this.projectId,
    required this.amountMinor,
    required this.date,
    this.note,
    this.transactionId,
  });

  factory ProjectContribution({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required _isc.UuidValue projectId,
    required int amountMinor,
    required DateTime date,
    String? note,
    _isc.UuidValue? transactionId,
  }) = _ProjectContributionImpl;

  factory ProjectContribution.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectContribution(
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
      projectId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['projectId'],
      ),
      amountMinor: jsonSerialization['amountMinor'] as int,
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      note: jsonSerialization['note'] as String?,
      transactionId: jsonSerialization['transactionId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['transactionId'],
            ),
    );
  }

  static final t = ProjectContributionTable();

  static const db = ProjectContributionRepository._();

  @override
  _isc.UuidValue? id;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  _isc.UuidValue? authUserId;

  /// A contribution is meaningless without its project.
  _isc.UuidValue projectId;

  /// Minor units of the user's base currency.
  int amountMinor;

  DateTime date;

  String? note;

  /// Soft pointer to the funding ledger entry, when linked.
  _isc.UuidValue? transactionId;

  @override
  _isd.Table<_isc.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ProjectContribution]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  ProjectContribution copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? projectId,
    int? amountMinor,
    DateTime? date,
    String? note,
    _isc.UuidValue? transactionId = const _isc.$UndefinedUuidValue(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectContribution',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'projectId': projectId.toJson(),
      'amountMinor': amountMinor,
      'date': date.toJson(),
      if (note != null) 'note': note,
      if (transactionId != null) 'transactionId': transactionId?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectContribution',
      if (id != null) 'id': id?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'projectId': projectId.toJson(),
      'amountMinor': amountMinor,
      'date': date.toJson(),
      if (note != null) 'note': note,
      if (transactionId != null) 'transactionId': transactionId?.toJson(),
    };
  }

  static ProjectContributionInclude include() {
    return ProjectContributionInclude._();
  }

  static ProjectContributionIncludeList includeList({
    _isd.WhereExpressionBuilder<ProjectContributionTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<ProjectContributionTable>? orderBy,
    _isd.OrderByListBuilder<ProjectContributionTable>? orderByList,
    ProjectContributionInclude? include,
  }) {
    return ProjectContributionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectContributionImpl extends ProjectContribution {
  _ProjectContributionImpl({
    _isc.UuidValue? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    _isc.UuidValue? authUserId,
    required _isc.UuidValue projectId,
    required int amountMinor,
    required DateTime date,
    String? note,
    _isc.UuidValue? transactionId,
  }) : super._(
         id: id,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
         authUserId: authUserId,
         projectId: projectId,
         amountMinor: amountMinor,
         date: date,
         note: note,
         transactionId: transactionId,
       );

  /// Returns a shallow copy of this [ProjectContribution]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectContribution copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt = const _isc.$UndefinedDateTime(),
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? projectId,
    int? amountMinor,
    DateTime? date,
    Object? note = _Undefined,
    _isc.UuidValue? transactionId = const _isc.$UndefinedUuidValue(),
  }) {
    return ProjectContribution(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is _isc.UndefinedSentinel
          ? this.deletedAt
          : deletedAt,
      authUserId: authUserId is _isc.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      projectId: projectId ?? this.projectId,
      amountMinor: amountMinor ?? this.amountMinor,
      date: date ?? this.date,
      note: note is String? ? note : this.note,
      transactionId: transactionId is _isc.UndefinedSentinel
          ? this.transactionId
          : transactionId,
    );
  }
}

class ProjectContributionUpdateTable
    extends _isd.UpdateTable<ProjectContributionTable> {
  ProjectContributionUpdateTable(super.table);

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

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> projectId(
    _isc.UuidValue value,
  ) => _isd.ColumnValue(
    table.projectId,
    value,
  );

  _isd.ColumnValue<int, int> amountMinor(int value) => _isd.ColumnValue(
    table.amountMinor,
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

  _isd.ColumnValue<_isc.UuidValue, _isc.UuidValue> transactionId(
    _isc.UuidValue? value,
  ) => _isd.ColumnValue(
    table.transactionId,
    value,
  );
}

class ProjectContributionTable extends _isd.Table<_isc.UuidValue?> {
  ProjectContributionTable({super.tableRelation})
    : super(tableName: 'project_contribution') {
    updateTable = ProjectContributionUpdateTable(this);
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
    projectId = _isd.ColumnUuid(
      'projectId',
      this,
    );
    amountMinor = _isd.ColumnInt(
      'amountMinor',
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
    transactionId = _isd.ColumnUuid(
      'transactionId',
      this,
    );
  }

  late final ProjectContributionUpdateTable updateTable;

  late final _isd.ColumnDateTime createdAt;

  late final _isd.ColumnDateTime updatedAt;

  late final _isd.ColumnDateTime deletedAt;

  /// Owning user id; null locally in guest mode until adoption assigns it.
  late final _isd.ColumnUuid authUserId;

  /// A contribution is meaningless without its project.
  late final _isd.ColumnUuid projectId;

  /// Minor units of the user's base currency.
  late final _isd.ColumnInt amountMinor;

  late final _isd.ColumnDateTime date;

  late final _isd.ColumnString note;

  /// Soft pointer to the funding ledger entry, when linked.
  late final _isd.ColumnUuid transactionId;

  @override
  List<_isd.Column> get columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    authUserId,
    projectId,
    amountMinor,
    date,
    note,
    transactionId,
  ];
}

class ProjectContributionInclude extends _isd.IncludeObject {
  ProjectContributionInclude._();

  @override
  Map<String, _isd.Include?> get includes => {};

  @override
  _isd.Table<_isc.UuidValue?> get table => ProjectContribution.t;
}

class ProjectContributionIncludeList extends _isd.IncludeList {
  ProjectContributionIncludeList._({
    _isd.WhereExpressionBuilder<ProjectContributionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectContribution.t);
  }

  @override
  Map<String, _isd.Include?> get includes => include?.includes ?? {};

  @override
  _isd.Table<_isc.UuidValue?> get table => ProjectContribution.t;
}

class ProjectContributionRepository {
  const ProjectContributionRepository._();

  /// Returns a list of [ProjectContribution]s matching the given query parameters.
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
  Future<List<ProjectContribution>> find(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<ProjectContributionTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<ProjectContributionTable>? orderBy,
    _isd.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectContribution>(
      where: where?.call(ProjectContribution.t),
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProjectContribution]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProjectContribution.t`.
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
  _ida.Stream<List<ProjectContribution>> watch(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<ProjectContributionTable>? where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<ProjectContributionTable>? orderBy,
    _isd.OrderByListBuilder<ProjectContributionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_isd.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProjectContribution>(
      where: where?.call(ProjectContribution.t),
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProjectContribution] matching the given query parameters.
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
  Future<ProjectContribution?> findFirstRow(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<ProjectContributionTable>? where,
    int? offset,
    _isd.OrderByBuilder<ProjectContributionTable>? orderBy,
    _isd.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectContribution>(
      where: where?.call(ProjectContribution.t),
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectContribution] by its [id] or null if no such row exists.
  Future<ProjectContribution?> findById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    _isd.Transaction? transaction,
    _isd.LockMode? lockMode,
    _isd.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectContribution>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectContribution]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectContribution]s will have their `id` fields set.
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
  Future<List<ProjectContribution>> insert(
    _isd.DatabaseSession session,
    List<ProjectContribution> rows, {
    _isd.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectContribution>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectContribution] and returns the inserted row.
  ///
  /// The returned [ProjectContribution] will have its `id` field set.
  Future<ProjectContribution> insertRow(
    _isd.DatabaseSession session,
    ProjectContribution row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectContribution>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectContribution]s in the list and returns the resulting rows.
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
  /// The returned [ProjectContribution]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectContribution>> upsert(
    _isd.DatabaseSession session,
    List<ProjectContribution> rows, {
    required _isd.ColumnSelections<ProjectContributionTable> conflictColumns,
    _isd.ColumnSelections<ProjectContributionTable>? updateColumns,
    _isd.WhereExpressionBuilder<ProjectContributionTable>? updateWhere,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectContribution>(
      rows,
      conflictColumns: conflictColumns(ProjectContribution.t),
      updateColumns: updateColumns?.call(ProjectContribution.t),
      updateWhere: updateWhere?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectContribution] and returns the resulting row.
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
  /// The returned [ProjectContribution] will have its `id` field set.
  Future<ProjectContribution?> upsertRow(
    _isd.DatabaseSession session,
    ProjectContribution row, {
    required _isd.ColumnSelections<ProjectContributionTable> conflictColumns,
    _isd.ColumnSelections<ProjectContributionTable>? updateColumns,
    _isd.WhereExpressionBuilder<ProjectContributionTable>? updateWhere,
    _isd.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectContribution>(
      row,
      conflictColumns: conflictColumns(ProjectContribution.t),
      updateColumns: updateColumns?.call(ProjectContribution.t),
      updateWhere: updateWhere?.call(ProjectContribution.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectContribution]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectContribution>> update(
    _isd.DatabaseSession session,
    List<ProjectContribution> rows, {
    _isd.ColumnSelections<ProjectContributionTable>? columns,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectContribution>(
      rows,
      columns: columns?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectContribution]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectContribution> updateRow(
    _isd.DatabaseSession session,
    ProjectContribution row, {
    _isd.ColumnSelections<ProjectContributionTable>? columns,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectContribution>(
      row,
      columns: columns?.call(ProjectContribution.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectContribution] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectContribution?> updateById(
    _isd.DatabaseSession session,
    _isc.UuidValue id, {
    required _isd.ColumnValueListBuilder<ProjectContributionUpdateTable>
    columnValues,
    _isd.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectContribution>(
      id,
      columnValues: columnValues(ProjectContribution.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectContribution]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectContribution>> updateWhere(
    _isd.DatabaseSession session, {
    required _isd.ColumnValueListBuilder<ProjectContributionUpdateTable>
    columnValues,
    required _isd.WhereExpressionBuilder<ProjectContributionTable> where,
    int? limit,
    int? offset,
    _isd.OrderByBuilder<ProjectContributionTable>? orderBy,
    _isd.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectContribution>(
      columnValues: columnValues(ProjectContribution.t.updateTable),
      where: where(ProjectContribution.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectContribution]s in the list and returns the deleted rows.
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
  Future<List<ProjectContribution>> delete(
    _isd.DatabaseSession session,
    List<ProjectContribution> rows, {
    _isd.OrderByBuilder<ProjectContributionTable>? orderBy,
    _isd.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectContribution>(
      rows,
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectContribution].
  Future<ProjectContribution> deleteRow(
    _isd.DatabaseSession session,
    ProjectContribution row, {
    _isd.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectContribution>(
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
  Future<List<ProjectContribution>> deleteWhere(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<ProjectContributionTable> where,
    _isd.OrderByBuilder<ProjectContributionTable>? orderBy,
    _isd.OrderByListBuilder<ProjectContributionTable>? orderByList,
    _isd.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectContribution>(
      where: where(ProjectContribution.t),
      orderBy: orderBy?.call(ProjectContribution.t),
      orderByList: orderByList?.call(ProjectContribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _isd.DatabaseSession session, {
    _isd.WhereExpressionBuilder<ProjectContributionTable>? where,
    int? limit,
    _isd.Transaction? transaction,
  }) async {
    return session.db.count<ProjectContribution>(
      where: where?.call(ProjectContribution.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectContribution] rows matching the [where] expression.
  Future<void> lockRows(
    _isd.DatabaseSession session, {
    required _isd.WhereExpressionBuilder<ProjectContributionTable> where,
    required _isd.LockMode lockMode,
    required _isd.Transaction transaction,
    _isd.LockBehavior lockBehavior = _isd.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectContribution>(
      where: where(ProjectContribution.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
