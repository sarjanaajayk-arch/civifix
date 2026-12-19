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
import 'severity_level.dart' as _ifqynyy2;

abstract class SlaPolicy
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SlaPolicy._({
    this.id,
    required this.cityId,
    this.departmentId,
    required this.severity,
    required this.responseTargetMinutes,
    required this.resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : warningThresholdPercent = warningThresholdPercent ?? 75,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory SlaPolicy({
    int? id,
    required int cityId,
    int? departmentId,
    required _ifqynyy2.SeverityLevel severity,
    required int responseTargetMinutes,
    required int resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SlaPolicyImpl;

  factory SlaPolicy.fromJson(Map<String, dynamic> jsonSerialization) {
    return SlaPolicy(
      id: jsonSerialization['id'] as int?,
      cityId: jsonSerialization['cityId'] as int,
      departmentId: jsonSerialization['departmentId'] as int?,
      severity: _ifqynyy2.SeverityLevel.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      responseTargetMinutes: jsonSerialization['responseTargetMinutes'] as int,
      resolutionTargetMinutes:
          jsonSerialization['resolutionTargetMinutes'] as int,
      warningThresholdPercent:
          jsonSerialization['warningThresholdPercent'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = SlaPolicyTable();

  static const db = SlaPolicyRepository._();

  @override
  int? id;

  int cityId;

  int? departmentId;

  _ifqynyy2.SeverityLevel severity;

  int responseTargetMinutes;

  int resolutionTargetMinutes;

  int warningThresholdPercent;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SlaPolicy]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SlaPolicy copyWith({
    int? id,
    int? cityId,
    int? departmentId,
    _ifqynyy2.SeverityLevel? severity,
    int? responseTargetMinutes,
    int? resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SlaPolicy',
      if (id != null) 'id': id,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'severity': severity.toJson(),
      'responseTargetMinutes': responseTargetMinutes,
      'resolutionTargetMinutes': resolutionTargetMinutes,
      'warningThresholdPercent': warningThresholdPercent,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SlaPolicy',
      if (id != null) 'id': id,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'severity': severity.toJson(),
      'responseTargetMinutes': responseTargetMinutes,
      'resolutionTargetMinutes': resolutionTargetMinutes,
      'warningThresholdPercent': warningThresholdPercent,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static SlaPolicyInclude include() {
    return SlaPolicyInclude._();
  }

  static SlaPolicyIncludeList includeList({
    _is.WhereExpressionBuilder<SlaPolicyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SlaPolicyTable>? orderBy,
    _is.OrderByListBuilder<SlaPolicyTable>? orderByList,
    SlaPolicyInclude? include,
  }) {
    return SlaPolicyIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SlaPolicy.t),
      orderByList: orderByList?.call(SlaPolicy.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SlaPolicyImpl extends SlaPolicy {
  _SlaPolicyImpl({
    int? id,
    required int cityId,
    int? departmentId,
    required _ifqynyy2.SeverityLevel severity,
    required int responseTargetMinutes,
    required int resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         cityId: cityId,
         departmentId: departmentId,
         severity: severity,
         responseTargetMinutes: responseTargetMinutes,
         resolutionTargetMinutes: resolutionTargetMinutes,
         warningThresholdPercent: warningThresholdPercent,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SlaPolicy]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SlaPolicy copyWith({
    Object? id = _Undefined,
    int? cityId,
    Object? departmentId = _Undefined,
    _ifqynyy2.SeverityLevel? severity,
    int? responseTargetMinutes,
    int? resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SlaPolicy(
      id: id is int? ? id : this.id,
      cityId: cityId ?? this.cityId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      severity: severity ?? this.severity,
      responseTargetMinutes:
          responseTargetMinutes ?? this.responseTargetMinutes,
      resolutionTargetMinutes:
          resolutionTargetMinutes ?? this.resolutionTargetMinutes,
      warningThresholdPercent:
          warningThresholdPercent ?? this.warningThresholdPercent,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class SlaPolicyUpdateTable extends _is.UpdateTable<SlaPolicyTable> {
  SlaPolicyUpdateTable(super.table);

  _is.ColumnValue<int, int> cityId(int value) => _is.ColumnValue(
    table.cityId,
    value,
  );

  _is.ColumnValue<int, int> departmentId(int? value) => _is.ColumnValue(
    table.departmentId,
    value,
  );

  _is.ColumnValue<_ifqynyy2.SeverityLevel, _ifqynyy2.SeverityLevel> severity(
    _ifqynyy2.SeverityLevel value,
  ) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<int, int> responseTargetMinutes(int value) => _is.ColumnValue(
    table.responseTargetMinutes,
    value,
  );

  _is.ColumnValue<int, int> resolutionTargetMinutes(int value) =>
      _is.ColumnValue(
        table.resolutionTargetMinutes,
        value,
      );

  _is.ColumnValue<int, int> warningThresholdPercent(int value) =>
      _is.ColumnValue(
        table.warningThresholdPercent,
        value,
      );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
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

class SlaPolicyTable extends _is.Table<int?> {
  SlaPolicyTable({super.tableRelation}) : super(tableName: 'sla_policy') {
    updateTable = SlaPolicyUpdateTable(this);
    cityId = _is.ColumnInt(
      'cityId',
      this,
    );
    departmentId = _is.ColumnInt(
      'departmentId',
      this,
    );
    severity = _is.ColumnEnum(
      'severity',
      this,
      _is.EnumSerialization.byName,
    );
    responseTargetMinutes = _is.ColumnInt(
      'responseTargetMinutes',
      this,
    );
    resolutionTargetMinutes = _is.ColumnInt(
      'resolutionTargetMinutes',
      this,
    );
    warningThresholdPercent = _is.ColumnInt(
      'warningThresholdPercent',
      this,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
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

  late final SlaPolicyUpdateTable updateTable;

  late final _is.ColumnInt cityId;

  late final _is.ColumnInt departmentId;

  late final _is.ColumnEnum<_ifqynyy2.SeverityLevel> severity;

  late final _is.ColumnInt responseTargetMinutes;

  late final _is.ColumnInt resolutionTargetMinutes;

  late final _is.ColumnInt warningThresholdPercent;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    cityId,
    departmentId,
    severity,
    responseTargetMinutes,
    resolutionTargetMinutes,
    warningThresholdPercent,
    isActive,
    createdAt,
    updatedAt,
  ];
}

class SlaPolicyInclude extends _is.IncludeObject {
  SlaPolicyInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SlaPolicy.t;
}

class SlaPolicyIncludeList extends _is.IncludeList {
  SlaPolicyIncludeList._({
    _is.WhereExpressionBuilder<SlaPolicyTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SlaPolicy.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SlaPolicy.t;
}

class SlaPolicyRepository {
  const SlaPolicyRepository._();

  /// Returns a list of [SlaPolicy]s matching the given query parameters.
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
  Future<List<SlaPolicy>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SlaPolicyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SlaPolicyTable>? orderBy,
    _is.OrderByListBuilder<SlaPolicyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SlaPolicy>(
      where: where?.call(SlaPolicy.t),
      orderBy: orderBy?.call(SlaPolicy.t),
      orderByList: orderByList?.call(SlaPolicy.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SlaPolicy]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SlaPolicy.t`.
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
  _ida.Stream<List<SlaPolicy>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SlaPolicyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SlaPolicyTable>? orderBy,
    _is.OrderByListBuilder<SlaPolicyTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SlaPolicy>(
      where: where?.call(SlaPolicy.t),
      orderBy: orderBy?.call(SlaPolicy.t),
      orderByList: orderByList?.call(SlaPolicy.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SlaPolicy] matching the given query parameters.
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
  Future<SlaPolicy?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SlaPolicyTable>? where,
    int? offset,
    _is.OrderByBuilder<SlaPolicyTable>? orderBy,
    _is.OrderByListBuilder<SlaPolicyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SlaPolicy>(
      where: where?.call(SlaPolicy.t),
      orderBy: orderBy?.call(SlaPolicy.t),
      orderByList: orderByList?.call(SlaPolicy.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SlaPolicy] by its [id] or null if no such row exists.
  Future<SlaPolicy?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SlaPolicy>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SlaPolicy]s in the list and returns the inserted rows.
  ///
  /// The returned [SlaPolicy]s will have their `id` fields set.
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
  Future<List<SlaPolicy>> insert(
    _is.DatabaseSession session,
    List<SlaPolicy> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SlaPolicy>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SlaPolicy] and returns the inserted row.
  ///
  /// The returned [SlaPolicy] will have its `id` field set.
  Future<SlaPolicy> insertRow(
    _is.DatabaseSession session,
    SlaPolicy row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SlaPolicy>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SlaPolicy]s in the list and returns the resulting rows.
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
  /// The returned [SlaPolicy]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SlaPolicy>> upsert(
    _is.DatabaseSession session,
    List<SlaPolicy> rows, {
    required _is.ColumnSelections<SlaPolicyTable> conflictColumns,
    _is.ColumnSelections<SlaPolicyTable>? updateColumns,
    _is.WhereExpressionBuilder<SlaPolicyTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SlaPolicy>(
      rows,
      conflictColumns: conflictColumns(SlaPolicy.t),
      updateColumns: updateColumns?.call(SlaPolicy.t),
      updateWhere: updateWhere?.call(SlaPolicy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SlaPolicy] and returns the resulting row.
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
  /// The returned [SlaPolicy] will have its `id` field set.
  Future<SlaPolicy?> upsertRow(
    _is.DatabaseSession session,
    SlaPolicy row, {
    required _is.ColumnSelections<SlaPolicyTable> conflictColumns,
    _is.ColumnSelections<SlaPolicyTable>? updateColumns,
    _is.WhereExpressionBuilder<SlaPolicyTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SlaPolicy>(
      row,
      conflictColumns: conflictColumns(SlaPolicy.t),
      updateColumns: updateColumns?.call(SlaPolicy.t),
      updateWhere: updateWhere?.call(SlaPolicy.t),
      transaction: transaction,
    );
  }

  /// Updates all [SlaPolicy]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SlaPolicy>> update(
    _is.DatabaseSession session,
    List<SlaPolicy> rows, {
    _is.ColumnSelections<SlaPolicyTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SlaPolicy>(
      rows,
      columns: columns?.call(SlaPolicy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SlaPolicy]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SlaPolicy> updateRow(
    _is.DatabaseSession session,
    SlaPolicy row, {
    _is.ColumnSelections<SlaPolicyTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SlaPolicy>(
      row,
      columns: columns?.call(SlaPolicy.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SlaPolicy] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SlaPolicy?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SlaPolicyUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SlaPolicy>(
      id,
      columnValues: columnValues(SlaPolicy.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SlaPolicy]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SlaPolicy>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SlaPolicyUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SlaPolicyTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SlaPolicyTable>? orderBy,
    _is.OrderByListBuilder<SlaPolicyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SlaPolicy>(
      columnValues: columnValues(SlaPolicy.t.updateTable),
      where: where(SlaPolicy.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SlaPolicy.t),
      orderByList: orderByList?.call(SlaPolicy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SlaPolicy]s in the list and returns the deleted rows.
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
  Future<List<SlaPolicy>> delete(
    _is.DatabaseSession session,
    List<SlaPolicy> rows, {
    _is.OrderByBuilder<SlaPolicyTable>? orderBy,
    _is.OrderByListBuilder<SlaPolicyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SlaPolicy>(
      rows,
      orderBy: orderBy?.call(SlaPolicy.t),
      orderByList: orderByList?.call(SlaPolicy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SlaPolicy].
  Future<SlaPolicy> deleteRow(
    _is.DatabaseSession session,
    SlaPolicy row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SlaPolicy>(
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
  Future<List<SlaPolicy>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SlaPolicyTable> where,
    _is.OrderByBuilder<SlaPolicyTable>? orderBy,
    _is.OrderByListBuilder<SlaPolicyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SlaPolicy>(
      where: where(SlaPolicy.t),
      orderBy: orderBy?.call(SlaPolicy.t),
      orderByList: orderByList?.call(SlaPolicy.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SlaPolicyTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SlaPolicy>(
      where: where?.call(SlaPolicy.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SlaPolicy] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SlaPolicyTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SlaPolicy>(
      where: where(SlaPolicy.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
