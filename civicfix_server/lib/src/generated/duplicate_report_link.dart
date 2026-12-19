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
import 'duplicate_relation_type.dart' as _iwrf8p75;

abstract class DuplicateReportLink
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DuplicateReportLink._({
    this.id,
    required this.duplicateGroupId,
    required this.canonicalComplaintId,
    required this.duplicateComplaintId,
    required this.relationType,
    this.similarityScore,
    required this.linkedByUserIdentifier,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory DuplicateReportLink({
    int? id,
    required int duplicateGroupId,
    required int canonicalComplaintId,
    required int duplicateComplaintId,
    required _iwrf8p75.DuplicateRelationType relationType,
    double? similarityScore,
    required String linkedByUserIdentifier,
    String? notes,
    DateTime? createdAt,
  }) = _DuplicateReportLinkImpl;

  factory DuplicateReportLink.fromJson(Map<String, dynamic> jsonSerialization) {
    return DuplicateReportLink(
      id: jsonSerialization['id'] as int?,
      duplicateGroupId: jsonSerialization['duplicateGroupId'] as int,
      canonicalComplaintId: jsonSerialization['canonicalComplaintId'] as int,
      duplicateComplaintId: jsonSerialization['duplicateComplaintId'] as int,
      relationType: _iwrf8p75.DuplicateRelationType.fromJson(
        (jsonSerialization['relationType'] as String),
      ),
      similarityScore: (jsonSerialization['similarityScore'] as num?)
          ?.toDouble(),
      linkedByUserIdentifier:
          jsonSerialization['linkedByUserIdentifier'] as String,
      notes: jsonSerialization['notes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = DuplicateReportLinkTable();

  static const db = DuplicateReportLinkRepository._();

  @override
  int? id;

  int duplicateGroupId;

  int canonicalComplaintId;

  int duplicateComplaintId;

  _iwrf8p75.DuplicateRelationType relationType;

  double? similarityScore;

  String linkedByUserIdentifier;

  String? notes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DuplicateReportLink]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DuplicateReportLink copyWith({
    int? id,
    int? duplicateGroupId,
    int? canonicalComplaintId,
    int? duplicateComplaintId,
    _iwrf8p75.DuplicateRelationType? relationType,
    double? similarityScore,
    String? linkedByUserIdentifier,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DuplicateReportLink',
      if (id != null) 'id': id,
      'duplicateGroupId': duplicateGroupId,
      'canonicalComplaintId': canonicalComplaintId,
      'duplicateComplaintId': duplicateComplaintId,
      'relationType': relationType.toJson(),
      if (similarityScore != null) 'similarityScore': similarityScore,
      'linkedByUserIdentifier': linkedByUserIdentifier,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DuplicateReportLink',
      if (id != null) 'id': id,
      'duplicateGroupId': duplicateGroupId,
      'canonicalComplaintId': canonicalComplaintId,
      'duplicateComplaintId': duplicateComplaintId,
      'relationType': relationType.toJson(),
      if (similarityScore != null) 'similarityScore': similarityScore,
      'linkedByUserIdentifier': linkedByUserIdentifier,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  static DuplicateReportLinkInclude include() {
    return DuplicateReportLinkInclude._();
  }

  static DuplicateReportLinkIncludeList includeList({
    _is.WhereExpressionBuilder<DuplicateReportLinkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DuplicateReportLinkTable>? orderBy,
    _is.OrderByListBuilder<DuplicateReportLinkTable>? orderByList,
    DuplicateReportLinkInclude? include,
  }) {
    return DuplicateReportLinkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DuplicateReportLink.t),
      orderByList: orderByList?.call(DuplicateReportLink.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DuplicateReportLinkImpl extends DuplicateReportLink {
  _DuplicateReportLinkImpl({
    int? id,
    required int duplicateGroupId,
    required int canonicalComplaintId,
    required int duplicateComplaintId,
    required _iwrf8p75.DuplicateRelationType relationType,
    double? similarityScore,
    required String linkedByUserIdentifier,
    String? notes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         duplicateGroupId: duplicateGroupId,
         canonicalComplaintId: canonicalComplaintId,
         duplicateComplaintId: duplicateComplaintId,
         relationType: relationType,
         similarityScore: similarityScore,
         linkedByUserIdentifier: linkedByUserIdentifier,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DuplicateReportLink]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DuplicateReportLink copyWith({
    Object? id = _Undefined,
    int? duplicateGroupId,
    int? canonicalComplaintId,
    int? duplicateComplaintId,
    _iwrf8p75.DuplicateRelationType? relationType,
    Object? similarityScore = _Undefined,
    String? linkedByUserIdentifier,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return DuplicateReportLink(
      id: id is int? ? id : this.id,
      duplicateGroupId: duplicateGroupId ?? this.duplicateGroupId,
      canonicalComplaintId: canonicalComplaintId ?? this.canonicalComplaintId,
      duplicateComplaintId: duplicateComplaintId ?? this.duplicateComplaintId,
      relationType: relationType ?? this.relationType,
      similarityScore: similarityScore is double?
          ? similarityScore
          : this.similarityScore,
      linkedByUserIdentifier:
          linkedByUserIdentifier ?? this.linkedByUserIdentifier,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class DuplicateReportLinkUpdateTable
    extends _is.UpdateTable<DuplicateReportLinkTable> {
  DuplicateReportLinkUpdateTable(super.table);

  _is.ColumnValue<int, int> duplicateGroupId(int value) => _is.ColumnValue(
    table.duplicateGroupId,
    value,
  );

  _is.ColumnValue<int, int> canonicalComplaintId(int value) => _is.ColumnValue(
    table.canonicalComplaintId,
    value,
  );

  _is.ColumnValue<int, int> duplicateComplaintId(int value) => _is.ColumnValue(
    table.duplicateComplaintId,
    value,
  );

  _is.ColumnValue<
    _iwrf8p75.DuplicateRelationType,
    _iwrf8p75.DuplicateRelationType
  >
  relationType(_iwrf8p75.DuplicateRelationType value) => _is.ColumnValue(
    table.relationType,
    value,
  );

  _is.ColumnValue<double, double> similarityScore(double? value) =>
      _is.ColumnValue(
        table.similarityScore,
        value,
      );

  _is.ColumnValue<String, String> linkedByUserIdentifier(String value) =>
      _is.ColumnValue(
        table.linkedByUserIdentifier,
        value,
      );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class DuplicateReportLinkTable extends _is.Table<int?> {
  DuplicateReportLinkTable({super.tableRelation})
    : super(tableName: 'duplicate_report_link') {
    updateTable = DuplicateReportLinkUpdateTable(this);
    duplicateGroupId = _is.ColumnInt(
      'duplicateGroupId',
      this,
    );
    canonicalComplaintId = _is.ColumnInt(
      'canonicalComplaintId',
      this,
    );
    duplicateComplaintId = _is.ColumnInt(
      'duplicateComplaintId',
      this,
    );
    relationType = _is.ColumnEnum(
      'relationType',
      this,
      _is.EnumSerialization.byName,
    );
    similarityScore = _is.ColumnDouble(
      'similarityScore',
      this,
    );
    linkedByUserIdentifier = _is.ColumnString(
      'linkedByUserIdentifier',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final DuplicateReportLinkUpdateTable updateTable;

  late final _is.ColumnInt duplicateGroupId;

  late final _is.ColumnInt canonicalComplaintId;

  late final _is.ColumnInt duplicateComplaintId;

  late final _is.ColumnEnum<_iwrf8p75.DuplicateRelationType> relationType;

  late final _is.ColumnDouble similarityScore;

  late final _is.ColumnString linkedByUserIdentifier;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    duplicateGroupId,
    canonicalComplaintId,
    duplicateComplaintId,
    relationType,
    similarityScore,
    linkedByUserIdentifier,
    notes,
    createdAt,
  ];
}

class DuplicateReportLinkInclude extends _is.IncludeObject {
  DuplicateReportLinkInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DuplicateReportLink.t;
}

class DuplicateReportLinkIncludeList extends _is.IncludeList {
  DuplicateReportLinkIncludeList._({
    _is.WhereExpressionBuilder<DuplicateReportLinkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DuplicateReportLink.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DuplicateReportLink.t;
}

class DuplicateReportLinkRepository {
  const DuplicateReportLinkRepository._();

  /// Returns a list of [DuplicateReportLink]s matching the given query parameters.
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
  Future<List<DuplicateReportLink>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DuplicateReportLinkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DuplicateReportLinkTable>? orderBy,
    _is.OrderByListBuilder<DuplicateReportLinkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DuplicateReportLink>(
      where: where?.call(DuplicateReportLink.t),
      orderBy: orderBy?.call(DuplicateReportLink.t),
      orderByList: orderByList?.call(DuplicateReportLink.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DuplicateReportLink]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DuplicateReportLink.t`.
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
  _ida.Stream<List<DuplicateReportLink>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DuplicateReportLinkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DuplicateReportLinkTable>? orderBy,
    _is.OrderByListBuilder<DuplicateReportLinkTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DuplicateReportLink>(
      where: where?.call(DuplicateReportLink.t),
      orderBy: orderBy?.call(DuplicateReportLink.t),
      orderByList: orderByList?.call(DuplicateReportLink.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DuplicateReportLink] matching the given query parameters.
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
  Future<DuplicateReportLink?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DuplicateReportLinkTable>? where,
    int? offset,
    _is.OrderByBuilder<DuplicateReportLinkTable>? orderBy,
    _is.OrderByListBuilder<DuplicateReportLinkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DuplicateReportLink>(
      where: where?.call(DuplicateReportLink.t),
      orderBy: orderBy?.call(DuplicateReportLink.t),
      orderByList: orderByList?.call(DuplicateReportLink.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DuplicateReportLink] by its [id] or null if no such row exists.
  Future<DuplicateReportLink?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DuplicateReportLink>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DuplicateReportLink]s in the list and returns the inserted rows.
  ///
  /// The returned [DuplicateReportLink]s will have their `id` fields set.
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
  Future<List<DuplicateReportLink>> insert(
    _is.DatabaseSession session,
    List<DuplicateReportLink> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DuplicateReportLink>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DuplicateReportLink] and returns the inserted row.
  ///
  /// The returned [DuplicateReportLink] will have its `id` field set.
  Future<DuplicateReportLink> insertRow(
    _is.DatabaseSession session,
    DuplicateReportLink row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DuplicateReportLink>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DuplicateReportLink]s in the list and returns the resulting rows.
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
  /// The returned [DuplicateReportLink]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DuplicateReportLink>> upsert(
    _is.DatabaseSession session,
    List<DuplicateReportLink> rows, {
    required _is.ColumnSelections<DuplicateReportLinkTable> conflictColumns,
    _is.ColumnSelections<DuplicateReportLinkTable>? updateColumns,
    _is.WhereExpressionBuilder<DuplicateReportLinkTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DuplicateReportLink>(
      rows,
      conflictColumns: conflictColumns(DuplicateReportLink.t),
      updateColumns: updateColumns?.call(DuplicateReportLink.t),
      updateWhere: updateWhere?.call(DuplicateReportLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DuplicateReportLink] and returns the resulting row.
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
  /// The returned [DuplicateReportLink] will have its `id` field set.
  Future<DuplicateReportLink?> upsertRow(
    _is.DatabaseSession session,
    DuplicateReportLink row, {
    required _is.ColumnSelections<DuplicateReportLinkTable> conflictColumns,
    _is.ColumnSelections<DuplicateReportLinkTable>? updateColumns,
    _is.WhereExpressionBuilder<DuplicateReportLinkTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DuplicateReportLink>(
      row,
      conflictColumns: conflictColumns(DuplicateReportLink.t),
      updateColumns: updateColumns?.call(DuplicateReportLink.t),
      updateWhere: updateWhere?.call(DuplicateReportLink.t),
      transaction: transaction,
    );
  }

  /// Updates all [DuplicateReportLink]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DuplicateReportLink>> update(
    _is.DatabaseSession session,
    List<DuplicateReportLink> rows, {
    _is.ColumnSelections<DuplicateReportLinkTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DuplicateReportLink>(
      rows,
      columns: columns?.call(DuplicateReportLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DuplicateReportLink]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DuplicateReportLink> updateRow(
    _is.DatabaseSession session,
    DuplicateReportLink row, {
    _is.ColumnSelections<DuplicateReportLinkTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DuplicateReportLink>(
      row,
      columns: columns?.call(DuplicateReportLink.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DuplicateReportLink] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DuplicateReportLink?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DuplicateReportLinkUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DuplicateReportLink>(
      id,
      columnValues: columnValues(DuplicateReportLink.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DuplicateReportLink]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DuplicateReportLink>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DuplicateReportLinkUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DuplicateReportLinkTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DuplicateReportLinkTable>? orderBy,
    _is.OrderByListBuilder<DuplicateReportLinkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DuplicateReportLink>(
      columnValues: columnValues(DuplicateReportLink.t.updateTable),
      where: where(DuplicateReportLink.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DuplicateReportLink.t),
      orderByList: orderByList?.call(DuplicateReportLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DuplicateReportLink]s in the list and returns the deleted rows.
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
  Future<List<DuplicateReportLink>> delete(
    _is.DatabaseSession session,
    List<DuplicateReportLink> rows, {
    _is.OrderByBuilder<DuplicateReportLinkTable>? orderBy,
    _is.OrderByListBuilder<DuplicateReportLinkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DuplicateReportLink>(
      rows,
      orderBy: orderBy?.call(DuplicateReportLink.t),
      orderByList: orderByList?.call(DuplicateReportLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DuplicateReportLink].
  Future<DuplicateReportLink> deleteRow(
    _is.DatabaseSession session,
    DuplicateReportLink row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DuplicateReportLink>(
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
  Future<List<DuplicateReportLink>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DuplicateReportLinkTable> where,
    _is.OrderByBuilder<DuplicateReportLinkTable>? orderBy,
    _is.OrderByListBuilder<DuplicateReportLinkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DuplicateReportLink>(
      where: where(DuplicateReportLink.t),
      orderBy: orderBy?.call(DuplicateReportLink.t),
      orderByList: orderByList?.call(DuplicateReportLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DuplicateReportLinkTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DuplicateReportLink>(
      where: where?.call(DuplicateReportLink.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DuplicateReportLink] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DuplicateReportLinkTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DuplicateReportLink>(
      where: where(DuplicateReportLink.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
