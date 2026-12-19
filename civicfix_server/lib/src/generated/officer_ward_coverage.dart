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
import 'package:serverpod/serverpod.dart' as _is;

abstract class OfficerWardCoverage
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  OfficerWardCoverage._({
    this.id,
    required this.officerId,
    required this.wardId,
    bool? isPrimary,
    DateTime? createdAt,
  }) : isPrimary = isPrimary ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory OfficerWardCoverage({
    int? id,
    required int officerId,
    required int wardId,
    bool? isPrimary,
    DateTime? createdAt,
  }) = _OfficerWardCoverageImpl;

  factory OfficerWardCoverage.fromJson(Map<String, dynamic> jsonSerialization) {
    return OfficerWardCoverage(
      id: jsonSerialization['id'] as int?,
      officerId: jsonSerialization['officerId'] as int,
      wardId: jsonSerialization['wardId'] as int,
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = OfficerWardCoverageTable();

  static const db = OfficerWardCoverageRepository._();

  @override
  int? id;

  int officerId;

  int wardId;

  bool isPrimary;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OfficerWardCoverage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OfficerWardCoverage copyWith({
    int? id,
    int? officerId,
    int? wardId,
    bool? isPrimary,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OfficerWardCoverage',
      if (id != null) 'id': id,
      'officerId': officerId,
      'wardId': wardId,
      'isPrimary': isPrimary,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OfficerWardCoverage',
      if (id != null) 'id': id,
      'officerId': officerId,
      'wardId': wardId,
      'isPrimary': isPrimary,
      'createdAt': createdAt.toJson(),
    };
  }

  static OfficerWardCoverageInclude include() {
    return OfficerWardCoverageInclude._();
  }

  static OfficerWardCoverageIncludeList includeList({
    _is.WhereExpressionBuilder<OfficerWardCoverageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfficerWardCoverageTable>? orderBy,
    _is.OrderByListBuilder<OfficerWardCoverageTable>? orderByList,
    OfficerWardCoverageInclude? include,
  }) {
    return OfficerWardCoverageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OfficerWardCoverage.t),
      orderByList: orderByList?.call(OfficerWardCoverage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfficerWardCoverageImpl extends OfficerWardCoverage {
  _OfficerWardCoverageImpl({
    int? id,
    required int officerId,
    required int wardId,
    bool? isPrimary,
    DateTime? createdAt,
  }) : super._(
         id: id,
         officerId: officerId,
         wardId: wardId,
         isPrimary: isPrimary,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OfficerWardCoverage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OfficerWardCoverage copyWith({
    Object? id = _Undefined,
    int? officerId,
    int? wardId,
    bool? isPrimary,
    DateTime? createdAt,
  }) {
    return OfficerWardCoverage(
      id: id is int? ? id : this.id,
      officerId: officerId ?? this.officerId,
      wardId: wardId ?? this.wardId,
      isPrimary: isPrimary ?? this.isPrimary,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class OfficerWardCoverageUpdateTable
    extends _is.UpdateTable<OfficerWardCoverageTable> {
  OfficerWardCoverageUpdateTable(super.table);

  _is.ColumnValue<int, int> officerId(int value) => _is.ColumnValue(
    table.officerId,
    value,
  );

  _is.ColumnValue<int, int> wardId(int value) => _is.ColumnValue(
    table.wardId,
    value,
  );

  _is.ColumnValue<bool, bool> isPrimary(bool value) => _is.ColumnValue(
    table.isPrimary,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class OfficerWardCoverageTable extends _is.Table<int?> {
  OfficerWardCoverageTable({super.tableRelation})
    : super(tableName: 'officer_ward_coverage') {
    updateTable = OfficerWardCoverageUpdateTable(this);
    officerId = _is.ColumnInt(
      'officerId',
      this,
    );
    wardId = _is.ColumnInt(
      'wardId',
      this,
    );
    isPrimary = _is.ColumnBool(
      'isPrimary',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final OfficerWardCoverageUpdateTable updateTable;

  late final _is.ColumnInt officerId;

  late final _is.ColumnInt wardId;

  late final _is.ColumnBool isPrimary;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    officerId,
    wardId,
    isPrimary,
    createdAt,
  ];
}

class OfficerWardCoverageInclude extends _is.IncludeObject {
  OfficerWardCoverageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => OfficerWardCoverage.t;
}

class OfficerWardCoverageIncludeList extends _is.IncludeList {
  OfficerWardCoverageIncludeList._({
    _is.WhereExpressionBuilder<OfficerWardCoverageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OfficerWardCoverage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OfficerWardCoverage.t;
}

class OfficerWardCoverageRepository {
  const OfficerWardCoverageRepository._();

  /// Returns a list of [OfficerWardCoverage]s matching the given query parameters.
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
  Future<List<OfficerWardCoverage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfficerWardCoverageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfficerWardCoverageTable>? orderBy,
    _is.OrderByListBuilder<OfficerWardCoverageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OfficerWardCoverage>(
      where: where?.call(OfficerWardCoverage.t),
      orderBy: orderBy?.call(OfficerWardCoverage.t),
      orderByList: orderByList?.call(OfficerWardCoverage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OfficerWardCoverage]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `OfficerWardCoverage.t`.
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
  _ida.Stream<List<OfficerWardCoverage>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfficerWardCoverageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfficerWardCoverageTable>? orderBy,
    _is.OrderByListBuilder<OfficerWardCoverageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OfficerWardCoverage>(
      where: where?.call(OfficerWardCoverage.t),
      orderBy: orderBy?.call(OfficerWardCoverage.t),
      orderByList: orderByList?.call(OfficerWardCoverage.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OfficerWardCoverage] matching the given query parameters.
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
  Future<OfficerWardCoverage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfficerWardCoverageTable>? where,
    int? offset,
    _is.OrderByBuilder<OfficerWardCoverageTable>? orderBy,
    _is.OrderByListBuilder<OfficerWardCoverageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OfficerWardCoverage>(
      where: where?.call(OfficerWardCoverage.t),
      orderBy: orderBy?.call(OfficerWardCoverage.t),
      orderByList: orderByList?.call(OfficerWardCoverage.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OfficerWardCoverage] by its [id] or null if no such row exists.
  Future<OfficerWardCoverage?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OfficerWardCoverage>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OfficerWardCoverage]s in the list and returns the inserted rows.
  ///
  /// The returned [OfficerWardCoverage]s will have their `id` fields set.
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
  Future<List<OfficerWardCoverage>> insert(
    _is.DatabaseSession session,
    List<OfficerWardCoverage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OfficerWardCoverage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OfficerWardCoverage] and returns the inserted row.
  ///
  /// The returned [OfficerWardCoverage] will have its `id` field set.
  Future<OfficerWardCoverage> insertRow(
    _is.DatabaseSession session,
    OfficerWardCoverage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OfficerWardCoverage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OfficerWardCoverage]s in the list and returns the resulting rows.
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
  /// The returned [OfficerWardCoverage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OfficerWardCoverage>> upsert(
    _is.DatabaseSession session,
    List<OfficerWardCoverage> rows, {
    required _is.ColumnSelections<OfficerWardCoverageTable> conflictColumns,
    _is.ColumnSelections<OfficerWardCoverageTable>? updateColumns,
    _is.WhereExpressionBuilder<OfficerWardCoverageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OfficerWardCoverage>(
      rows,
      conflictColumns: conflictColumns(OfficerWardCoverage.t),
      updateColumns: updateColumns?.call(OfficerWardCoverage.t),
      updateWhere: updateWhere?.call(OfficerWardCoverage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OfficerWardCoverage] and returns the resulting row.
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
  /// The returned [OfficerWardCoverage] will have its `id` field set.
  Future<OfficerWardCoverage?> upsertRow(
    _is.DatabaseSession session,
    OfficerWardCoverage row, {
    required _is.ColumnSelections<OfficerWardCoverageTable> conflictColumns,
    _is.ColumnSelections<OfficerWardCoverageTable>? updateColumns,
    _is.WhereExpressionBuilder<OfficerWardCoverageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OfficerWardCoverage>(
      row,
      conflictColumns: conflictColumns(OfficerWardCoverage.t),
      updateColumns: updateColumns?.call(OfficerWardCoverage.t),
      updateWhere: updateWhere?.call(OfficerWardCoverage.t),
      transaction: transaction,
    );
  }

  /// Updates all [OfficerWardCoverage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OfficerWardCoverage>> update(
    _is.DatabaseSession session,
    List<OfficerWardCoverage> rows, {
    _is.ColumnSelections<OfficerWardCoverageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OfficerWardCoverage>(
      rows,
      columns: columns?.call(OfficerWardCoverage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OfficerWardCoverage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OfficerWardCoverage> updateRow(
    _is.DatabaseSession session,
    OfficerWardCoverage row, {
    _is.ColumnSelections<OfficerWardCoverageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OfficerWardCoverage>(
      row,
      columns: columns?.call(OfficerWardCoverage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OfficerWardCoverage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OfficerWardCoverage?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OfficerWardCoverageUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OfficerWardCoverage>(
      id,
      columnValues: columnValues(OfficerWardCoverage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OfficerWardCoverage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OfficerWardCoverage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OfficerWardCoverageUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OfficerWardCoverageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfficerWardCoverageTable>? orderBy,
    _is.OrderByListBuilder<OfficerWardCoverageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OfficerWardCoverage>(
      columnValues: columnValues(OfficerWardCoverage.t.updateTable),
      where: where(OfficerWardCoverage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OfficerWardCoverage.t),
      orderByList: orderByList?.call(OfficerWardCoverage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OfficerWardCoverage]s in the list and returns the deleted rows.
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
  Future<List<OfficerWardCoverage>> delete(
    _is.DatabaseSession session,
    List<OfficerWardCoverage> rows, {
    _is.OrderByBuilder<OfficerWardCoverageTable>? orderBy,
    _is.OrderByListBuilder<OfficerWardCoverageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OfficerWardCoverage>(
      rows,
      orderBy: orderBy?.call(OfficerWardCoverage.t),
      orderByList: orderByList?.call(OfficerWardCoverage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OfficerWardCoverage].
  Future<OfficerWardCoverage> deleteRow(
    _is.DatabaseSession session,
    OfficerWardCoverage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OfficerWardCoverage>(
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
  Future<List<OfficerWardCoverage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OfficerWardCoverageTable> where,
    _is.OrderByBuilder<OfficerWardCoverageTable>? orderBy,
    _is.OrderByListBuilder<OfficerWardCoverageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OfficerWardCoverage>(
      where: where(OfficerWardCoverage.t),
      orderBy: orderBy?.call(OfficerWardCoverage.t),
      orderByList: orderByList?.call(OfficerWardCoverage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfficerWardCoverageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OfficerWardCoverage>(
      where: where?.call(OfficerWardCoverage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OfficerWardCoverage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OfficerWardCoverageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OfficerWardCoverage>(
      where: where(OfficerWardCoverage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
