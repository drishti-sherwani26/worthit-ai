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

abstract class QuotationRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QuotationRecord._({
    this.id,
    required this.projectId,
    required this.clientId,
    required this.workspaceId,
    required this.title,
    this.description,
    required this.originalContractValueMinor,
    required this.additionalWorkValueMinor,
    required this.totalValueMinor,
    required this.status,
    required this.currency,
    this.aiAnalysisResult,
    required this.createdAt,
    required this.updatedAt,
  });

  factory QuotationRecord({
    int? id,
    required int projectId,
    required int clientId,
    required int workspaceId,
    required String title,
    String? description,
    required int originalContractValueMinor,
    required int additionalWorkValueMinor,
    required int totalValueMinor,
    required String status,
    required String currency,
    String? aiAnalysisResult,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _QuotationRecordImpl;

  factory QuotationRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuotationRecord(
      id: jsonSerialization['id'] as int?,
      projectId: jsonSerialization['projectId'] as int,
      clientId: jsonSerialization['clientId'] as int,
      workspaceId: jsonSerialization['workspaceId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      originalContractValueMinor:
          jsonSerialization['originalContractValueMinor'] as int,
      additionalWorkValueMinor:
          jsonSerialization['additionalWorkValueMinor'] as int,
      totalValueMinor: jsonSerialization['totalValueMinor'] as int,
      status: jsonSerialization['status'] as String,
      currency: jsonSerialization['currency'] as String,
      aiAnalysisResult: jsonSerialization['aiAnalysisResult'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = QuotationRecordTable();

  static const db = QuotationRecordRepository._();

  @override
  int? id;

  int projectId;

  int clientId;

  int workspaceId;

  String title;

  String? description;

  int originalContractValueMinor;

  int additionalWorkValueMinor;

  int totalValueMinor;

  String status;

  String currency;

  String? aiAnalysisResult;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QuotationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuotationRecord copyWith({
    int? id,
    int? projectId,
    int? clientId,
    int? workspaceId,
    String? title,
    String? description,
    int? originalContractValueMinor,
    int? additionalWorkValueMinor,
    int? totalValueMinor,
    String? status,
    String? currency,
    String? aiAnalysisResult,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuotationRecord',
      if (id != null) 'id': id,
      'projectId': projectId,
      'clientId': clientId,
      'workspaceId': workspaceId,
      'title': title,
      if (description != null) 'description': description,
      'originalContractValueMinor': originalContractValueMinor,
      'additionalWorkValueMinor': additionalWorkValueMinor,
      'totalValueMinor': totalValueMinor,
      'status': status,
      'currency': currency,
      if (aiAnalysisResult != null) 'aiAnalysisResult': aiAnalysisResult,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuotationRecord',
      if (id != null) 'id': id,
      'projectId': projectId,
      'clientId': clientId,
      'workspaceId': workspaceId,
      'title': title,
      if (description != null) 'description': description,
      'originalContractValueMinor': originalContractValueMinor,
      'additionalWorkValueMinor': additionalWorkValueMinor,
      'totalValueMinor': totalValueMinor,
      'status': status,
      'currency': currency,
      if (aiAnalysisResult != null) 'aiAnalysisResult': aiAnalysisResult,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QuotationRecordInclude include() {
    return QuotationRecordInclude._();
  }

  static QuotationRecordIncludeList includeList({
    _is.WhereExpressionBuilder<QuotationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuotationRecordTable>? orderBy,
    _is.OrderByListBuilder<QuotationRecordTable>? orderByList,
    QuotationRecordInclude? include,
  }) {
    return QuotationRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuotationRecord.t),
      orderByList: orderByList?.call(QuotationRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuotationRecordImpl extends QuotationRecord {
  _QuotationRecordImpl({
    int? id,
    required int projectId,
    required int clientId,
    required int workspaceId,
    required String title,
    String? description,
    required int originalContractValueMinor,
    required int additionalWorkValueMinor,
    required int totalValueMinor,
    required String status,
    required String currency,
    String? aiAnalysisResult,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         projectId: projectId,
         clientId: clientId,
         workspaceId: workspaceId,
         title: title,
         description: description,
         originalContractValueMinor: originalContractValueMinor,
         additionalWorkValueMinor: additionalWorkValueMinor,
         totalValueMinor: totalValueMinor,
         status: status,
         currency: currency,
         aiAnalysisResult: aiAnalysisResult,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QuotationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuotationRecord copyWith({
    Object? id = _Undefined,
    int? projectId,
    int? clientId,
    int? workspaceId,
    String? title,
    Object? description = _Undefined,
    int? originalContractValueMinor,
    int? additionalWorkValueMinor,
    int? totalValueMinor,
    String? status,
    String? currency,
    Object? aiAnalysisResult = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return QuotationRecord(
      id: id is int? ? id : this.id,
      projectId: projectId ?? this.projectId,
      clientId: clientId ?? this.clientId,
      workspaceId: workspaceId ?? this.workspaceId,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      originalContractValueMinor:
          originalContractValueMinor ?? this.originalContractValueMinor,
      additionalWorkValueMinor:
          additionalWorkValueMinor ?? this.additionalWorkValueMinor,
      totalValueMinor: totalValueMinor ?? this.totalValueMinor,
      status: status ?? this.status,
      currency: currency ?? this.currency,
      aiAnalysisResult: aiAnalysisResult is String?
          ? aiAnalysisResult
          : this.aiAnalysisResult,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QuotationRecordUpdateTable extends _is.UpdateTable<QuotationRecordTable> {
  QuotationRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> projectId(int value) => _is.ColumnValue(
    table.projectId,
    value,
  );

  _is.ColumnValue<int, int> clientId(int value) => _is.ColumnValue(
    table.clientId,
    value,
  );

  _is.ColumnValue<int, int> workspaceId(int value) => _is.ColumnValue(
    table.workspaceId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> originalContractValueMinor(int value) =>
      _is.ColumnValue(
        table.originalContractValueMinor,
        value,
      );

  _is.ColumnValue<int, int> additionalWorkValueMinor(int value) =>
      _is.ColumnValue(
        table.additionalWorkValueMinor,
        value,
      );

  _is.ColumnValue<int, int> totalValueMinor(int value) => _is.ColumnValue(
    table.totalValueMinor,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> currency(String value) => _is.ColumnValue(
    table.currency,
    value,
  );

  _is.ColumnValue<String, String> aiAnalysisResult(String? value) =>
      _is.ColumnValue(
        table.aiAnalysisResult,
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

class QuotationRecordTable extends _is.Table<int?> {
  QuotationRecordTable({super.tableRelation}) : super(tableName: 'quotations') {
    updateTable = QuotationRecordUpdateTable(this);
    projectId = _is.ColumnInt(
      'projectId',
      this,
    );
    clientId = _is.ColumnInt(
      'clientId',
      this,
    );
    workspaceId = _is.ColumnInt(
      'workspaceId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    originalContractValueMinor = _is.ColumnInt(
      'originalContractValueMinor',
      this,
    );
    additionalWorkValueMinor = _is.ColumnInt(
      'additionalWorkValueMinor',
      this,
    );
    totalValueMinor = _is.ColumnInt(
      'totalValueMinor',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    currency = _is.ColumnString(
      'currency',
      this,
    );
    aiAnalysisResult = _is.ColumnString(
      'aiAnalysisResult',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final QuotationRecordUpdateTable updateTable;

  late final _is.ColumnInt projectId;

  late final _is.ColumnInt clientId;

  late final _is.ColumnInt workspaceId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnInt originalContractValueMinor;

  late final _is.ColumnInt additionalWorkValueMinor;

  late final _is.ColumnInt totalValueMinor;

  late final _is.ColumnString status;

  late final _is.ColumnString currency;

  late final _is.ColumnString aiAnalysisResult;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    projectId,
    clientId,
    workspaceId,
    title,
    description,
    originalContractValueMinor,
    additionalWorkValueMinor,
    totalValueMinor,
    status,
    currency,
    aiAnalysisResult,
    createdAt,
    updatedAt,
  ];
}

class QuotationRecordInclude extends _is.IncludeObject {
  QuotationRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QuotationRecord.t;
}

class QuotationRecordIncludeList extends _is.IncludeList {
  QuotationRecordIncludeList._({
    _is.WhereExpressionBuilder<QuotationRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuotationRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QuotationRecord.t;
}

class QuotationRecordRepository {
  const QuotationRecordRepository._();

  /// Returns a list of [QuotationRecord]s matching the given query parameters.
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
  Future<List<QuotationRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuotationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuotationRecordTable>? orderBy,
    _is.OrderByListBuilder<QuotationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuotationRecord>(
      where: where?.call(QuotationRecord.t),
      orderBy: orderBy?.call(QuotationRecord.t),
      orderByList: orderByList?.call(QuotationRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QuotationRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QuotationRecord.t`.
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
  _ida.Stream<List<QuotationRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuotationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuotationRecordTable>? orderBy,
    _is.OrderByListBuilder<QuotationRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QuotationRecord>(
      where: where?.call(QuotationRecord.t),
      orderBy: orderBy?.call(QuotationRecord.t),
      orderByList: orderByList?.call(QuotationRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QuotationRecord] matching the given query parameters.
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
  Future<QuotationRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuotationRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<QuotationRecordTable>? orderBy,
    _is.OrderByListBuilder<QuotationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuotationRecord>(
      where: where?.call(QuotationRecord.t),
      orderBy: orderBy?.call(QuotationRecord.t),
      orderByList: orderByList?.call(QuotationRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuotationRecord] by its [id] or null if no such row exists.
  Future<QuotationRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuotationRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuotationRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [QuotationRecord]s will have their `id` fields set.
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
  Future<List<QuotationRecord>> insert(
    _is.DatabaseSession session,
    List<QuotationRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuotationRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuotationRecord] and returns the inserted row.
  ///
  /// The returned [QuotationRecord] will have its `id` field set.
  Future<QuotationRecord> insertRow(
    _is.DatabaseSession session,
    QuotationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuotationRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuotationRecord]s in the list and returns the resulting rows.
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
  /// The returned [QuotationRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuotationRecord>> upsert(
    _is.DatabaseSession session,
    List<QuotationRecord> rows, {
    required _is.ColumnSelections<QuotationRecordTable> conflictColumns,
    _is.ColumnSelections<QuotationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<QuotationRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuotationRecord>(
      rows,
      conflictColumns: conflictColumns(QuotationRecord.t),
      updateColumns: updateColumns?.call(QuotationRecord.t),
      updateWhere: updateWhere?.call(QuotationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuotationRecord] and returns the resulting row.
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
  /// The returned [QuotationRecord] will have its `id` field set.
  Future<QuotationRecord?> upsertRow(
    _is.DatabaseSession session,
    QuotationRecord row, {
    required _is.ColumnSelections<QuotationRecordTable> conflictColumns,
    _is.ColumnSelections<QuotationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<QuotationRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuotationRecord>(
      row,
      conflictColumns: conflictColumns(QuotationRecord.t),
      updateColumns: updateColumns?.call(QuotationRecord.t),
      updateWhere: updateWhere?.call(QuotationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuotationRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuotationRecord>> update(
    _is.DatabaseSession session,
    List<QuotationRecord> rows, {
    _is.ColumnSelections<QuotationRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuotationRecord>(
      rows,
      columns: columns?.call(QuotationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuotationRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuotationRecord> updateRow(
    _is.DatabaseSession session,
    QuotationRecord row, {
    _is.ColumnSelections<QuotationRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuotationRecord>(
      row,
      columns: columns?.call(QuotationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuotationRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuotationRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QuotationRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuotationRecord>(
      id,
      columnValues: columnValues(QuotationRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuotationRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuotationRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuotationRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<QuotationRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuotationRecordTable>? orderBy,
    _is.OrderByListBuilder<QuotationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuotationRecord>(
      columnValues: columnValues(QuotationRecord.t.updateTable),
      where: where(QuotationRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuotationRecord.t),
      orderByList: orderByList?.call(QuotationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuotationRecord]s in the list and returns the deleted rows.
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
  Future<List<QuotationRecord>> delete(
    _is.DatabaseSession session,
    List<QuotationRecord> rows, {
    _is.OrderByBuilder<QuotationRecordTable>? orderBy,
    _is.OrderByListBuilder<QuotationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuotationRecord>(
      rows,
      orderBy: orderBy?.call(QuotationRecord.t),
      orderByList: orderByList?.call(QuotationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuotationRecord].
  Future<QuotationRecord> deleteRow(
    _is.DatabaseSession session,
    QuotationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuotationRecord>(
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
  Future<List<QuotationRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuotationRecordTable> where,
    _is.OrderByBuilder<QuotationRecordTable>? orderBy,
    _is.OrderByListBuilder<QuotationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuotationRecord>(
      where: where(QuotationRecord.t),
      orderBy: orderBy?.call(QuotationRecord.t),
      orderByList: orderByList?.call(QuotationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuotationRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuotationRecord>(
      where: where?.call(QuotationRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuotationRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuotationRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuotationRecord>(
      where: where(QuotationRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
