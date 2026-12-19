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

abstract class ProcessedIntegrationEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProcessedIntegrationEvent._({
    this.id,
    required this.eventId,
    required this.route,
    required this.payloadHash,
    required this.responseJson,
    DateTime? processedAt,
  }) : processedAt = processedAt ?? DateTime.now();

  factory ProcessedIntegrationEvent({
    int? id,
    required String eventId,
    required String route,
    required String payloadHash,
    required String responseJson,
    DateTime? processedAt,
  }) = _ProcessedIntegrationEventImpl;

  factory ProcessedIntegrationEvent.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ProcessedIntegrationEvent(
      id: jsonSerialization['id'] as int?,
      eventId: jsonSerialization['eventId'] as String,
      route: jsonSerialization['route'] as String,
      payloadHash: jsonSerialization['payloadHash'] as String,
      responseJson: jsonSerialization['responseJson'] as String,
      processedAt: jsonSerialization['processedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['processedAt'],
            ),
    );
  }

  static final t = ProcessedIntegrationEventTable();

  static const db = ProcessedIntegrationEventRepository._();

  @override
  int? id;

  String eventId;

  String route;

  String payloadHash;

  String responseJson;

  DateTime processedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProcessedIntegrationEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProcessedIntegrationEvent copyWith({
    int? id,
    String? eventId,
    String? route,
    String? payloadHash,
    String? responseJson,
    DateTime? processedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProcessedIntegrationEvent',
      if (id != null) 'id': id,
      'eventId': eventId,
      'route': route,
      'payloadHash': payloadHash,
      'responseJson': responseJson,
      'processedAt': processedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProcessedIntegrationEvent',
      if (id != null) 'id': id,
      'eventId': eventId,
      'route': route,
      'payloadHash': payloadHash,
      'responseJson': responseJson,
      'processedAt': processedAt.toJson(),
    };
  }

  static ProcessedIntegrationEventInclude include() {
    return ProcessedIntegrationEventInclude._();
  }

  static ProcessedIntegrationEventIncludeList includeList({
    _is.WhereExpressionBuilder<ProcessedIntegrationEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProcessedIntegrationEventTable>? orderBy,
    _is.OrderByListBuilder<ProcessedIntegrationEventTable>? orderByList,
    ProcessedIntegrationEventInclude? include,
  }) {
    return ProcessedIntegrationEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProcessedIntegrationEvent.t),
      orderByList: orderByList?.call(ProcessedIntegrationEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProcessedIntegrationEventImpl extends ProcessedIntegrationEvent {
  _ProcessedIntegrationEventImpl({
    int? id,
    required String eventId,
    required String route,
    required String payloadHash,
    required String responseJson,
    DateTime? processedAt,
  }) : super._(
         id: id,
         eventId: eventId,
         route: route,
         payloadHash: payloadHash,
         responseJson: responseJson,
         processedAt: processedAt,
       );

  /// Returns a shallow copy of this [ProcessedIntegrationEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProcessedIntegrationEvent copyWith({
    Object? id = _Undefined,
    String? eventId,
    String? route,
    String? payloadHash,
    String? responseJson,
    DateTime? processedAt,
  }) {
    return ProcessedIntegrationEvent(
      id: id is int? ? id : this.id,
      eventId: eventId ?? this.eventId,
      route: route ?? this.route,
      payloadHash: payloadHash ?? this.payloadHash,
      responseJson: responseJson ?? this.responseJson,
      processedAt: processedAt ?? this.processedAt,
    );
  }
}

