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

abstract class AssignmentHistory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AssignmentHistory._({
    this.id,
    required this.complaintId,
    this.previousOfficerId,
    this.newOfficerId,
    required this.assignedByUserIdentifier,
    bool? isManualOverride,
    required this.reason,
    DateTime? timestamp,
  }) : isManualOverride = isManualOverride ?? false,
       timestamp = timestamp ?? DateTime.now();

  factory AssignmentHistory({
    int? id,
    required int complaintId,
    int? previousOfficerId,
    int? newOfficerId,
    required String assignedByUserIdentifier,
    bool? isManualOverride,
    required String reason,
    DateTime? timestamp,
  }) = _AssignmentHistoryImpl;

  factory AssignmentHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssignmentHistory(
      id: jsonSerialization['id'] as int?,
      complaintId: jsonSerialization['complaintId'] as int,
      previousOfficerId: jsonSerialization['previousOfficerId'] as int?,
      newOfficerId: jsonSerialization['newOfficerId'] as int?,
      assignedByUserIdentifier:
          jsonSerialization['assignedByUserIdentifier'] as String,
      isManualOverride: jsonSerialization['isManualOverride'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isManualOverride'],
            ),
      reason: jsonSerialization['reason'] as String,
      timestamp: jsonSerialization['timestamp'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['timestamp']),
    );
  }

  static final t = AssignmentHistoryTable();

  static const db = AssignmentHistoryRepository._();

  @override
  int? id;

  int complaintId;

  int? previousOfficerId;

  int? newOfficerId;

  String assignedByUserIdentifier;

  bool isManualOverride;

  String reason;

  DateTime timestamp;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AssignmentHistory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AssignmentHistory copyWith({
    int? id,
    int? complaintId,
    int? previousOfficerId,
    int? newOfficerId,
    String? assignedByUserIdentifier,
    bool? isManualOverride,
    String? reason,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssignmentHistory',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      if (previousOfficerId != null) 'previousOfficerId': previousOfficerId,
      if (newOfficerId != null) 'newOfficerId': newOfficerId,
      'assignedByUserIdentifier': assignedByUserIdentifier,
      'isManualOverride': isManualOverride,
      'reason': reason,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssignmentHistory',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      if (previousOfficerId != null) 'previousOfficerId': previousOfficerId,
      if (newOfficerId != null) 'newOfficerId': newOfficerId,
      'assignedByUserIdentifier': assignedByUserIdentifier,
      'isManualOverride': isManualOverride,
      'reason': reason,
      'timestamp': timestamp.toJson(),
    };
  }

  static AssignmentHistoryInclude include() {
    return AssignmentHistoryInclude._();
  }

  static AssignmentHistoryIncludeList includeList({
    _is.WhereExpressionBuilder<AssignmentHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignmentHistoryTable>? orderBy,
    _is.OrderByListBuilder<AssignmentHistoryTable>? orderByList,
    AssignmentHistoryInclude? include,
  }) {
    return AssignmentHistoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssignmentHistory.t),
      orderByList: orderByList?.call(AssignmentHistory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssignmentHistoryImpl extends AssignmentHistory {
  _AssignmentHistoryImpl({
    int? id,
    required int complaintId,
    int? previousOfficerId,
    int? newOfficerId,
    required String assignedByUserIdentifier,
    bool? isManualOverride,
    required String reason,
    DateTime? timestamp,
  }) : super._(
         id: id,
         complaintId: complaintId,
         previousOfficerId: previousOfficerId,
         newOfficerId: newOfficerId,
         assignedByUserIdentifier: assignedByUserIdentifier,
         isManualOverride: isManualOverride,
         reason: reason,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [AssignmentHistory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AssignmentHistory copyWith({
    Object? id = _Undefined,
    int? complaintId,
    Object? previousOfficerId = _Undefined,
    Object? newOfficerId = _Undefined,
    String? assignedByUserIdentifier,
    bool? isManualOverride,
    String? reason,
    DateTime? timestamp,
  }) {
    return AssignmentHistory(
      id: id is int? ? id : this.id,
      complaintId: complaintId ?? this.complaintId,
      previousOfficerId: previousOfficerId is int?
          ? previousOfficerId
          : this.previousOfficerId,
      newOfficerId: newOfficerId is int? ? newOfficerId : this.newOfficerId,
      assignedByUserIdentifier:
          assignedByUserIdentifier ?? this.assignedByUserIdentifier,
      isManualOverride: isManualOverride ?? this.isManualOverride,
      reason: reason ?? this.reason,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

class AssignmentHistoryUpdateTable
    extends _is.UpdateTable<AssignmentHistoryTable> {
  AssignmentHistoryUpdateTable(super.table);

  _is.ColumnValue<int, int> complaintId(int value) => _is.ColumnValue(
    table.complaintId,
    value,
  );

  _is.ColumnValue<int, int> previousOfficerId(int? value) => _is.ColumnValue(
    table.previousOfficerId,
    value,
  );

  _is.ColumnValue<int, int> newOfficerId(int? value) => _is.ColumnValue(
    table.newOfficerId,
    value,
  );

  _is.ColumnValue<String, String> assignedByUserIdentifier(String value) =>
      _is.ColumnValue(
        table.assignedByUserIdentifier,
        value,
      );

  _is.ColumnValue<bool, bool> isManualOverride(bool value) => _is.ColumnValue(
    table.isManualOverride,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> timestamp(DateTime value) =>
      _is.ColumnValue(
        table.timestamp,
        value,
      );
}

class AssignmentHistoryTable extends _is.Table<int?> {
  AssignmentHistoryTable({super.tableRelation})
    : super(tableName: 'assignment_history') {
    updateTable = AssignmentHistoryUpdateTable(this);
    complaintId = _is.ColumnInt(
      'complaintId',
      this,
    );
    previousOfficerId = _is.ColumnInt(
      'previousOfficerId',
      this,
    );
    newOfficerId = _is.ColumnInt(
      'newOfficerId',
      this,
    );
    assignedByUserIdentifier = _is.ColumnString(
      'assignedByUserIdentifier',
      this,
    );
    isManualOverride = _is.ColumnBool(
      'isManualOverride',
      this,
      hasDefault: true,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    timestamp = _is.ColumnDateTime(
      'timestamp',
      this,
      hasDefault: true,
    );
  }

  late final AssignmentHistoryUpdateTable updateTable;

  late final _is.ColumnInt complaintId;

  late final _is.ColumnInt previousOfficerId;

  late final _is.ColumnInt newOfficerId;

  late final _is.ColumnString assignedByUserIdentifier;

  late final _is.ColumnBool isManualOverride;

  late final _is.ColumnString reason;

  late final _is.ColumnDateTime timestamp;

  @override
  List<_is.Column> get columns => [
    id,
    complaintId,
    previousOfficerId,
    newOfficerId,
    assignedByUserIdentifier,
    isManualOverride,
    reason,
    timestamp,
  ];
}

class AssignmentHistoryInclude extends _is.IncludeObject {
  AssignmentHistoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AssignmentHistory.t;
}

class AssignmentHistoryIncludeList extends _is.IncludeList {
  AssignmentHistoryIncludeList._({
    _is.WhereExpressionBuilder<AssignmentHistoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AssignmentHistory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AssignmentHistory.t;
}

class AssignmentHistoryRepository {
  const AssignmentHistoryRepository._();

  /// Returns a list of [AssignmentHistory]s matching the given query parameters.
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
  Future<List<AssignmentHistory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignmentHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignmentHistoryTable>? orderBy,
    _is.OrderByListBuilder<AssignmentHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AssignmentHistory>(
      where: where?.call(AssignmentHistory.t),
      orderBy: orderBy?.call(AssignmentHistory.t),
      orderByList: orderByList?.call(AssignmentHistory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AssignmentHistory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AssignmentHistory.t`.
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
  _ida.Stream<List<AssignmentHistory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignmentHistoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignmentHistoryTable>? orderBy,
    _is.OrderByListBuilder<AssignmentHistoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AssignmentHistory>(
      where: where?.call(AssignmentHistory.t),
      orderBy: orderBy?.call(AssignmentHistory.t),
      orderByList: orderByList?.call(AssignmentHistory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AssignmentHistory] matching the given query parameters.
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
  Future<AssignmentHistory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignmentHistoryTable>? where,
    int? offset,
    _is.OrderByBuilder<AssignmentHistoryTable>? orderBy,
    _is.OrderByListBuilder<AssignmentHistoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AssignmentHistory>(
      where: where?.call(AssignmentHistory.t),
      orderBy: orderBy?.call(AssignmentHistory.t),
      orderByList: orderByList?.call(AssignmentHistory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AssignmentHistory] by its [id] or null if no such row exists.
  Future<AssignmentHistory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AssignmentHistory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AssignmentHistory]s in the list and returns the inserted rows.
  ///
  /// The returned [AssignmentHistory]s will have their `id` fields set.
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
  Future<List<AssignmentHistory>> insert(
    _is.DatabaseSession session,
    List<AssignmentHistory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AssignmentHistory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AssignmentHistory] and returns the inserted row.
  ///
  /// The returned [AssignmentHistory] will have its `id` field set.
  Future<AssignmentHistory> insertRow(
    _is.DatabaseSession session,
    AssignmentHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AssignmentHistory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AssignmentHistory]s in the list and returns the resulting rows.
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
  /// The returned [AssignmentHistory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssignmentHistory>> upsert(
    _is.DatabaseSession session,
    List<AssignmentHistory> rows, {
    required _is.ColumnSelections<AssignmentHistoryTable> conflictColumns,
    _is.ColumnSelections<AssignmentHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<AssignmentHistoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AssignmentHistory>(
      rows,
      conflictColumns: conflictColumns(AssignmentHistory.t),
      updateColumns: updateColumns?.call(AssignmentHistory.t),
      updateWhere: updateWhere?.call(AssignmentHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AssignmentHistory] and returns the resulting row.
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
  /// The returned [AssignmentHistory] will have its `id` field set.
  Future<AssignmentHistory?> upsertRow(
    _is.DatabaseSession session,
    AssignmentHistory row, {
    required _is.ColumnSelections<AssignmentHistoryTable> conflictColumns,
    _is.ColumnSelections<AssignmentHistoryTable>? updateColumns,
    _is.WhereExpressionBuilder<AssignmentHistoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AssignmentHistory>(
      row,
      conflictColumns: conflictColumns(AssignmentHistory.t),
      updateColumns: updateColumns?.call(AssignmentHistory.t),
      updateWhere: updateWhere?.call(AssignmentHistory.t),
      transaction: transaction,
    );
  }

  /// Updates all [AssignmentHistory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssignmentHistory>> update(
    _is.DatabaseSession session,
    List<AssignmentHistory> rows, {
    _is.ColumnSelections<AssignmentHistoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AssignmentHistory>(
      rows,
      columns: columns?.call(AssignmentHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AssignmentHistory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AssignmentHistory> updateRow(
    _is.DatabaseSession session,
    AssignmentHistory row, {
    _is.ColumnSelections<AssignmentHistoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AssignmentHistory>(
      row,
      columns: columns?.call(AssignmentHistory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssignmentHistory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AssignmentHistory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AssignmentHistoryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AssignmentHistory>(
      id,
      columnValues: columnValues(AssignmentHistory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AssignmentHistory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssignmentHistory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AssignmentHistoryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AssignmentHistoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignmentHistoryTable>? orderBy,
    _is.OrderByListBuilder<AssignmentHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AssignmentHistory>(
      columnValues: columnValues(AssignmentHistory.t.updateTable),
      where: where(AssignmentHistory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssignmentHistory.t),
      orderByList: orderByList?.call(AssignmentHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AssignmentHistory]s in the list and returns the deleted rows.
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
  Future<List<AssignmentHistory>> delete(
    _is.DatabaseSession session,
    List<AssignmentHistory> rows, {
    _is.OrderByBuilder<AssignmentHistoryTable>? orderBy,
    _is.OrderByListBuilder<AssignmentHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AssignmentHistory>(
      rows,
      orderBy: orderBy?.call(AssignmentHistory.t),
      orderByList: orderByList?.call(AssignmentHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AssignmentHistory].
  Future<AssignmentHistory> deleteRow(
    _is.DatabaseSession session,
    AssignmentHistory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AssignmentHistory>(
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
  Future<List<AssignmentHistory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssignmentHistoryTable> where,
    _is.OrderByBuilder<AssignmentHistoryTable>? orderBy,
    _is.OrderByListBuilder<AssignmentHistoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AssignmentHistory>(
      where: where(AssignmentHistory.t),
      orderBy: orderBy?.call(AssignmentHistory.t),
      orderByList: orderByList?.call(AssignmentHistory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignmentHistoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AssignmentHistory>(
      where: where?.call(AssignmentHistory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AssignmentHistory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssignmentHistoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AssignmentHistory>(
      where: where(AssignmentHistory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
