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

abstract class Ward implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Ward._({
    this.id,
    required this.cityId,
    required this.name,
    required this.code,
    this.circleName,
    this.centerLatitude,
    this.centerLongitude,
    this.boundaryGeoJson,
    required this.isActive,
    required this.createdAt,
  });

  factory Ward({
    int? id,
    required int cityId,
    required String name,
    required String code,
    String? circleName,
    double? centerLatitude,
    double? centerLongitude,
    String? boundaryGeoJson,
    required bool isActive,
    required DateTime createdAt,
  }) = _WardImpl;

  factory Ward.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ward(
      id: jsonSerialization['id'] as int?,
      cityId: jsonSerialization['cityId'] as int,
      name: jsonSerialization['name'] as String,
      code: jsonSerialization['code'] as String,
      circleName: jsonSerialization['circleName'] as String?,
      centerLatitude: (jsonSerialization['centerLatitude'] as num?)?.toDouble(),
      centerLongitude: (jsonSerialization['centerLongitude'] as num?)
          ?.toDouble(),
      boundaryGeoJson: jsonSerialization['boundaryGeoJson'] as String?,
      isActive: _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = WardTable();

  static const db = WardRepository._();

  @override
  int? id;

  int cityId;

  String name;

  String code;

  String? circleName;

  double? centerLatitude;

  double? centerLongitude;

  String? boundaryGeoJson;

  bool isActive;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Ward]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Ward copyWith({
    int? id,
    int? cityId,
    String? name,
    String? code,
    String? circleName,
    double? centerLatitude,
    double? centerLongitude,
    String? boundaryGeoJson,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ward',
      if (id != null) 'id': id,
      'cityId': cityId,
      'name': name,
      'code': code,
      if (circleName != null) 'circleName': circleName,
      if (centerLatitude != null) 'centerLatitude': centerLatitude,
      if (centerLongitude != null) 'centerLongitude': centerLongitude,
      if (boundaryGeoJson != null) 'boundaryGeoJson': boundaryGeoJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ward',
      if (id != null) 'id': id,
      'cityId': cityId,
      'name': name,
      'code': code,
      if (circleName != null) 'circleName': circleName,
      if (centerLatitude != null) 'centerLatitude': centerLatitude,
      if (centerLongitude != null) 'centerLongitude': centerLongitude,
      if (boundaryGeoJson != null) 'boundaryGeoJson': boundaryGeoJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  static WardInclude include() {
    return WardInclude._();
  }

  static WardIncludeList includeList({
    _is.WhereExpressionBuilder<WardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WardTable>? orderBy,
    _is.OrderByListBuilder<WardTable>? orderByList,
    WardInclude? include,
  }) {
    return WardIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ward.t),
      orderByList: orderByList?.call(Ward.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WardImpl extends Ward {
  _WardImpl({
    int? id,
    required int cityId,
    required String name,
    required String code,
    String? circleName,
    double? centerLatitude,
    double? centerLongitude,
    String? boundaryGeoJson,
    required bool isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         cityId: cityId,
         name: name,
         code: code,
         circleName: circleName,
         centerLatitude: centerLatitude,
         centerLongitude: centerLongitude,
         boundaryGeoJson: boundaryGeoJson,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Ward]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Ward copyWith({
    Object? id = _Undefined,
    int? cityId,
    String? name,
    String? code,
    Object? circleName = _Undefined,
    Object? centerLatitude = _Undefined,
    Object? centerLongitude = _Undefined,
    Object? boundaryGeoJson = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return Ward(
      id: id is int? ? id : this.id,
      cityId: cityId ?? this.cityId,
      name: name ?? this.name,
      code: code ?? this.code,
      circleName: circleName is String? ? circleName : this.circleName,
      centerLatitude: centerLatitude is double?
          ? centerLatitude
          : this.centerLatitude,
      centerLongitude: centerLongitude is double?
          ? centerLongitude
          : this.centerLongitude,
      boundaryGeoJson: boundaryGeoJson is String?
          ? boundaryGeoJson
          : this.boundaryGeoJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class WardUpdateTable extends _is.UpdateTable<WardTable> {
  WardUpdateTable(super.table);

  _is.ColumnValue<int, int> cityId(int value) => _is.ColumnValue(
    table.cityId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> circleName(String? value) => _is.ColumnValue(
    table.circleName,
    value,
  );

  _is.ColumnValue<double, double> centerLatitude(double? value) =>
      _is.ColumnValue(
        table.centerLatitude,
        value,
      );

  _is.ColumnValue<double, double> centerLongitude(double? value) =>
      _is.ColumnValue(
        table.centerLongitude,
        value,
      );

  _is.ColumnValue<String, String> boundaryGeoJson(String? value) =>
      _is.ColumnValue(
        table.boundaryGeoJson,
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
}

class WardTable extends _is.Table<int?> {
  WardTable({super.tableRelation}) : super(tableName: 'ward') {
    updateTable = WardUpdateTable(this);
    cityId = _is.ColumnInt(
      'cityId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    circleName = _is.ColumnString(
      'circleName',
      this,
    );
    centerLatitude = _is.ColumnDouble(
      'centerLatitude',
      this,
    );
    centerLongitude = _is.ColumnDouble(
      'centerLongitude',
      this,
    );
    boundaryGeoJson = _is.ColumnString(
      'boundaryGeoJson',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final WardUpdateTable updateTable;

  late final _is.ColumnInt cityId;

  late final _is.ColumnString name;

  late final _is.ColumnString code;

  late final _is.ColumnString circleName;

  late final _is.ColumnDouble centerLatitude;

  late final _is.ColumnDouble centerLongitude;

  late final _is.ColumnString boundaryGeoJson;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    cityId,
    name,
    code,
    circleName,
    centerLatitude,
    centerLongitude,
    boundaryGeoJson,
    isActive,
    createdAt,
  ];
}

class WardInclude extends _is.IncludeObject {
  WardInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Ward.t;
}

class WardIncludeList extends _is.IncludeList {
  WardIncludeList._({
    _is.WhereExpressionBuilder<WardTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Ward.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Ward.t;
}

class WardRepository {
  const WardRepository._();

  /// Returns a list of [Ward]s matching the given query parameters.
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
  Future<List<Ward>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WardTable>? orderBy,
    _is.OrderByListBuilder<WardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Ward>(
      where: where?.call(Ward.t),
      orderBy: orderBy?.call(Ward.t),
      orderByList: orderByList?.call(Ward.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Ward]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Ward.t`.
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
  _ida.Stream<List<Ward>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WardTable>? orderBy,
    _is.OrderByListBuilder<WardTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Ward>(
      where: where?.call(Ward.t),
      orderBy: orderBy?.call(Ward.t),
      orderByList: orderByList?.call(Ward.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Ward] matching the given query parameters.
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
  Future<Ward?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WardTable>? where,
    int? offset,
    _is.OrderByBuilder<WardTable>? orderBy,
    _is.OrderByListBuilder<WardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Ward>(
      where: where?.call(Ward.t),
      orderBy: orderBy?.call(Ward.t),
      orderByList: orderByList?.call(Ward.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Ward] by its [id] or null if no such row exists.
  Future<Ward?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Ward>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Ward]s in the list and returns the inserted rows.
  ///
  /// The returned [Ward]s will have their `id` fields set.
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
  Future<List<Ward>> insert(
    _is.DatabaseSession session,
    List<Ward> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Ward>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Ward] and returns the inserted row.
  ///
  /// The returned [Ward] will have its `id` field set.
  Future<Ward> insertRow(
    _is.DatabaseSession session,
    Ward row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Ward>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Ward]s in the list and returns the resulting rows.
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
  /// The returned [Ward]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ward>> upsert(
    _is.DatabaseSession session,
    List<Ward> rows, {
    required _is.ColumnSelections<WardTable> conflictColumns,
    _is.ColumnSelections<WardTable>? updateColumns,
    _is.WhereExpressionBuilder<WardTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Ward>(
      rows,
      conflictColumns: conflictColumns(Ward.t),
      updateColumns: updateColumns?.call(Ward.t),
      updateWhere: updateWhere?.call(Ward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Ward] and returns the resulting row.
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
  /// The returned [Ward] will have its `id` field set.
  Future<Ward?> upsertRow(
    _is.DatabaseSession session,
    Ward row, {
    required _is.ColumnSelections<WardTable> conflictColumns,
    _is.ColumnSelections<WardTable>? updateColumns,
    _is.WhereExpressionBuilder<WardTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Ward>(
      row,
      conflictColumns: conflictColumns(Ward.t),
      updateColumns: updateColumns?.call(Ward.t),
      updateWhere: updateWhere?.call(Ward.t),
      transaction: transaction,
    );
  }

  /// Updates all [Ward]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ward>> update(
    _is.DatabaseSession session,
    List<Ward> rows, {
    _is.ColumnSelections<WardTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Ward>(
      rows,
      columns: columns?.call(Ward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Ward]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Ward> updateRow(
    _is.DatabaseSession session,
    Ward row, {
    _is.ColumnSelections<WardTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Ward>(
      row,
      columns: columns?.call(Ward.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ward] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Ward?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<WardUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Ward>(
      id,
      columnValues: columnValues(Ward.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Ward]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ward>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WardUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<WardTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WardTable>? orderBy,
    _is.OrderByListBuilder<WardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Ward>(
      columnValues: columnValues(Ward.t.updateTable),
      where: where(Ward.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ward.t),
      orderByList: orderByList?.call(Ward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Ward]s in the list and returns the deleted rows.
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
  Future<List<Ward>> delete(
    _is.DatabaseSession session,
    List<Ward> rows, {
    _is.OrderByBuilder<WardTable>? orderBy,
    _is.OrderByListBuilder<WardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Ward>(
      rows,
      orderBy: orderBy?.call(Ward.t),
      orderByList: orderByList?.call(Ward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Ward].
  Future<Ward> deleteRow(
    _is.DatabaseSession session,
    Ward row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Ward>(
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
  Future<List<Ward>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WardTable> where,
    _is.OrderByBuilder<WardTable>? orderBy,
    _is.OrderByListBuilder<WardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Ward>(
      where: where(Ward.t),
      orderBy: orderBy?.call(Ward.t),
      orderByList: orderByList?.call(Ward.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WardTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Ward>(
      where: where?.call(Ward.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Ward] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WardTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Ward>(
      where: where(Ward.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