class ProcessedIntegrationEventUpdateTable
    extends _is.UpdateTable<ProcessedIntegrationEventTable> {
  ProcessedIntegrationEventUpdateTable(super.table);

  _is.ColumnValue<String, String> eventId(String value) => _is.ColumnValue(
    table.eventId,
    value,
  );

  _is.ColumnValue<String, String> route(String value) => _is.ColumnValue(
    table.route,
    value,
  );

  _is.ColumnValue<String, String> payloadHash(String value) => _is.ColumnValue(
    table.payloadHash,
    value,
  );

  _is.ColumnValue<String, String> responseJson(String value) => _is.ColumnValue(
    table.responseJson,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> processedAt(DateTime value) =>
      _is.ColumnValue(
        table.processedAt,
        value,
      );
}

class ProcessedIntegrationEventTable extends _is.Table<int?> {
  ProcessedIntegrationEventTable({super.tableRelation})
    : super(tableName: 'processed_integration_event') {
    updateTable = ProcessedIntegrationEventUpdateTable(this);
    eventId = _is.ColumnString(
      'eventId',
      this,
    );
    route = _is.ColumnString(
      'route',
      this,
    );
    payloadHash = _is.ColumnString(
      'payloadHash',
      this,
    );
    responseJson = _is.ColumnString(
      'responseJson',
      this,
    );
    processedAt = _is.ColumnDateTime(
      'processedAt',
      this,
      hasDefault: true,
    );
  }

  late final ProcessedIntegrationEventUpdateTable updateTable;

  late final _is.ColumnString eventId;

  late final _is.ColumnString route;

  late final _is.ColumnString payloadHash;

  late final _is.ColumnString responseJson;

  late final _is.ColumnDateTime processedAt;

  @override
  List<_is.Column> get columns => [
    id,
    eventId,
    route,
    payloadHash,
    responseJson,
    processedAt,
  ];
}

class ProcessedIntegrationEventInclude extends _is.IncludeObject {
  ProcessedIntegrationEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProcessedIntegrationEvent.t;
}

class ProcessedIntegrationEventIncludeList extends _is.IncludeList {
  ProcessedIntegrationEventIncludeList._({
    _is.WhereExpressionBuilder<ProcessedIntegrationEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProcessedIntegrationEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProcessedIntegrationEvent.t;
}

class ProcessedIntegrationEventRepository {
  const ProcessedIntegrationEventRepository._();

  /// Returns a list of [ProcessedIntegrationEvent]s matching the given query parameters.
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
  Future<List<ProcessedIntegrationEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProcessedIntegrationEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProcessedIntegrationEventTable>? orderBy,
    _is.OrderByListBuilder<ProcessedIntegrationEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProcessedIntegrationEvent>(
      where: where?.call(ProcessedIntegrationEvent.t),
      orderBy: orderBy?.call(ProcessedIntegrationEvent.t),
      orderByList: orderByList?.call(ProcessedIntegrationEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProcessedIntegrationEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProcessedIntegrationEvent.t`.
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
  _ida.Stream<List<ProcessedIntegrationEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProcessedIntegrationEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProcessedIntegrationEventTable>? orderBy,
    _is.OrderByListBuilder<ProcessedIntegrationEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProcessedIntegrationEvent>(
      where: where?.call(ProcessedIntegrationEvent.t),
      orderBy: orderBy?.call(ProcessedIntegrationEvent.t),
      orderByList: orderByList?.call(ProcessedIntegrationEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProcessedIntegrationEvent] matching the given query parameters.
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
  Future<ProcessedIntegrationEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProcessedIntegrationEventTable>? where,
    int? offset,
    _is.OrderByBuilder<ProcessedIntegrationEventTable>? orderBy,
    _is.OrderByListBuilder<ProcessedIntegrationEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProcessedIntegrationEvent>(
      where: where?.call(ProcessedIntegrationEvent.t),
      orderBy: orderBy?.call(ProcessedIntegrationEvent.t),
      orderByList: orderByList?.call(ProcessedIntegrationEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProcessedIntegrationEvent] by its [id] or null if no such row exists.
  Future<ProcessedIntegrationEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProcessedIntegrationEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProcessedIntegrationEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [ProcessedIntegrationEvent]s will have their `id` fields set.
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
  Future<List<ProcessedIntegrationEvent>> insert(
    _is.DatabaseSession session,
    List<ProcessedIntegrationEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProcessedIntegrationEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProcessedIntegrationEvent] and returns the inserted row.
  ///
  /// The returned [ProcessedIntegrationEvent] will have its `id` field set.
  Future<ProcessedIntegrationEvent> insertRow(
    _is.DatabaseSession session,
    ProcessedIntegrationEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProcessedIntegrationEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProcessedIntegrationEvent]s in the list and returns the resulting rows.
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
  /// The returned [ProcessedIntegrationEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProcessedIntegrationEvent>> upsert(
    _is.DatabaseSession session,
    List<ProcessedIntegrationEvent> rows, {
    required _is.ColumnSelections<ProcessedIntegrationEventTable>
    conflictColumns,
    _is.ColumnSelections<ProcessedIntegrationEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ProcessedIntegrationEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProcessedIntegrationEvent>(
      rows,
      conflictColumns: conflictColumns(ProcessedIntegrationEvent.t),
      updateColumns: updateColumns?.call(ProcessedIntegrationEvent.t),
      updateWhere: updateWhere?.call(ProcessedIntegrationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProcessedIntegrationEvent] and returns the resulting row.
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
  /// The returned [ProcessedIntegrationEvent] will have its `id` field set.
  Future<ProcessedIntegrationEvent?> upsertRow(
    _is.DatabaseSession session,
    ProcessedIntegrationEvent row, {
    required _is.ColumnSelections<ProcessedIntegrationEventTable>
    conflictColumns,
    _is.ColumnSelections<ProcessedIntegrationEventTable>? updateColumns,
    _is.WhereExpressionBuilder<ProcessedIntegrationEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProcessedIntegrationEvent>(
      row,
      conflictColumns: conflictColumns(ProcessedIntegrationEvent.t),
      updateColumns: updateColumns?.call(ProcessedIntegrationEvent.t),
      updateWhere: updateWhere?.call(ProcessedIntegrationEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProcessedIntegrationEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProcessedIntegrationEvent>> update(
    _is.DatabaseSession session,
    List<ProcessedIntegrationEvent> rows, {
    _is.ColumnSelections<ProcessedIntegrationEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProcessedIntegrationEvent>(
      rows,
      columns: columns?.call(ProcessedIntegrationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProcessedIntegrationEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProcessedIntegrationEvent> updateRow(
    _is.DatabaseSession session,
    ProcessedIntegrationEvent row, {
    _is.ColumnSelections<ProcessedIntegrationEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProcessedIntegrationEvent>(
      row,
      columns: columns?.call(ProcessedIntegrationEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProcessedIntegrationEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProcessedIntegrationEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProcessedIntegrationEventUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProcessedIntegrationEvent>(
      id,
      columnValues: columnValues(ProcessedIntegrationEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProcessedIntegrationEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProcessedIntegrationEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProcessedIntegrationEventUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ProcessedIntegrationEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProcessedIntegrationEventTable>? orderBy,
    _is.OrderByListBuilder<ProcessedIntegrationEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProcessedIntegrationEvent>(
      columnValues: columnValues(ProcessedIntegrationEvent.t.updateTable),
      where: where(ProcessedIntegrationEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProcessedIntegrationEvent.t),
      orderByList: orderByList?.call(ProcessedIntegrationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProcessedIntegrationEvent]s in the list and returns the deleted rows.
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
  Future<List<ProcessedIntegrationEvent>> delete(
    _is.DatabaseSession session,
    List<ProcessedIntegrationEvent> rows, {
    _is.OrderByBuilder<ProcessedIntegrationEventTable>? orderBy,
    _is.OrderByListBuilder<ProcessedIntegrationEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProcessedIntegrationEvent>(
      rows,
      orderBy: orderBy?.call(ProcessedIntegrationEvent.t),
      orderByList: orderByList?.call(ProcessedIntegrationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProcessedIntegrationEvent].
  Future<ProcessedIntegrationEvent> deleteRow(
    _is.DatabaseSession session,
    ProcessedIntegrationEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProcessedIntegrationEvent>(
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
  Future<List<ProcessedIntegrationEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProcessedIntegrationEventTable> where,
    _is.OrderByBuilder<ProcessedIntegrationEventTable>? orderBy,
    _is.OrderByListBuilder<ProcessedIntegrationEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProcessedIntegrationEvent>(
      where: where(ProcessedIntegrationEvent.t),
      orderBy: orderBy?.call(ProcessedIntegrationEvent.t),
      orderByList: orderByList?.call(ProcessedIntegrationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProcessedIntegrationEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProcessedIntegrationEvent>(
      where: where?.call(ProcessedIntegrationEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProcessedIntegrationEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProcessedIntegrationEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProcessedIntegrationEvent>(
      where: where(ProcessedIntegrationEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
