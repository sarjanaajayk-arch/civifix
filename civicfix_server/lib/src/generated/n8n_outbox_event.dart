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
import 'outbox_delivery_status.dart' as _ibyj0o2w;

abstract class N8nOutboxEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  N8nOutboxEvent._({
    this.id,
    required this.eventId,
    required this.eventType,
    required this.aggregateType,
    required this.aggregateId,
    required this.payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    this.lastAttemptAt,
    this.nextAttemptAt,
    this.deliveredAt,
    this.lastError,
  }) : deliveryStatus =
           deliveryStatus ?? _ibyj0o2w.OutboxDeliveryStatus.pending,
       attemptCount = attemptCount ?? 0,
       maxAttempts = maxAttempts ?? 5,
       createdAt = createdAt ?? DateTime.now();

  factory N8nOutboxEvent({
    int? id,
    required String eventId,
    required String eventType,
    required String aggregateType,
    required String aggregateId,
    required String payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    DateTime? lastAttemptAt,
    DateTime? nextAttemptAt,
    DateTime? deliveredAt,
    String? lastError,
  }) = _N8nOutboxEventImpl;

  factory N8nOutboxEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return N8nOutboxEvent(
      id: jsonSerialization['id'] as int?,
      eventId: jsonSerialization['eventId'] as String,
      eventType: jsonSerialization['eventType'] as String,
      aggregateType: jsonSerialization['aggregateType'] as String,
      aggregateId: jsonSerialization['aggregateId'] as String,
      payloadJson: jsonSerialization['payloadJson'] as String,
      deliveryStatus: jsonSerialization['deliveryStatus'] == null
          ? null
          : _ibyj0o2w.OutboxDeliveryStatus.fromJson(
              (jsonSerialization['deliveryStatus'] as String),
            ),
      attemptCount: jsonSerialization['attemptCount'] as int?,
      maxAttempts: jsonSerialization['maxAttempts'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastAttemptAt: jsonSerialization['lastAttemptAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastAttemptAt'],
            ),
      nextAttemptAt: jsonSerialization['nextAttemptAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextAttemptAt'],
            ),
      deliveredAt: jsonSerialization['deliveredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['deliveredAt'],
            ),
      lastError: jsonSerialization['lastError'] as String?,
    );
  }

  static final t = N8nOutboxEventTable();

  static const db = N8nOutboxEventRepository._();

  @override
  int? id;

  String eventId;

  String eventType;

  String aggregateType;

  String aggregateId;

  String payloadJson;

  _ibyj0o2w.OutboxDeliveryStatus deliveryStatus;

  int attemptCount;

  int maxAttempts;

  DateTime createdAt;

  DateTime? lastAttemptAt;

  DateTime? nextAttemptAt;

  DateTime? deliveredAt;

  String? lastError;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [N8nOutboxEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  N8nOutboxEvent copyWith({
    int? id,
    String? eventId,
    String? eventType,
    String? aggregateType,
    String? aggregateId,
    String? payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    DateTime? lastAttemptAt = const _is.$UndefinedDateTime(),
    DateTime? nextAttemptAt = const _is.$UndefinedDateTime(),
    DateTime? deliveredAt = const _is.$UndefinedDateTime(),
    String? lastError,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'N8nOutboxEvent',
      if (id != null) 'id': id,
      'eventId': eventId,
      'eventType': eventType,
      'aggregateType': aggregateType,
      'aggregateId': aggregateId,
      'payloadJson': payloadJson,
      'deliveryStatus': deliveryStatus.toJson(),
      'attemptCount': attemptCount,
      'maxAttempts': maxAttempts,
      'createdAt': createdAt.toJson(),
      if (lastAttemptAt != null) 'lastAttemptAt': lastAttemptAt?.toJson(),
      if (nextAttemptAt != null) 'nextAttemptAt': nextAttemptAt?.toJson(),
      if (deliveredAt != null) 'deliveredAt': deliveredAt?.toJson(),
      if (lastError != null) 'lastError': lastError,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'N8nOutboxEvent',
      if (id != null) 'id': id,
      'eventId': eventId,
      'eventType': eventType,
      'aggregateType': aggregateType,
      'aggregateId': aggregateId,
      'payloadJson': payloadJson,
      'deliveryStatus': deliveryStatus.toJson(),
      'attemptCount': attemptCount,
      'maxAttempts': maxAttempts,
      'createdAt': createdAt.toJson(),
      if (lastAttemptAt != null) 'lastAttemptAt': lastAttemptAt?.toJson(),
      if (nextAttemptAt != null) 'nextAttemptAt': nextAttemptAt?.toJson(),
      if (deliveredAt != null) 'deliveredAt': deliveredAt?.toJson(),
      if (lastError != null) 'lastError': lastError,
    };
  }

  static N8nOutboxEventInclude include() {
    return N8nOutboxEventInclude._();
  }

  static N8nOutboxEventIncludeList includeList({
    _is.WhereExpressionBuilder<N8nOutboxEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<N8nOutboxEventTable>? orderBy,
    _is.OrderByListBuilder<N8nOutboxEventTable>? orderByList,
    N8nOutboxEventInclude? include,
  }) {
    return N8nOutboxEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(N8nOutboxEvent.t),
      orderByList: orderByList?.call(N8nOutboxEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _N8nOutboxEventImpl extends N8nOutboxEvent {
  _N8nOutboxEventImpl({
    int? id,
    required String eventId,
    required String eventType,
    required String aggregateType,
    required String aggregateId,
    required String payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    DateTime? lastAttemptAt,
    DateTime? nextAttemptAt,
    DateTime? deliveredAt,
    String? lastError,
  }) : super._(
         id: id,
         eventId: eventId,
         eventType: eventType,
         aggregateType: aggregateType,
         aggregateId: aggregateId,
         payloadJson: payloadJson,
         deliveryStatus: deliveryStatus,
         attemptCount: attemptCount,
         maxAttempts: maxAttempts,
         createdAt: createdAt,
         lastAttemptAt: lastAttemptAt,
         nextAttemptAt: nextAttemptAt,
         deliveredAt: deliveredAt,
         lastError: lastError,
       );

  /// Returns a shallow copy of this [N8nOutboxEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  N8nOutboxEvent copyWith({
    Object? id = _Undefined,
    String? eventId,
    String? eventType,
    String? aggregateType,
    String? aggregateId,
    String? payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    DateTime? lastAttemptAt = const _is.$UndefinedDateTime(),
    DateTime? nextAttemptAt = const _is.$UndefinedDateTime(),
    DateTime? deliveredAt = const _is.$UndefinedDateTime(),
    Object? lastError = _Undefined,
  }) {
    return N8nOutboxEvent(
      id: id is int? ? id : this.id,
      eventId: eventId ?? this.eventId,
      eventType: eventType ?? this.eventType,
      aggregateType: aggregateType ?? this.aggregateType,
      aggregateId: aggregateId ?? this.aggregateId,
      payloadJson: payloadJson ?? this.payloadJson,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      attemptCount: attemptCount ?? this.attemptCount,
      maxAttempts: maxAttempts ?? this.maxAttempts,
      createdAt: createdAt ?? this.createdAt,
      lastAttemptAt: lastAttemptAt is _is.UndefinedSentinel
          ? this.lastAttemptAt
          : lastAttemptAt,
      nextAttemptAt: nextAttemptAt is _is.UndefinedSentinel
          ? this.nextAttemptAt
          : nextAttemptAt,
      deliveredAt: deliveredAt is _is.UndefinedSentinel
          ? this.deliveredAt
          : deliveredAt,
      lastError: lastError is String? ? lastError : this.lastError,
    );
  }
}

class N8nOutboxEventUpdateTable extends _is.UpdateTable<N8nOutboxEventTable> {
  N8nOutboxEventUpdateTable(super.table);

  _is.ColumnValue<String, String> eventId(String value) => _is.ColumnValue(
    table.eventId,
    value,
  );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<String, String> aggregateType(String value) =>
      _is.ColumnValue(
        table.aggregateType,
        value,
      );

  _is.ColumnValue<String, String> aggregateId(String value) => _is.ColumnValue(
    table.aggregateId,
    value,
  );

  _is.ColumnValue<String, String> payloadJson(String value) => _is.ColumnValue(
    table.payloadJson,
    value,
  );

  _is.ColumnValue<
    _ibyj0o2w.OutboxDeliveryStatus,
    _ibyj0o2w.OutboxDeliveryStatus
  >
  deliveryStatus(_ibyj0o2w.OutboxDeliveryStatus value) => _is.ColumnValue(
    table.deliveryStatus,
    value,
  );

  _is.ColumnValue<int, int> attemptCount(int value) => _is.ColumnValue(
    table.attemptCount,
    value,
  );

  _is.ColumnValue<int, int> maxAttempts(int value) => _is.ColumnValue(
    table.maxAttempts,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastAttemptAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastAttemptAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> nextAttemptAt(DateTime? value) =>
      _is.ColumnValue(
        table.nextAttemptAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> deliveredAt(DateTime? value) =>
      _is.ColumnValue(
        table.deliveredAt,
        value,
      );

  _is.ColumnValue<String, String> lastError(String? value) => _is.ColumnValue(
    table.lastError,
    value,
  );
}

class N8nOutboxEventTable extends _is.Table<int?> {
  N8nOutboxEventTable({super.tableRelation})
    : super(tableName: 'n8n_outbox_event') {
    updateTable = N8nOutboxEventUpdateTable(this);
    eventId = _is.ColumnString(
      'eventId',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    aggregateType = _is.ColumnString(
      'aggregateType',
      this,
    );
    aggregateId = _is.ColumnString(
      'aggregateId',
      this,
    );
    payloadJson = _is.ColumnString(
      'payloadJson',
      this,
    );
    deliveryStatus = _is.ColumnEnum(
      'deliveryStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    attemptCount = _is.ColumnInt(
      'attemptCount',
      this,
      hasDefault: true,
    );
    maxAttempts = _is.ColumnInt(
      'maxAttempts',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    lastAttemptAt = _is.ColumnDateTime(
      'lastAttemptAt',
      this,
    );
    nextAttemptAt = _is.ColumnDateTime(
      'nextAttemptAt',
      this,
    );
    deliveredAt = _is.ColumnDateTime(
      'deliveredAt',
      this,
    );
    lastError = _is.ColumnString(
      'lastError',
      this,
    );
  }

  late final N8nOutboxEventUpdateTable updateTable;

  late final _is.ColumnString eventId;

  late final _is.ColumnString eventType;

  late final _is.ColumnString aggregateType;

  late final _is.ColumnString aggregateId;

  late final _is.ColumnString payloadJson;

  late final _is.ColumnEnum<_ibyj0o2w.OutboxDeliveryStatus> deliveryStatus;

  late final _is.ColumnInt attemptCount;

  late final _is.ColumnInt maxAttempts;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime lastAttemptAt;

  late final _is.ColumnDateTime nextAttemptAt;

  late final _is.ColumnDateTime deliveredAt;

  late final _is.ColumnString lastError;

  @override
  List<_is.Column> get columns => [
    id,
    eventId,
    eventType,
    aggregateType,
    aggregateId,
    payloadJson,
    deliveryStatus,
    attemptCount,
    maxAttempts,
    createdAt,
    lastAttemptAt,
    nextAttemptAt,
    deliveredAt,
    lastError,
  ];
}

class N8nOutboxEventInclude extends _is.IncludeObject {
  N8nOutboxEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => N8nOutboxEvent.t;
}

class N8nOutboxEventIncludeList extends _is.IncludeList {
  N8nOutboxEventIncludeList._({
    _is.WhereExpressionBuilder<N8nOutboxEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(N8nOutboxEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => N8nOutboxEvent.t;
}

class N8nOutboxEventRepository {
  const N8nOutboxEventRepository._();

  /// Returns a list of [N8nOutboxEvent]s matching the given query parameters.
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
  Future<List<N8nOutboxEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<N8nOutboxEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<N8nOutboxEventTable>? orderBy,
    _is.OrderByListBuilder<N8nOutboxEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<N8nOutboxEvent>(
      where: where?.call(N8nOutboxEvent.t),
      orderBy: orderBy?.call(N8nOutboxEvent.t),
      orderByList: orderByList?.call(N8nOutboxEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [N8nOutboxEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `N8nOutboxEvent.t`.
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
  _ida.Stream<List<N8nOutboxEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<N8nOutboxEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<N8nOutboxEventTable>? orderBy,
    _is.OrderByListBuilder<N8nOutboxEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<N8nOutboxEvent>(
      where: where?.call(N8nOutboxEvent.t),
      orderBy: orderBy?.call(N8nOutboxEvent.t),
      orderByList: orderByList?.call(N8nOutboxEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [N8nOutboxEvent] matching the given query parameters.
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
  Future<N8nOutboxEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<N8nOutboxEventTable>? where,
    int? offset,
    _is.OrderByBuilder<N8nOutboxEventTable>? orderBy,
    _is.OrderByListBuilder<N8nOutboxEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<N8nOutboxEvent>(
      where: where?.call(N8nOutboxEvent.t),
      orderBy: orderBy?.call(N8nOutboxEvent.t),
      orderByList: orderByList?.call(N8nOutboxEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [N8nOutboxEvent] by its [id] or null if no such row exists.
  Future<N8nOutboxEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<N8nOutboxEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [N8nOutboxEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [N8nOutboxEvent]s will have their `id` fields set.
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
  Future<List<N8nOutboxEvent>> insert(
    _is.DatabaseSession session,
    List<N8nOutboxEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<N8nOutboxEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [N8nOutboxEvent] and returns the inserted row.
  ///
  /// The returned [N8nOutboxEvent] will have its `id` field set.
  Future<N8nOutboxEvent> insertRow(
    _is.DatabaseSession session,
    N8nOutboxEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<N8nOutboxEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [N8nOutboxEvent]s in the list and returns the resulting rows.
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
  /// The returned [N8nOutboxEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<N8nOutboxEvent>> upsert(
    _is.DatabaseSession session,
    List<N8nOutboxEvent> rows, {
    required _is.ColumnSelections<N8nOutboxEventTable> conflictColumns,
    _is.ColumnSelections<N8nOutboxEventTable>? updateColumns,
    _is.WhereExpressionBuilder<N8nOutboxEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<N8nOutboxEvent>(
      rows,
      conflictColumns: conflictColumns(N8nOutboxEvent.t),
      updateColumns: updateColumns?.call(N8nOutboxEvent.t),
      updateWhere: updateWhere?.call(N8nOutboxEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [N8nOutboxEvent] and returns the resulting row.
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
  /// The returned [N8nOutboxEvent] will have its `id` field set.
  Future<N8nOutboxEvent?> upsertRow(
    _is.DatabaseSession session,
    N8nOutboxEvent row, {
    required _is.ColumnSelections<N8nOutboxEventTable> conflictColumns,
    _is.ColumnSelections<N8nOutboxEventTable>? updateColumns,
    _is.WhereExpressionBuilder<N8nOutboxEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<N8nOutboxEvent>(
      row,
      conflictColumns: conflictColumns(N8nOutboxEvent.t),
      updateColumns: updateColumns?.call(N8nOutboxEvent.t),
      updateWhere: updateWhere?.call(N8nOutboxEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [N8nOutboxEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<N8nOutboxEvent>> update(
    _is.DatabaseSession session,
    List<N8nOutboxEvent> rows, {
    _is.ColumnSelections<N8nOutboxEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<N8nOutboxEvent>(
      rows,
      columns: columns?.call(N8nOutboxEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [N8nOutboxEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<N8nOutboxEvent> updateRow(
    _is.DatabaseSession session,
    N8nOutboxEvent row, {
    _is.ColumnSelections<N8nOutboxEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<N8nOutboxEvent>(
      row,
      columns: columns?.call(N8nOutboxEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [N8nOutboxEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<N8nOutboxEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<N8nOutboxEventUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<N8nOutboxEvent>(
      id,
      columnValues: columnValues(N8nOutboxEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [N8nOutboxEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<N8nOutboxEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<N8nOutboxEventUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<N8nOutboxEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<N8nOutboxEventTable>? orderBy,
    _is.OrderByListBuilder<N8nOutboxEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<N8nOutboxEvent>(
      columnValues: columnValues(N8nOutboxEvent.t.updateTable),
      where: where(N8nOutboxEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(N8nOutboxEvent.t),
      orderByList: orderByList?.call(N8nOutboxEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [N8nOutboxEvent]s in the list and returns the deleted rows.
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
  Future<List<N8nOutboxEvent>> delete(
    _is.DatabaseSession session,
    List<N8nOutboxEvent> rows, {
    _is.OrderByBuilder<N8nOutboxEventTable>? orderBy,
    _is.OrderByListBuilder<N8nOutboxEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<N8nOutboxEvent>(
      rows,
      orderBy: orderBy?.call(N8nOutboxEvent.t),
      orderByList: orderByList?.call(N8nOutboxEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [N8nOutboxEvent].
  Future<N8nOutboxEvent> deleteRow(
    _is.DatabaseSession session,
    N8nOutboxEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<N8nOutboxEvent>(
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
  Future<List<N8nOutboxEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<N8nOutboxEventTable> where,
    _is.OrderByBuilder<N8nOutboxEventTable>? orderBy,
    _is.OrderByListBuilder<N8nOutboxEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<N8nOutboxEvent>(
      where: where(N8nOutboxEvent.t),
      orderBy: orderBy?.call(N8nOutboxEvent.t),
      orderByList: orderByList?.call(N8nOutboxEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<N8nOutboxEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<N8nOutboxEvent>(
      where: where?.call(N8nOutboxEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [N8nOutboxEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<N8nOutboxEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<N8nOutboxEvent>(
      where: where(N8nOutboxEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
