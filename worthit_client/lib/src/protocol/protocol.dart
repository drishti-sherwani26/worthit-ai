/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:worthit_client/src/protocol/activity_log.dart' as _is47w59r;
import 'package:worthit_client/src/protocol/client_record.dart' as _il7ajkw1;
import 'package:worthit_client/src/protocol/project_record.dart' as _idx9ew9s;
import 'package:worthit_client/src/protocol/quotation_record.dart' as _i0ij1jak;
import 'package:worthit_client/src/protocol/workspace.dart' as _ie0rikgq;
import 'activity_log.dart' as _ipk33df5;
import 'client_record.dart' as _ihzvfpym;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'project_record.dart' as _i3mn9p34;
import 'quotation_record.dart' as _ii78d19k;
import 'scope_agreement.dart' as _i0byvuse;
import 'workspace.dart' as _io6eoug6;
export 'activity_log.dart';
export 'client_record.dart';
export 'greetings/greeting.dart';
export 'project_record.dart';
export 'quotation_record.dart';
export 'scope_agreement.dart';
export 'workspace.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ipk33df5.ActivityLog>,
          _isc.getType<_ihzvfpym.ClientRecord>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i3mn9p34.ProjectRecord>,
          _isc.getType<_ii78d19k.QuotationRecord>,
          _isc.getType<_i0byvuse.ScopeAgreement>,
          _isc.getType<_io6eoug6.Workspace>,
          _isc.getType<_ipk33df5.ActivityLog?>,
          _isc.getType<_ihzvfpym.ClientRecord?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i3mn9p34.ProjectRecord?>,
          _isc.getType<_ii78d19k.QuotationRecord?>,
          _isc.getType<_i0byvuse.ScopeAgreement?>,
          _isc.getType<_io6eoug6.Workspace?>,
          _isc.getType<List<_is47w59r.ActivityLog>>,
          _isc.getType<List<_il7ajkw1.ClientRecord>>,
          _isc.getType<List<_idx9ew9s.ProjectRecord>>,
          _isc.getType<List<_i0ij1jak.QuotationRecord>>,
          _isc.getType<Map<String, dynamic>>,
          _isc.getType<dynamic>,
          _isc.getType<List<_ie0rikgq.Workspace>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'ActivityLog',
          'ClientRecord',
          'Greeting',
          'ProjectRecord',
          'QuotationRecord',
          'ScopeAgreement',
          'Workspace',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ipk33df5.ActivityLog) {
      return _ipk33df5.ActivityLog.fromJson(data) as T;
    }
    if (t == _ihzvfpym.ClientRecord) {
      return _ihzvfpym.ClientRecord.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i3mn9p34.ProjectRecord) {
      return _i3mn9p34.ProjectRecord.fromJson(data) as T;
    }
    if (t == _ii78d19k.QuotationRecord) {
      return _ii78d19k.QuotationRecord.fromJson(data) as T;
    }
    if (t == _i0byvuse.ScopeAgreement) {
      return _i0byvuse.ScopeAgreement.fromJson(data) as T;
    }
    if (t == _io6eoug6.Workspace) {
      return _io6eoug6.Workspace.fromJson(data) as T;
    }
    if (t == _isc.getType<_ipk33df5.ActivityLog?>()) {
      return (data != null ? _ipk33df5.ActivityLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihzvfpym.ClientRecord?>()) {
      return (data != null ? _ihzvfpym.ClientRecord.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3mn9p34.ProjectRecord?>()) {
      return (data != null ? _i3mn9p34.ProjectRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ii78d19k.QuotationRecord?>()) {
      return (data != null ? _ii78d19k.QuotationRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0byvuse.ScopeAgreement?>()) {
      return (data != null ? _i0byvuse.ScopeAgreement.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_io6eoug6.Workspace?>()) {
      return (data != null ? _io6eoug6.Workspace.fromJson(data) : null) as T;
    }
    if (t == List<_is47w59r.ActivityLog>) {
      return (data as List)
              .map((e) => deserialize<_is47w59r.ActivityLog>(e))
              .toList()
          as T;
    }
    if (t == List<_il7ajkw1.ClientRecord>) {
      return (data as List)
              .map((e) => deserialize<_il7ajkw1.ClientRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_idx9ew9s.ProjectRecord>) {
      return (data as List)
              .map((e) => deserialize<_idx9ew9s.ProjectRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_i0ij1jak.QuotationRecord>) {
      return (data as List)
              .map((e) => deserialize<_i0ij1jak.QuotationRecord>(e))
              .toList()
          as T;
    }
    if (t == Map<String, dynamic>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<dynamic>(v)),
          )
          as T;
    }
    if (t == dynamic) {
      return deserializeDynamicFieldValue(data) as T;
    }
    if (t == List<_ie0rikgq.Workspace>) {
      return (data as List)
              .map((e) => deserialize<_ie0rikgq.Workspace>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ipk33df5.ActivityLog => 'ActivityLog',
      _ihzvfpym.ClientRecord => 'ClientRecord',
      _izw8z7ou.Greeting => 'Greeting',
      _i3mn9p34.ProjectRecord => 'ProjectRecord',
      _ii78d19k.QuotationRecord => 'QuotationRecord',
      _i0byvuse.ScopeAgreement => 'ScopeAgreement',
      _io6eoug6.Workspace => 'Workspace',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('worthit.', '');
    }

    switch (data) {
      case _ipk33df5.ActivityLog():
        return 'ActivityLog';
      case _ihzvfpym.ClientRecord():
        return 'ClientRecord';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i3mn9p34.ProjectRecord():
        return 'ProjectRecord';
      case _ii78d19k.QuotationRecord():
        return 'QuotationRecord';
      case _i0byvuse.ScopeAgreement():
        return 'ScopeAgreement';
      case _io6eoug6.Workspace():
        return 'Workspace';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActivityLog') {
      return deserialize<_ipk33df5.ActivityLog>(data['data']);
    }
    if (dataClassName == 'ClientRecord') {
      return deserialize<_ihzvfpym.ClientRecord>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ProjectRecord') {
      return deserialize<_i3mn9p34.ProjectRecord>(data['data']);
    }
    if (dataClassName == 'QuotationRecord') {
      return deserialize<_ii78d19k.QuotationRecord>(data['data']);
    }
    if (dataClassName == 'ScopeAgreement') {
      return deserialize<_i0byvuse.ScopeAgreement>(data['data']);
    }
    if (dataClassName == 'Workspace') {
      return deserialize<_io6eoug6.Workspace>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('worthit', this);
    _iacc.Protocol().registerHostProtocol('worthit', this);
  }

  @override
  String getModuleName() => 'worthit';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
