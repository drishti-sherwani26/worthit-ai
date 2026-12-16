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

abstract class ProjectRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProjectRecord._({
    this.id,
    required this.workspaceId,
    required this.clientId,
    required this.name,
    this.description,
    required this.contractValueMinor,
    required this.estimatedCostMinor,
    required this.hourlyRateMinor,
    required this.estimatedHours,
    required this.startDate,
    required this.deadline,
    required this.status,
    required this.currency,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProjectRecord({
    int? id,
    required int workspaceId,
    required int clientId,
    required String name,
    String? description,
    required int contractValueMinor,
    required int estimatedCostMinor,
    required int hourlyRateMinor,
    required double estimatedHours,
    required DateTime startDate,
    required DateTime deadline,
    required String status,
    required String currency,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectRecordImpl;

  factory ProjectRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectRecord(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      clientId: jsonSerialization['clientId'] as int,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      contractValueMinor: jsonSerialization['contractValueMinor'] as int,
      estimatedCostMinor: jsonSerialization['estimatedCostMinor'] as int,
      hourlyRateMinor: jsonSerialization['hourlyRateMinor'] as int,
      estimatedHours: (jsonSerialization['estimatedHours'] as num).toDouble(),
      startDate: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      deadline: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['deadline'],
      ),
      status: jsonSerialization['status'] as String,
      currency: jsonSerialization['currency'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ProjectRecordTable();

  static const db = ProjectRecordRepository._();

  @override
  int? id;

  int workspaceId;

  int clientId;

  String name;

  String? description;

  int contractValueMinor;

  int estimatedCostMinor;

  int hourlyRateMinor;

  double estimatedHours;

  DateTime startDate;

  DateTime deadline;

  String status;

  String currency;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProjectRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProjectRecord copyWith({
    int? id,
    int? workspaceId,
    int? clientId,
    String? name,
    String? description,
    int? contractValueMinor,
    int? estimatedCostMinor,
    int? hourlyRateMinor,
    double? estimatedHours,
    DateTime? startDate,
    DateTime? deadline,
    String? status,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectRecord',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'clientId': clientId,
      'name': name,
      if (description != null) 'description': description,
      'contractValueMinor': contractValueMinor,
      'estimatedCostMinor': estimatedCostMinor,
      'hourlyRateMinor': hourlyRateMinor,
      'estimatedHours': estimatedHours,
      'startDate': startDate.toJson(),
      'deadline': deadline.toJson(),
      'status': status,
      'currency': currency,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectRecord',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'clientId': clientId,
      'name': name,
      if (description != null) 'description': description,
      'contractValueMinor': contractValueMinor,
      'estimatedCostMinor': estimatedCostMinor,
      'hourlyRateMinor': hourlyRateMinor,
      'estimatedHours': estimatedHours,
      'startDate': startDate.toJson(),
      'deadline': deadline.toJson(),
      'status': status,
      'currency': currency,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ProjectRecordInclude include() {
    return ProjectRecordInclude._();
  }

  static ProjectRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ProjectRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectRecordTable>? orderBy,
    _is.OrderByListBuilder<ProjectRecordTable>? orderByList,
    ProjectRecordInclude? include,
  }) {
    return ProjectRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectRecord.t),
      orderByList: orderByList?.call(ProjectRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectRecordImpl extends ProjectRecord {
  _ProjectRecordImpl({
    int? id,
    required int workspaceId,
    required int clientId,
    required String name,
    String? description,
    required int contractValueMinor,
    required int estimatedCostMinor,
    required int hourlyRateMinor,
    required double estimatedHours,
    required DateTime startDate,
    required DateTime deadline,
    required String status,
    required String currency,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         clientId: clientId,
         name: name,
         description: description,
         contractValueMinor: contractValueMinor,
         estimatedCostMinor: estimatedCostMinor,
         hourlyRateMinor: hourlyRateMinor,
         estimatedHours: estimatedHours,
         startDate: startDate,
         deadline: deadline,
         status: status,
         currency: currency,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProjectRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProjectRecord copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    int? clientId,
    String? name,
    Object? description = _Undefined,
    int? contractValueMinor,
    int? estimatedCostMinor,
    int? hourlyRateMinor,
    double? estimatedHours,
    DateTime? startDate,
    DateTime? deadline,
    String? status,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProjectRecord(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      clientId: clientId ?? this.clientId,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      contractValueMinor: contractValueMinor ?? this.contractValueMinor,
      estimatedCostMinor: estimatedCostMinor ?? this.estimatedCostMinor,
      hourlyRateMinor: hourlyRateMinor ?? this.hourlyRateMinor,
      estimatedHours: estimatedHours ?? this.estimatedHours,
      startDate: startDate ?? this.startDate,
      deadline: deadline ?? this.deadline,
      status: status ?? this.status,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ProjectRecordUpdateTable extends _is.UpdateTable<ProjectRecordTable> {
  ProjectRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> workspaceId(int value) => _is.ColumnValue(
    table.workspaceId,
    value,
  );

  _is.ColumnValue<int, int> clientId(int value) => _is.ColumnValue(
    table.clientId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> contractValueMinor(int value) => _is.ColumnValue(
    table.contractValueMinor,
    value,
  );

  _is.ColumnValue<int, int> estimatedCostMinor(int value) => _is.ColumnValue(
    table.estimatedCostMinor,
    value,
  );

  _is.ColumnValue<int, int> hourlyRateMinor(int value) => _is.ColumnValue(
    table.hourlyRateMinor,
    value,
  );

  _is.ColumnValue<double, double> estimatedHours(double value) =>
      _is.ColumnValue(
        table.estimatedHours,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> startDate(DateTime value) =>
      _is.ColumnValue(
        table.startDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> deadline(DateTime value) =>
      _is.ColumnValue(
        table.deadline,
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

class ProjectRecordTable extends _is.Table<int?> {
  ProjectRecordTable({super.tableRelation}) : super(tableName: 'projects') {
    updateTable = ProjectRecordUpdateTable(this);
    workspaceId = _is.ColumnInt(
      'workspaceId',
      this,
    );
    clientId = _is.ColumnInt(
      'clientId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    contractValueMinor = _is.ColumnInt(
      'contractValueMinor',
      this,
    );
    estimatedCostMinor = _is.ColumnInt(
      'estimatedCostMinor',
      this,
    );
    hourlyRateMinor = _is.ColumnInt(
      'hourlyRateMinor',
      this,
    );
    estimatedHours = _is.ColumnDouble(
      'estimatedHours',
      this,
    );
    startDate = _is.ColumnDateTime(
      'startDate',
      this,
    );
    deadline = _is.ColumnDateTime(
      'deadline',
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
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final ProjectRecordUpdateTable updateTable;

  late final _is.ColumnInt workspaceId;

  late final _is.ColumnInt clientId;

  late final _is.ColumnString name;

  late final _is.ColumnString description;

  late final _is.ColumnInt contractValueMinor;

  late final _is.ColumnInt estimatedCostMinor;

  late final _is.ColumnInt hourlyRateMinor;

  late final _is.ColumnDouble estimatedHours;

  late final _is.ColumnDateTime startDate;

  late final _is.ColumnDateTime deadline;

  late final _is.ColumnString status;

  late final _is.ColumnString currency;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    workspaceId,
    clientId,
    name,
    description,
    contractValueMinor,
    estimatedCostMinor,
    hourlyRateMinor,
    estimatedHours,
    startDate,
    deadline,
    status,
    currency,
    createdAt,
    updatedAt,
  ];
}

class ProjectRecordInclude extends _is.IncludeObject {
  ProjectRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProjectRecord.t;
}

class ProjectRecordIncludeList extends _is.IncludeList {
  ProjectRecordIncludeList._({
    _is.WhereExpressionBuilder<ProjectRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProjectRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProjectRecord.t;
}

class ProjectRecordRepository {
  const ProjectRecordRepository._();

  /// Returns a list of [ProjectRecord]s matching the given query parameters.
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
  Future<List<ProjectRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectRecordTable>? orderBy,
    _is.OrderByListBuilder<ProjectRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProjectRecord>(
      where: where?.call(ProjectRecord.t),
      orderBy: orderBy?.call(ProjectRecord.t),
      orderByList: orderByList?.call(ProjectRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProjectRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProjectRecord.t`.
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
  _ida.Stream<List<ProjectRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectRecordTable>? orderBy,
    _is.OrderByListBuilder<ProjectRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProjectRecord>(
      where: where?.call(ProjectRecord.t),
      orderBy: orderBy?.call(ProjectRecord.t),
      orderByList: orderByList?.call(ProjectRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProjectRecord] matching the given query parameters.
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
  Future<ProjectRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ProjectRecordTable>? orderBy,
    _is.OrderByListBuilder<ProjectRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProjectRecord>(
      where: where?.call(ProjectRecord.t),
      orderBy: orderBy?.call(ProjectRecord.t),
      orderByList: orderByList?.call(ProjectRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProjectRecord] by its [id] or null if no such row exists.
  Future<ProjectRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProjectRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProjectRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ProjectRecord]s will have their `id` fields set.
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
  Future<List<ProjectRecord>> insert(
    _is.DatabaseSession session,
    List<ProjectRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProjectRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProjectRecord] and returns the inserted row.
  ///
  /// The returned [ProjectRecord] will have its `id` field set.
  Future<ProjectRecord> insertRow(
    _is.DatabaseSession session,
    ProjectRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProjectRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProjectRecord]s in the list and returns the resulting rows.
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
  /// The returned [ProjectRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectRecord>> upsert(
    _is.DatabaseSession session,
    List<ProjectRecord> rows, {
    required _is.ColumnSelections<ProjectRecordTable> conflictColumns,
    _is.ColumnSelections<ProjectRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProjectRecord>(
      rows,
      conflictColumns: conflictColumns(ProjectRecord.t),
      updateColumns: updateColumns?.call(ProjectRecord.t),
      updateWhere: updateWhere?.call(ProjectRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProjectRecord] and returns the resulting row.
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
  /// The returned [ProjectRecord] will have its `id` field set.
  Future<ProjectRecord?> upsertRow(
    _is.DatabaseSession session,
    ProjectRecord row, {
    required _is.ColumnSelections<ProjectRecordTable> conflictColumns,
    _is.ColumnSelections<ProjectRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ProjectRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProjectRecord>(
      row,
      conflictColumns: conflictColumns(ProjectRecord.t),
      updateColumns: updateColumns?.call(ProjectRecord.t),
      updateWhere: updateWhere?.call(ProjectRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectRecord>> update(
    _is.DatabaseSession session,
    List<ProjectRecord> rows, {
    _is.ColumnSelections<ProjectRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProjectRecord>(
      rows,
      columns: columns?.call(ProjectRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProjectRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProjectRecord> updateRow(
    _is.DatabaseSession session,
    ProjectRecord row, {
    _is.ColumnSelections<ProjectRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProjectRecord>(
      row,
      columns: columns?.call(ProjectRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProjectRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProjectRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProjectRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProjectRecord>(
      id,
      columnValues: columnValues(ProjectRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProjectRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProjectRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProjectRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProjectRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProjectRecordTable>? orderBy,
    _is.OrderByListBuilder<ProjectRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProjectRecord>(
      columnValues: columnValues(ProjectRecord.t.updateTable),
      where: where(ProjectRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProjectRecord.t),
      orderByList: orderByList?.call(ProjectRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProjectRecord]s in the list and returns the deleted rows.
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
  Future<List<ProjectRecord>> delete(
    _is.DatabaseSession session,
    List<ProjectRecord> rows, {
    _is.OrderByBuilder<ProjectRecordTable>? orderBy,
    _is.OrderByListBuilder<ProjectRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProjectRecord>(
      rows,
      orderBy: orderBy?.call(ProjectRecord.t),
      orderByList: orderByList?.call(ProjectRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProjectRecord].
  Future<ProjectRecord> deleteRow(
    _is.DatabaseSession session,
    ProjectRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProjectRecord>(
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
  Future<List<ProjectRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectRecordTable> where,
    _is.OrderByBuilder<ProjectRecordTable>? orderBy,
    _is.OrderByListBuilder<ProjectRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProjectRecord>(
      where: where(ProjectRecord.t),
      orderBy: orderBy?.call(ProjectRecord.t),
      orderByList: orderByList?.call(ProjectRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProjectRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProjectRecord>(
      where: where?.call(ProjectRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProjectRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProjectRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProjectRecord>(
      where: where(ProjectRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
