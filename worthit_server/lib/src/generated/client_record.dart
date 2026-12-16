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

abstract class ClientRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ClientRecord._({
    this.id,
    required this.workspaceId,
    required this.name,
    required this.contactPerson,
    required this.email,
    this.phone,
    this.industry,
    this.website,
    this.notes,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ClientRecord({
    int? id,
    required int workspaceId,
    required String name,
    required String contactPerson,
    required String email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ClientRecordImpl;

  factory ClientRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClientRecord(
      id: jsonSerialization['id'] as int?,
      workspaceId: jsonSerialization['workspaceId'] as int,
      name: jsonSerialization['name'] as String,
      contactPerson: jsonSerialization['contactPerson'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String?,
      industry: jsonSerialization['industry'] as String?,
      website: jsonSerialization['website'] as String?,
      notes: jsonSerialization['notes'] as String?,
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ClientRecordTable();

  static const db = ClientRecordRepository._();

  @override
  int? id;

  int workspaceId;

  String name;

  String contactPerson;

  String email;

  String? phone;

  String? industry;

  String? website;

  String? notes;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ClientRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ClientRecord copyWith({
    int? id,
    int? workspaceId,
    String? name,
    String? contactPerson,
    String? email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClientRecord',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'name': name,
      'contactPerson': contactPerson,
      'email': email,
      if (phone != null) 'phone': phone,
      if (industry != null) 'industry': industry,
      if (website != null) 'website': website,
      if (notes != null) 'notes': notes,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClientRecord',
      if (id != null) 'id': id,
      'workspaceId': workspaceId,
      'name': name,
      'contactPerson': contactPerson,
      'email': email,
      if (phone != null) 'phone': phone,
      if (industry != null) 'industry': industry,
      if (website != null) 'website': website,
      if (notes != null) 'notes': notes,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ClientRecordInclude include() {
    return ClientRecordInclude._();
  }

  static ClientRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ClientRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClientRecordTable>? orderBy,
    _is.OrderByListBuilder<ClientRecordTable>? orderByList,
    ClientRecordInclude? include,
  }) {
    return ClientRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClientRecord.t),
      orderByList: orderByList?.call(ClientRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClientRecordImpl extends ClientRecord {
  _ClientRecordImpl({
    int? id,
    required int workspaceId,
    required String name,
    required String contactPerson,
    required String email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         workspaceId: workspaceId,
         name: name,
         contactPerson: contactPerson,
         email: email,
         phone: phone,
         industry: industry,
         website: website,
         notes: notes,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ClientRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ClientRecord copyWith({
    Object? id = _Undefined,
    int? workspaceId,
    String? name,
    String? contactPerson,
    String? email,
    Object? phone = _Undefined,
    Object? industry = _Undefined,
    Object? website = _Undefined,
    Object? notes = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ClientRecord(
      id: id is int? ? id : this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      name: name ?? this.name,
      contactPerson: contactPerson ?? this.contactPerson,
      email: email ?? this.email,
      phone: phone is String? ? phone : this.phone,
      industry: industry is String? ? industry : this.industry,
      website: website is String? ? website : this.website,
      notes: notes is String? ? notes : this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ClientRecordUpdateTable extends _is.UpdateTable<ClientRecordTable> {
  ClientRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> workspaceId(int value) => _is.ColumnValue(
    table.workspaceId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> contactPerson(String value) =>
      _is.ColumnValue(
        table.contactPerson,
        value,
      );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> phone(String? value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<String, String> industry(String? value) => _is.ColumnValue(
    table.industry,
    value,
  );

  _is.ColumnValue<String, String> website(String? value) => _is.ColumnValue(
    table.website,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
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

class ClientRecordTable extends _is.Table<int?> {
  ClientRecordTable({super.tableRelation}) : super(tableName: 'clients') {
    updateTable = ClientRecordUpdateTable(this);
    workspaceId = _is.ColumnInt(
      'workspaceId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    contactPerson = _is.ColumnString(
      'contactPerson',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    industry = _is.ColumnString(
      'industry',
      this,
    );
    website = _is.ColumnString(
      'website',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    status = _is.ColumnString(
      'status',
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

  late final ClientRecordUpdateTable updateTable;

  late final _is.ColumnInt workspaceId;

  late final _is.ColumnString name;

  late final _is.ColumnString contactPerson;

  late final _is.ColumnString email;

  late final _is.ColumnString phone;

  late final _is.ColumnString industry;

  late final _is.ColumnString website;

  late final _is.ColumnString notes;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    workspaceId,
    name,
    contactPerson,
    email,
    phone,
    industry,
    website,
    notes,
    status,
    createdAt,
    updatedAt,
  ];
}

class ClientRecordInclude extends _is.IncludeObject {
  ClientRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ClientRecord.t;
}

class ClientRecordIncludeList extends _is.IncludeList {
  ClientRecordIncludeList._({
    _is.WhereExpressionBuilder<ClientRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ClientRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ClientRecord.t;
}

class ClientRecordRepository {
  const ClientRecordRepository._();

  /// Returns a list of [ClientRecord]s matching the given query parameters.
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
  Future<List<ClientRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClientRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClientRecordTable>? orderBy,
    _is.OrderByListBuilder<ClientRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ClientRecord>(
      where: where?.call(ClientRecord.t),
      orderBy: orderBy?.call(ClientRecord.t),
      orderByList: orderByList?.call(ClientRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ClientRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ClientRecord.t`.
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
  _ida.Stream<List<ClientRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClientRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClientRecordTable>? orderBy,
    _is.OrderByListBuilder<ClientRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ClientRecord>(
      where: where?.call(ClientRecord.t),
      orderBy: orderBy?.call(ClientRecord.t),
      orderByList: orderByList?.call(ClientRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ClientRecord] matching the given query parameters.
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
  Future<ClientRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClientRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ClientRecordTable>? orderBy,
    _is.OrderByListBuilder<ClientRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ClientRecord>(
      where: where?.call(ClientRecord.t),
      orderBy: orderBy?.call(ClientRecord.t),
      orderByList: orderByList?.call(ClientRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ClientRecord] by its [id] or null if no such row exists.
  Future<ClientRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ClientRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ClientRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ClientRecord]s will have their `id` fields set.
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
  Future<List<ClientRecord>> insert(
    _is.DatabaseSession session,
    List<ClientRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ClientRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ClientRecord] and returns the inserted row.
  ///
  /// The returned [ClientRecord] will have its `id` field set.
  Future<ClientRecord> insertRow(
    _is.DatabaseSession session,
    ClientRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ClientRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ClientRecord]s in the list and returns the resulting rows.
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
  /// The returned [ClientRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClientRecord>> upsert(
    _is.DatabaseSession session,
    List<ClientRecord> rows, {
    required _is.ColumnSelections<ClientRecordTable> conflictColumns,
    _is.ColumnSelections<ClientRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ClientRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ClientRecord>(
      rows,
      conflictColumns: conflictColumns(ClientRecord.t),
      updateColumns: updateColumns?.call(ClientRecord.t),
      updateWhere: updateWhere?.call(ClientRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ClientRecord] and returns the resulting row.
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
  /// The returned [ClientRecord] will have its `id` field set.
  Future<ClientRecord?> upsertRow(
    _is.DatabaseSession session,
    ClientRecord row, {
    required _is.ColumnSelections<ClientRecordTable> conflictColumns,
    _is.ColumnSelections<ClientRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ClientRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ClientRecord>(
      row,
      conflictColumns: conflictColumns(ClientRecord.t),
      updateColumns: updateColumns?.call(ClientRecord.t),
      updateWhere: updateWhere?.call(ClientRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ClientRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClientRecord>> update(
    _is.DatabaseSession session,
    List<ClientRecord> rows, {
    _is.ColumnSelections<ClientRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ClientRecord>(
      rows,
      columns: columns?.call(ClientRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ClientRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ClientRecord> updateRow(
    _is.DatabaseSession session,
    ClientRecord row, {
    _is.ColumnSelections<ClientRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ClientRecord>(
      row,
      columns: columns?.call(ClientRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ClientRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ClientRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ClientRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ClientRecord>(
      id,
      columnValues: columnValues(ClientRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ClientRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClientRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ClientRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ClientRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClientRecordTable>? orderBy,
    _is.OrderByListBuilder<ClientRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ClientRecord>(
      columnValues: columnValues(ClientRecord.t.updateTable),
      where: where(ClientRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClientRecord.t),
      orderByList: orderByList?.call(ClientRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ClientRecord]s in the list and returns the deleted rows.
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
  Future<List<ClientRecord>> delete(
    _is.DatabaseSession session,
    List<ClientRecord> rows, {
    _is.OrderByBuilder<ClientRecordTable>? orderBy,
    _is.OrderByListBuilder<ClientRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ClientRecord>(
      rows,
      orderBy: orderBy?.call(ClientRecord.t),
      orderByList: orderByList?.call(ClientRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ClientRecord].
  Future<ClientRecord> deleteRow(
    _is.DatabaseSession session,
    ClientRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ClientRecord>(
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
  Future<List<ClientRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClientRecordTable> where,
    _is.OrderByBuilder<ClientRecordTable>? orderBy,
    _is.OrderByListBuilder<ClientRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ClientRecord>(
      where: where(ClientRecord.t),
      orderBy: orderBy?.call(ClientRecord.t),
      orderByList: orderByList?.call(ClientRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClientRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ClientRecord>(
      where: where?.call(ClientRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ClientRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClientRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ClientRecord>(
      where: where(ClientRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
