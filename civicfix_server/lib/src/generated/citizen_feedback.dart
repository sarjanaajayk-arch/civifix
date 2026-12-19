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

abstract class CitizenFeedback
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CitizenFeedback._({
    this.id,
    required this.complaintId,
    required this.citizenUserIdentifier,
    required this.rating,
    this.comments,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory CitizenFeedback({
    int? id,
    required int complaintId,
    required String citizenUserIdentifier,
    required int rating,
    String? comments,
    DateTime? createdAt,
  }) = _CitizenFeedbackImpl;

  factory CitizenFeedback.fromJson(Map<String, dynamic> jsonSerialization) {
    return CitizenFeedback(
      id: jsonSerialization['id'] as int?,
      complaintId: jsonSerialization['complaintId'] as int,
      citizenUserIdentifier:
          jsonSerialization['citizenUserIdentifier'] as String,
      rating: jsonSerialization['rating'] as int,
      comments: jsonSerialization['comments'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CitizenFeedbackTable();

  static const db = CitizenFeedbackRepository._();

  @override
  int? id;

  int complaintId;

  String citizenUserIdentifier;

  int rating;

  String? comments;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CitizenFeedback]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CitizenFeedback copyWith({
    int? id,
    int? complaintId,
    String? citizenUserIdentifier,
    int? rating,
    String? comments,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CitizenFeedback',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      'citizenUserIdentifier': citizenUserIdentifier,
      'rating': rating,
      if (comments != null) 'comments': comments,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CitizenFeedback',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      'citizenUserIdentifier': citizenUserIdentifier,
      'rating': rating,
      if (comments != null) 'comments': comments,
      'createdAt': createdAt.toJson(),
    };
  }

  static CitizenFeedbackInclude include() {
    return CitizenFeedbackInclude._();
  }

  static CitizenFeedbackIncludeList includeList({
    _is.WhereExpressionBuilder<CitizenFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CitizenFeedbackTable>? orderBy,
    _is.OrderByListBuilder<CitizenFeedbackTable>? orderByList,
    CitizenFeedbackInclude? include,
  }) {
    return CitizenFeedbackIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CitizenFeedback.t),
      orderByList: orderByList?.call(CitizenFeedback.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CitizenFeedbackImpl extends CitizenFeedback {
  _CitizenFeedbackImpl({
    int? id,
    required int complaintId,
    required String citizenUserIdentifier,
    required int rating,
    String? comments,
    DateTime? createdAt,
  }) : super._(
         id: id,
         complaintId: complaintId,
         citizenUserIdentifier: citizenUserIdentifier,
         rating: rating,
         comments: comments,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CitizenFeedback]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CitizenFeedback copyWith({
    Object? id = _Undefined,
    int? complaintId,
    String? citizenUserIdentifier,
    int? rating,
    Object? comments = _Undefined,
    DateTime? createdAt,
  }) {
    return CitizenFeedback(
      id: id is int? ? id : this.id,
      complaintId: complaintId ?? this.complaintId,
      citizenUserIdentifier:
          citizenUserIdentifier ?? this.citizenUserIdentifier,
      rating: rating ?? this.rating,
      comments: comments is String? ? comments : this.comments,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CitizenFeedbackUpdateTable extends _is.UpdateTable<CitizenFeedbackTable> {
  CitizenFeedbackUpdateTable(super.table);

  _is.ColumnValue<int, int> complaintId(int value) => _is.ColumnValue(
    table.complaintId,
    value,
  );

  _is.ColumnValue<String, String> citizenUserIdentifier(String value) =>
      _is.ColumnValue(
        table.citizenUserIdentifier,
        value,
      );

  _is.ColumnValue<int, int> rating(int value) => _is.ColumnValue(
    table.rating,
    value,
  );

  _is.ColumnValue<String, String> comments(String? value) => _is.ColumnValue(
    table.comments,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CitizenFeedbackTable extends _is.Table<int?> {
  CitizenFeedbackTable({super.tableRelation})
    : super(tableName: 'citizen_feedback') {
    updateTable = CitizenFeedbackUpdateTable(this);
    complaintId = _is.ColumnInt(
      'complaintId',
      this,
    );
    citizenUserIdentifier = _is.ColumnString(
      'citizenUserIdentifier',
      this,
    );
    rating = _is.ColumnInt(
      'rating',
      this,
    );
    comments = _is.ColumnString(
      'comments',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CitizenFeedbackUpdateTable updateTable;

  late final _is.ColumnInt complaintId;

  late final _is.ColumnString citizenUserIdentifier;

  late final _is.ColumnInt rating;

  late final _is.ColumnString comments;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    complaintId,
    citizenUserIdentifier,
    rating,
    comments,
    createdAt,
  ];
}

class CitizenFeedbackInclude extends _is.IncludeObject {
  CitizenFeedbackInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CitizenFeedback.t;
}

class CitizenFeedbackIncludeList extends _is.IncludeList {
  CitizenFeedbackIncludeList._({
    _is.WhereExpressionBuilder<CitizenFeedbackTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CitizenFeedback.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CitizenFeedback.t;
}

class CitizenFeedbackRepository {
  const CitizenFeedbackRepository._();

  /// Returns a list of [CitizenFeedback]s matching the given query parameters.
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
  Future<List<CitizenFeedback>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CitizenFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CitizenFeedbackTable>? orderBy,
    _is.OrderByListBuilder<CitizenFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CitizenFeedback>(
      where: where?.call(CitizenFeedback.t),
      orderBy: orderBy?.call(CitizenFeedback.t),
      orderByList: orderByList?.call(CitizenFeedback.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CitizenFeedback]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CitizenFeedback.t`.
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
  _ida.Stream<List<CitizenFeedback>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CitizenFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CitizenFeedbackTable>? orderBy,
    _is.OrderByListBuilder<CitizenFeedbackTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CitizenFeedback>(
      where: where?.call(CitizenFeedback.t),
      orderBy: orderBy?.call(CitizenFeedback.t),
      orderByList: orderByList?.call(CitizenFeedback.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CitizenFeedback] matching the given query parameters.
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
  Future<CitizenFeedback?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CitizenFeedbackTable>? where,
    int? offset,
    _is.OrderByBuilder<CitizenFeedbackTable>? orderBy,
    _is.OrderByListBuilder<CitizenFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CitizenFeedback>(
      where: where?.call(CitizenFeedback.t),
      orderBy: orderBy?.call(CitizenFeedback.t),
      orderByList: orderByList?.call(CitizenFeedback.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CitizenFeedback] by its [id] or null if no such row exists.
  Future<CitizenFeedback?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CitizenFeedback>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CitizenFeedback]s in the list and returns the inserted rows.
  ///
  /// The returned [CitizenFeedback]s will have their `id` fields set.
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
  Future<List<CitizenFeedback>> insert(
    _is.DatabaseSession session,
    List<CitizenFeedback> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CitizenFeedback>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CitizenFeedback] and returns the inserted row.
  ///
  /// The returned [CitizenFeedback] will have its `id` field set.
  Future<CitizenFeedback> insertRow(
    _is.DatabaseSession session,
    CitizenFeedback row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CitizenFeedback>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CitizenFeedback]s in the list and returns the resulting rows.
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
  /// The returned [CitizenFeedback]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CitizenFeedback>> upsert(
    _is.DatabaseSession session,
    List<CitizenFeedback> rows, {
    required _is.ColumnSelections<CitizenFeedbackTable> conflictColumns,
    _is.ColumnSelections<CitizenFeedbackTable>? updateColumns,
    _is.WhereExpressionBuilder<CitizenFeedbackTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CitizenFeedback>(
      rows,
      conflictColumns: conflictColumns(CitizenFeedback.t),
      updateColumns: updateColumns?.call(CitizenFeedback.t),
      updateWhere: updateWhere?.call(CitizenFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CitizenFeedback] and returns the resulting row.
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
  /// The returned [CitizenFeedback] will have its `id` field set.
  Future<CitizenFeedback?> upsertRow(
    _is.DatabaseSession session,
    CitizenFeedback row, {
    required _is.ColumnSelections<CitizenFeedbackTable> conflictColumns,
    _is.ColumnSelections<CitizenFeedbackTable>? updateColumns,
    _is.WhereExpressionBuilder<CitizenFeedbackTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CitizenFeedback>(
      row,
      conflictColumns: conflictColumns(CitizenFeedback.t),
      updateColumns: updateColumns?.call(CitizenFeedback.t),
      updateWhere: updateWhere?.call(CitizenFeedback.t),
      transaction: transaction,
    );
  }

  /// Updates all [CitizenFeedback]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CitizenFeedback>> update(
    _is.DatabaseSession session,
    List<CitizenFeedback> rows, {
    _is.ColumnSelections<CitizenFeedbackTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CitizenFeedback>(
      rows,
      columns: columns?.call(CitizenFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CitizenFeedback]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CitizenFeedback> updateRow(
    _is.DatabaseSession session,
    CitizenFeedback row, {
    _is.ColumnSelections<CitizenFeedbackTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CitizenFeedback>(
      row,
      columns: columns?.call(CitizenFeedback.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CitizenFeedback] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CitizenFeedback?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CitizenFeedbackUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CitizenFeedback>(
      id,
      columnValues: columnValues(CitizenFeedback.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CitizenFeedback]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CitizenFeedback>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CitizenFeedbackUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CitizenFeedbackTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CitizenFeedbackTable>? orderBy,
    _is.OrderByListBuilder<CitizenFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CitizenFeedback>(
      columnValues: columnValues(CitizenFeedback.t.updateTable),
      where: where(CitizenFeedback.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CitizenFeedback.t),
      orderByList: orderByList?.call(CitizenFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CitizenFeedback]s in the list and returns the deleted rows.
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
  Future<List<CitizenFeedback>> delete(
    _is.DatabaseSession session,
    List<CitizenFeedback> rows, {
    _is.OrderByBuilder<CitizenFeedbackTable>? orderBy,
    _is.OrderByListBuilder<CitizenFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CitizenFeedback>(
      rows,
      orderBy: orderBy?.call(CitizenFeedback.t),
      orderByList: orderByList?.call(CitizenFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CitizenFeedback].
  Future<CitizenFeedback> deleteRow(
    _is.DatabaseSession session,
    CitizenFeedback row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CitizenFeedback>(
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
  Future<List<CitizenFeedback>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CitizenFeedbackTable> where,
    _is.OrderByBuilder<CitizenFeedbackTable>? orderBy,
    _is.OrderByListBuilder<CitizenFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CitizenFeedback>(
      where: where(CitizenFeedback.t),
      orderBy: orderBy?.call(CitizenFeedback.t),
      orderByList: orderByList?.call(CitizenFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CitizenFeedbackTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CitizenFeedback>(
      where: where?.call(CitizenFeedback.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CitizenFeedback] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CitizenFeedbackTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CitizenFeedback>(
      where: where(CitizenFeedback.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
