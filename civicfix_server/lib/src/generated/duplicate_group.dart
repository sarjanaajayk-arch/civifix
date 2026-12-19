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

abstract class DuplicateGroup
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DuplicateGroup._({
    this.id,
    required this.groupCode,
    required this.cityId,
    required this.wardId,
    this.canonicalComplaintId,
    this.issueCategory,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DuplicateGroup({
    int? id,
    required String groupCode,
    required int cityId,
    required int wardId,
    int? canonicalComplaintId,
    String? issueCategory,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DuplicateGroupImpl;

  factory DuplicateGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return DuplicateGroup(
      id: jsonSerialization['id'] as int?,
      groupCode: jsonSerialization['groupCode'] as String,
      cityId: jsonSerialization['cityId'] as int,
      wardId: jsonSerialization['wardId'] as int,
      canonicalComplaintId: jsonSerialization['canonicalComplaintId'] as int?,
      issueCategory: jsonSerialization['issueCategory'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = DuplicateGroupTable();

  static const db = DuplicateGroupRepository._();

  @override
  int? id;

  String groupCode;

  int cityId;

  int wardId;

  int? canonicalComplaintId;

  String? issueCategory;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DuplicateGroup]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DuplicateGroup copyWith({
    int? id,
    String? groupCode,
    int? cityId,
    int? wardId,
    int? canonicalComplaintId,
    String? issueCategory,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DuplicateGroup',
      if (id != null) 'id': id,
      'groupCode': groupCode,
      'cityId': cityId,
      'wardId': wardId,
      if (canonicalComplaintId != null)
        'canonicalComplaintId': canonicalComplaintId,
      if (issueCategory != null) 'issueCategory': issueCategory,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DuplicateGroup',
      if (id != null) 'id': id,
      'groupCode': groupCode,
      'cityId': cityId,
      'wardId': wardId,
      if (canonicalComplaintId != null)
        'canonicalComplaintId': canonicalComplaintId,
      if (issueCategory != null) 'issueCategory': issueCategory,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static DuplicateGroupInclude include() {
    return DuplicateGroupInclude._();
  }

  static DuplicateGroupIncludeList includeList({
    _is.WhereExpressionBuilder<DuplicateGroupTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DuplicateGroupTable>? orderBy,
    _is.OrderByListBuilder<DuplicateGroupTable>? orderByList,
    DuplicateGroupInclude? include,
  }) {
    return DuplicateGroupIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DuplicateGroup.t),
      orderByList: orderByList?.call(DuplicateGroup.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DuplicateGroupImpl extends DuplicateGroup {
  _DuplicateGroupImpl({
    int? id,
    required String groupCode,
    required int cityId,
    required int wardId,
    int? canonicalComplaintId,
    String? issueCategory,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         groupCode: groupCode,
         cityId: cityId,
         wardId: wardId,
         canonicalComplaintId: canonicalComplaintId,
         issueCategory: issueCategory,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DuplicateGroup]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DuplicateGroup copyWith({
    Object? id = _Undefined,
    String? groupCode,
    int? cityId,
    int? wardId,
    Object? canonicalComplaintId = _Undefined,
    Object? issueCategory = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DuplicateGroup(
      id: id is int? ? id : this.id,
      groupCode: groupCode ?? this.groupCode,
      cityId: cityId ?? this.cityId,
      wardId: wardId ?? this.wardId,
      canonicalComplaintId: canonicalComplaintId is int?
          ? canonicalComplaintId
          : this.canonicalComplaintId,
      issueCategory: issueCategory is String?
          ? issueCategory
          : this.issueCategory,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class DuplicateGroupUpdateTable extends _is.UpdateTable<DuplicateGroupTable> {
  DuplicateGroupUpdateTable(super.table);

  _is.ColumnValue<String, String> groupCode(String value) => _is.ColumnValue(
    table.groupCode,
    value,
  );

  _is.ColumnValue<int, int> cityId(int value) => _is.ColumnValue(
    table.cityId,
    value,
  );

  _is.ColumnValue<int, int> wardId(int value) => _is.ColumnValue(
    table.wardId,
    value,
  );

  _is.ColumnValue<int, int> canonicalComplaintId(int? value) => _is.ColumnValue(
    table.canonicalComplaintId,
    value,
  );

  _is.ColumnValue<String, String> issueCategory(String? value) =>
      _is.ColumnValue(
        table.issueCategory,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class DuplicateGroupTable extends _is.Table<int?> {
  DuplicateGroupTable({super.tableRelation})
    : super(tableName: 'duplicate_group') {
    updateTable = DuplicateGroupUpdateTable(this);
    groupCode = _is.ColumnString(
      'groupCode',
      this,
    );
    cityId = _is.ColumnInt(
      'cityId',
      this,
    );
    wardId = _is.ColumnInt(
      'wardId',
      this,
    );
    canonicalComplaintId = _is.ColumnInt(
      'canonicalComplaintId',
      this,
    );
    issueCategory = _is.ColumnString(
      'issueCategory',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final DuplicateGroupUpdateTable updateTable;

  late final _is.ColumnString groupCode;

  late final _is.ColumnInt cityId;

  late final _is.ColumnInt wardId;

  late final _is.ColumnInt canonicalComplaintId;

  late final _is.ColumnString issueCategory;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    groupCode,
    cityId,
    wardId,
    canonicalComplaintId,
    issueCategory,
    createdAt,
    updatedAt,
  ];
}

class DuplicateGroupInclude extends _is.IncludeObject {
  DuplicateGroupInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DuplicateGroup.t;
}

class DuplicateGroupIncludeList extends _is.IncludeList {
  DuplicateGroupIncludeList._({
    _is.WhereExpressionBuilder<DuplicateGroupTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DuplicateGroup.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DuplicateGroup.t;
}

class DuplicateGroupRepository {
  const DuplicateGroupRepository._();

  /// Returns a list of [DuplicateGroup]s matching the given query parameters.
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
  Future<List<DuplicateGroup>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DuplicateGroupTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DuplicateGroupTable>? orderBy,
    _is.OrderByListBuilder<DuplicateGroupTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DuplicateGroup>(
      where: where?.call(DuplicateGroup.t),
      orderBy: orderBy?.call(DuplicateGroup.t),
      orderByList: orderByList?.call(DuplicateGroup.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DuplicateGroup]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DuplicateGroup.t`.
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
  _ida.Stream<List<DuplicateGroup>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DuplicateGroupTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DuplicateGroupTable>? orderBy,
    _is.OrderByListBuilder<DuplicateGroupTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DuplicateGroup>(
      where: where?.call(DuplicateGroup.t),
      orderBy: orderBy?.call(DuplicateGroup.t),
      orderByList: orderByList?.call(DuplicateGroup.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DuplicateGroup] matching the given query parameters.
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
  Future<DuplicateGroup?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DuplicateGroupTable>? where,
    int? offset,
    _is.OrderByBuilder<DuplicateGroupTable>? orderBy,
    _is.OrderByListBuilder<DuplicateGroupTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DuplicateGroup>(
      where: where?.call(DuplicateGroup.t),
      orderBy: orderBy?.call(DuplicateGroup.t),
      orderByList: orderByList?.call(DuplicateGroup.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DuplicateGroup] by its [id] or null if no such row exists.
  Future<DuplicateGroup?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DuplicateGroup>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DuplicateGroup]s in the list and returns the inserted rows.
  ///
  /// The returned [DuplicateGroup]s will have their `id` fields set.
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
  Future<List<DuplicateGroup>> insert(
    _is.DatabaseSession session,
    List<DuplicateGroup> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DuplicateGroup>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DuplicateGroup] and returns the inserted row.
  ///
  /// The returned [DuplicateGroup] will have its `id` field set.
  Future<DuplicateGroup> insertRow(
    _is.DatabaseSession session,
    DuplicateGroup row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DuplicateGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DuplicateGroup]s in the list and returns the resulting rows.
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
  /// The returned [DuplicateGroup]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DuplicateGroup>> upsert(
    _is.DatabaseSession session,
    List<DuplicateGroup> rows, {
    required _is.ColumnSelections<DuplicateGroupTable> conflictColumns,
    _is.ColumnSelections<DuplicateGroupTable>? updateColumns,
    _is.WhereExpressionBuilder<DuplicateGroupTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DuplicateGroup>(
      rows,
      conflictColumns: conflictColumns(DuplicateGroup.t),
      updateColumns: updateColumns?.call(DuplicateGroup.t),
      updateWhere: updateWhere?.call(DuplicateGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DuplicateGroup] and returns the resulting row.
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
  /// The returned [DuplicateGroup] will have its `id` field set.
  Future<DuplicateGroup?> upsertRow(
    _is.DatabaseSession session,
    DuplicateGroup row, {
    required _is.ColumnSelections<DuplicateGroupTable> conflictColumns,
    _is.ColumnSelections<DuplicateGroupTable>? updateColumns,
    _is.WhereExpressionBuilder<DuplicateGroupTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DuplicateGroup>(
      row,
      conflictColumns: conflictColumns(DuplicateGroup.t),
      updateColumns: updateColumns?.call(DuplicateGroup.t),
      updateWhere: updateWhere?.call(DuplicateGroup.t),
      transaction: transaction,
    );
  }

  /// Updates all [DuplicateGroup]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DuplicateGroup>> update(
    _is.DatabaseSession session,
    List<DuplicateGroup> rows, {
    _is.ColumnSelections<DuplicateGroupTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DuplicateGroup>(
      rows,
      columns: columns?.call(DuplicateGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DuplicateGroup]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DuplicateGroup> updateRow(
    _is.DatabaseSession session,
    DuplicateGroup row, {
    _is.ColumnSelections<DuplicateGroupTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DuplicateGroup>(
      row,
      columns: columns?.call(DuplicateGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DuplicateGroup] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DuplicateGroup?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DuplicateGroupUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DuplicateGroup>(
      id,
      columnValues: columnValues(DuplicateGroup.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DuplicateGroup]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DuplicateGroup>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DuplicateGroupUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DuplicateGroupTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DuplicateGroupTable>? orderBy,
    _is.OrderByListBuilder<DuplicateGroupTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DuplicateGroup>(
      columnValues: columnValues(DuplicateGroup.t.updateTable),
      where: where(DuplicateGroup.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DuplicateGroup.t),
      orderByList: orderByList?.call(DuplicateGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DuplicateGroup]s in the list and returns the deleted rows.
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
  Future<List<DuplicateGroup>> delete(
    _is.DatabaseSession session,
    List<DuplicateGroup> rows, {
    _is.OrderByBuilder<DuplicateGroupTable>? orderBy,
    _is.OrderByListBuilder<DuplicateGroupTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DuplicateGroup>(
      rows,
      orderBy: orderBy?.call(DuplicateGroup.t),
      orderByList: orderByList?.call(DuplicateGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DuplicateGroup].
  Future<DuplicateGroup> deleteRow(
    _is.DatabaseSession session,
    DuplicateGroup row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DuplicateGroup>(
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
  Future<List<DuplicateGroup>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DuplicateGroupTable> where,
    _is.OrderByBuilder<DuplicateGroupTable>? orderBy,
    _is.OrderByListBuilder<DuplicateGroupTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DuplicateGroup>(
      where: where(DuplicateGroup.t),
      orderBy: orderBy?.call(DuplicateGroup.t),
      orderByList: orderByList?.call(DuplicateGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DuplicateGroupTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DuplicateGroup>(
      where: where?.call(DuplicateGroup.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DuplicateGroup] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DuplicateGroupTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DuplicateGroup>(
      where: where(DuplicateGroup.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
