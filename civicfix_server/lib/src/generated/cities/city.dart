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

abstract class City implements _is.TableRow<int?>, _is.ProtocolSerialization {
  City._({
    this.id,
    required this.name,
    required this.code,
    required this.state,
    required this.countryCode,
    required this.timezone,
    required this.isActive,
    required this.createdAt,
  });

  factory City({
    int? id,
    required String name,
    required String code,
    required String state,
    required String countryCode,
    required String timezone,
    required bool isActive,
    required DateTime createdAt,
  }) = _CityImpl;

  factory City.fromJson(Map<String, dynamic> jsonSerialization) {
    return City(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      code: jsonSerialization['code'] as String,
      state: jsonSerialization['state'] as String,
      countryCode: jsonSerialization['countryCode'] as String,
      timezone: jsonSerialization['timezone'] as String,
      isActive: _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CityTable();

  static const db = CityRepository._();

  @override
  int? id;

  String name;

  String code;

  String state;

  String countryCode;

  String timezone;

  bool isActive;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [City]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  City copyWith({
    int? id,
    String? name,
    String? code,
    String? state,
    String? countryCode,
    String? timezone,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'City',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'state': state,
      'countryCode': countryCode,
      'timezone': timezone,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'City',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'state': state,
      'countryCode': countryCode,
      'timezone': timezone,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  static CityInclude include() {
    return CityInclude._();
  }

  static CityIncludeList includeList({
    _is.WhereExpressionBuilder<CityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CityTable>? orderBy,
    _is.OrderByListBuilder<CityTable>? orderByList,
    CityInclude? include,
  }) {
    return CityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(City.t),
      orderByList: orderByList?.call(City.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CityImpl extends City {
  _CityImpl({
    int? id,
    required String name,
    required String code,
    required String state,
    required String countryCode,
    required String timezone,
    required bool isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         code: code,
         state: state,
         countryCode: countryCode,
         timezone: timezone,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [City]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  City copyWith({
    Object? id = _Undefined,
    String? name,
    String? code,
    String? state,
    String? countryCode,
    String? timezone,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return City(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      state: state ?? this.state,
      countryCode: countryCode ?? this.countryCode,
      timezone: timezone ?? this.timezone,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CityUpdateTable extends _is.UpdateTable<CityTable> {
  CityUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> state(String value) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<String, String> countryCode(String value) => _is.ColumnValue(
    table.countryCode,
    value,
  );

  _is.ColumnValue<String, String> timezone(String value) => _is.ColumnValue(
    table.timezone,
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

class CityTable extends _is.Table<int?> {
  CityTable({super.tableRelation}) : super(tableName: 'city') {
    updateTable = CityUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    state = _is.ColumnString(
      'state',
      this,
    );
    countryCode = _is.ColumnString(
      'countryCode',
      this,
    );
    timezone = _is.ColumnString(
      'timezone',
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

  late final CityUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString code;

  late final _is.ColumnString state;

  late final _is.ColumnString countryCode;

  late final _is.ColumnString timezone;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    code,
    state,
    countryCode,
    timezone,
    isActive,
    createdAt,
  ];
}

class CityInclude extends _is.IncludeObject {
  CityInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => City.t;
}

class CityIncludeList extends _is.IncludeList {
  CityIncludeList._({
    _is.WhereExpressionBuilder<CityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(City.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => City.t;
}

class CityRepository {
  const CityRepository._();

  /// Returns a list of [City]s matching the given query parameters.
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
  Future<List<City>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CityTable>? orderBy,
    _is.OrderByListBuilder<CityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<City>(
      where: where?.call(City.t),
      orderBy: orderBy?.call(City.t),
      orderByList: orderByList?.call(City.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [City]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `City.t`.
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
  _ida.Stream<List<City>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CityTable>? orderBy,
    _is.OrderByListBuilder<CityTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<City>(
      where: where?.call(City.t),
      orderBy: orderBy?.call(City.t),
      orderByList: orderByList?.call(City.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [City] matching the given query parameters.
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
  Future<City?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CityTable>? where,
    int? offset,
    _is.OrderByBuilder<CityTable>? orderBy,
    _is.OrderByListBuilder<CityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<City>(
      where: where?.call(City.t),
      orderBy: orderBy?.call(City.t),
      orderByList: orderByList?.call(City.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [City] by its [id] or null if no such row exists.
  Future<City?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<City>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [City]s in the list and returns the inserted rows.
  ///
  /// The returned [City]s will have their `id` fields set.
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
  Future<List<City>> insert(
    _is.DatabaseSession session,
    List<City> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<City>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [City] and returns the inserted row.
  ///
  /// The returned [City] will have its `id` field set.
  Future<City> insertRow(
    _is.DatabaseSession session,
    City row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<City>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [City]s in the list and returns the resulting rows.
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
  /// The returned [City]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<City>> upsert(
    _is.DatabaseSession session,
    List<City> rows, {
    required _is.ColumnSelections<CityTable> conflictColumns,
    _is.ColumnSelections<CityTable>? updateColumns,
    _is.WhereExpressionBuilder<CityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<City>(
      rows,
      conflictColumns: conflictColumns(City.t),
      updateColumns: updateColumns?.call(City.t),
      updateWhere: updateWhere?.call(City.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [City] and returns the resulting row.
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
  /// The returned [City] will have its `id` field set.
  Future<City?> upsertRow(
    _is.DatabaseSession session,
    City row, {
    required _is.ColumnSelections<CityTable> conflictColumns,
    _is.ColumnSelections<CityTable>? updateColumns,
    _is.WhereExpressionBuilder<CityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<City>(
      row,
      conflictColumns: conflictColumns(City.t),
      updateColumns: updateColumns?.call(City.t),
      updateWhere: updateWhere?.call(City.t),
      transaction: transaction,
    );
  }

  /// Updates all [City]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<City>> update(
    _is.DatabaseSession session,
    List<City> rows, {
    _is.ColumnSelections<CityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<City>(
      rows,
      columns: columns?.call(City.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [City]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<City> updateRow(
    _is.DatabaseSession session,
    City row, {
    _is.ColumnSelections<CityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<City>(
      row,
      columns: columns?.call(City.t),
      transaction: transaction,
    );
  }

  /// Updates a single [City] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<City?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CityUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<City>(
      id,
      columnValues: columnValues(City.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [City]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<City>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CityUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CityTable>? orderBy,
    _is.OrderByListBuilder<CityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<City>(
      columnValues: columnValues(City.t.updateTable),
      where: where(City.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(City.t),
      orderByList: orderByList?.call(City.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [City]s in the list and returns the deleted rows.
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
  Future<List<City>> delete(
    _is.DatabaseSession session,
    List<City> rows, {
    _is.OrderByBuilder<CityTable>? orderBy,
    _is.OrderByListBuilder<CityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<City>(
      rows,
      orderBy: orderBy?.call(City.t),
      orderByList: orderByList?.call(City.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [City].
  Future<City> deleteRow(
    _is.DatabaseSession session,
    City row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<City>(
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
  Future<List<City>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CityTable> where,
    _is.OrderByBuilder<CityTable>? orderBy,
    _is.OrderByListBuilder<CityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<City>(
      where: where(City.t),
      orderBy: orderBy?.call(City.t),
      orderByList: orderByList?.call(City.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<City>(
      where: where?.call(City.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [City] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<City>(
      where: where(City.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
