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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/activity_log_endpoint.dart' as _i7jl5egx;
import '../endpoints/client_endpoint.dart' as _ijt49yaz;
import '../endpoints/project_endpoint.dart' as _iemg8ri2;
import '../endpoints/quotation_endpoint.dart' as _i2s6gv8k;
import '../endpoints/scope_agreement_endpoint.dart' as _i3vljknh;
import '../endpoints/workspace_endpoint.dart' as _i9dwb32i;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'activityLog': _i7jl5egx.ActivityLogEndpoint()
        ..initialize(
          server,
          'activityLog',
          null,
        ),
      'client': _ijt49yaz.ClientEndpoint()
        ..initialize(
          server,
          'client',
          null,
        ),
      'project': _iemg8ri2.ProjectEndpoint()
        ..initialize(
          server,
          'project',
          null,
        ),
      'quotation': _i2s6gv8k.QuotationEndpoint()
        ..initialize(
          server,
          'quotation',
          null,
        ),
      'scopeAnalysis': _i2s6gv8k.ScopeAnalysisEndpoint()
        ..initialize(
          server,
          'scopeAnalysis',
          null,
        ),
      'scopeAgreement': _i3vljknh.ScopeAgreementEndpoint()
        ..initialize(
          server,
          'scopeAgreement',
          null,
        ),
      'workspace': _i9dwb32i.WorkspaceEndpoint()
        ..initialize(
          server,
          'workspace',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['activityLog'] = _is.EndpointConnector(
      name: 'activityLog',
      endpoint: endpoints['activityLog']!,
      methodConnectors: {
        'logActivity': _is.MethodConnector(
          name: 'logActivity',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'actorUserId': _is.ParameterDescription(
              name: 'actorUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'eventType': _is.ParameterDescription(
              name: 'eventType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'entityReference': _is.ParameterDescription(
              name: 'entityReference',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['activityLog'] as _i7jl5egx.ActivityLogEndpoint)
                      .logActivity(
                        session,
                        params['workspaceId'],
                        params['actorUserId'],
                        params['eventType'],
                        params['entityReference'],
                      ),
        ),
        'getActivityLogs': _is.MethodConnector(
          name: 'getActivityLogs',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['activityLog'] as _i7jl5egx.ActivityLogEndpoint)
                      .getActivityLogs(
                        session,
                        params['workspaceId'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getRecentActivity': _is.MethodConnector(
          name: 'getRecentActivity',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['activityLog'] as _i7jl5egx.ActivityLogEndpoint)
                      .getRecentActivity(
                        session,
                        params['workspaceId'],
                        limit: params['limit'],
                      ),
        ),
      },
    );
    connectors['client'] = _is.EndpointConnector(
      name: 'client',
      endpoint: endpoints['client']!,
      methodConnectors: {
        'createClient': _is.MethodConnector(
          name: 'createClient',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'contactPerson': _is.ParameterDescription(
              name: 'contactPerson',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'industry': _is.ParameterDescription(
              name: 'industry',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'website': _is.ParameterDescription(
              name: 'website',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['client'] as _ijt49yaz.ClientEndpoint)
                  .createClient(
                    session,
                    params['workspaceId'],
                    params['name'],
                    params['contactPerson'],
                    params['email'],
                    params['phone'],
                    params['industry'],
                    params['website'],
                    params['notes'],
                  ),
        ),
        'listClients': _is.MethodConnector(
          name: 'listClients',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['client'] as _ijt49yaz.ClientEndpoint).listClients(
                    session,
                    params['workspaceId'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getClient': _is.MethodConnector(
          name: 'getClient',
          params: {
            'clientId': _is.ParameterDescription(
              name: 'clientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['client'] as _ijt49yaz.ClientEndpoint).getClient(
                    session,
                    params['clientId'],
                    params['workspaceId'],
                  ),
        ),
        'updateClient': _is.MethodConnector(
          name: 'updateClient',
          params: {
            'clientId': _is.ParameterDescription(
              name: 'clientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'contactPerson': _is.ParameterDescription(
              name: 'contactPerson',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'industry': _is.ParameterDescription(
              name: 'industry',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'website': _is.ParameterDescription(
              name: 'website',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['client'] as _ijt49yaz.ClientEndpoint)
                  .updateClient(
                    session,
                    params['clientId'],
                    params['workspaceId'],
                    name: params['name'],
                    contactPerson: params['contactPerson'],
                    email: params['email'],
                    phone: params['phone'],
                    industry: params['industry'],
                    website: params['website'],
                    notes: params['notes'],
                    status: params['status'],
                  ),
        ),
        'archiveClient': _is.MethodConnector(
          name: 'archiveClient',
          params: {
            'clientId': _is.ParameterDescription(
              name: 'clientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['client'] as _ijt49yaz.ClientEndpoint)
                  .archiveClient(
                    session,
                    params['clientId'],
                    params['workspaceId'],
                  ),
        ),
        'restoreClient': _is.MethodConnector(
          name: 'restoreClient',
          params: {
            'clientId': _is.ParameterDescription(
              name: 'clientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['client'] as _ijt49yaz.ClientEndpoint)
                  .restoreClient(
                    session,
                    params['clientId'],
                    params['workspaceId'],
                  ),
        ),
      },
    );
    connectors['project'] = _is.EndpointConnector(
      name: 'project',
      endpoint: endpoints['project']!,
      methodConnectors: {
        'createProject': _is.MethodConnector(
          name: 'createProject',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'clientId': _is.ParameterDescription(
              name: 'clientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'contractValueMinor': _is.ParameterDescription(
              name: 'contractValueMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'estimatedCostMinor': _is.ParameterDescription(
              name: 'estimatedCostMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'hourlyRateMinor': _is.ParameterDescription(
              name: 'hourlyRateMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'estimatedHours': _is.ParameterDescription(
              name: 'estimatedHours',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'startDate': _is.ParameterDescription(
              name: 'startDate',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'deadline': _is.ParameterDescription(
              name: 'deadline',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'currency': _is.ParameterDescription(
              name: 'currency',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .createProject(
                    session,
                    params['workspaceId'],
                    params['clientId'],
                    params['name'],
                    params['description'],
                    params['contractValueMinor'],
                    params['estimatedCostMinor'],
                    params['hourlyRateMinor'],
                    params['estimatedHours'],
                    params['startDate'],
                    params['deadline'],
                    params['status'],
                    params['currency'],
                  ),
        ),
        'listProjects': _is.MethodConnector(
          name: 'listProjects',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .listProjects(
                    session,
                    params['workspaceId'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getProject': _is.MethodConnector(
          name: 'getProject',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .getProject(
                    session,
                    params['projectId'],
                  ),
        ),
        'updateProject': _is.MethodConnector(
          name: 'updateProject',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'contractValueMinor': _is.ParameterDescription(
              name: 'contractValueMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'estimatedCostMinor': _is.ParameterDescription(
              name: 'estimatedCostMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'hourlyRateMinor': _is.ParameterDescription(
              name: 'hourlyRateMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'estimatedHours': _is.ParameterDescription(
              name: 'estimatedHours',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'startDate': _is.ParameterDescription(
              name: 'startDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'deadline': _is.ParameterDescription(
              name: 'deadline',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'currency': _is.ParameterDescription(
              name: 'currency',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .updateProject(
                    session,
                    params['projectId'],
                    params['name'],
                    params['description'],
                    params['contractValueMinor'],
                    params['estimatedCostMinor'],
                    params['hourlyRateMinor'],
                    params['estimatedHours'],
                    params['startDate'],
                    params['deadline'],
                    params['status'],
                    params['currency'],
                  ),
        ),
        'archiveProject': _is.MethodConnector(
          name: 'archiveProject',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .archiveProject(
                    session,
                    params['projectId'],
                  ),
        ),
        'restoreProject': _is.MethodConnector(
          name: 'restoreProject',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['project'] as _iemg8ri2.ProjectEndpoint)
                  .restoreProject(
                    session,
                    params['projectId'],
                  ),
        ),
      },
    );
    connectors['quotation'] = _is.EndpointConnector(
      name: 'quotation',
      endpoint: endpoints['quotation']!,
      methodConnectors: {
        'createQuotation': _is.MethodConnector(
          name: 'createQuotation',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'clientId': _is.ParameterDescription(
              name: 'clientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'originalContractValueMinor': _is.ParameterDescription(
              name: 'originalContractValueMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'additionalWorkValueMinor': _is.ParameterDescription(
              name: 'additionalWorkValueMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'totalValueMinor': _is.ParameterDescription(
              name: 'totalValueMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'currency': _is.ParameterDescription(
              name: 'currency',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'aiAnalysisResult': _is.ParameterDescription(
              name: 'aiAnalysisResult',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quotation'] as _i2s6gv8k.QuotationEndpoint)
                  .createQuotation(
                    session,
                    params['workspaceId'],
                    params['projectId'],
                    params['clientId'],
                    params['title'],
                    params['originalContractValueMinor'],
                    params['additionalWorkValueMinor'],
                    params['totalValueMinor'],
                    params['status'],
                    params['currency'],
                    params['description'],
                    params['aiAnalysisResult'],
                  ),
        ),
        'listQuotations': _is.MethodConnector(
          name: 'listQuotations',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quotation'] as _i2s6gv8k.QuotationEndpoint)
                  .listQuotations(
                    session,
                    params['workspaceId'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getQuotation': _is.MethodConnector(
          name: 'getQuotation',
          params: {
            'quotationId': _is.ParameterDescription(
              name: 'quotationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quotation'] as _i2s6gv8k.QuotationEndpoint)
                  .getQuotation(
                    session,
                    params['quotationId'],
                    params['workspaceId'],
                  ),
        ),
        'updateQuotationStatus': _is.MethodConnector(
          name: 'updateQuotationStatus',
          params: {
            'quotationId': _is.ParameterDescription(
              name: 'quotationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quotation'] as _i2s6gv8k.QuotationEndpoint)
                  .updateQuotationStatus(
                    session,
                    params['quotationId'],
                    params['status'],
                    params['workspaceId'],
                  ),
        ),
        'updateQuotationValue': _is.MethodConnector(
          name: 'updateQuotationValue',
          params: {
            'quotationId': _is.ParameterDescription(
              name: 'quotationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'totalValueMinor': _is.ParameterDescription(
              name: 'totalValueMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quotation'] as _i2s6gv8k.QuotationEndpoint)
                  .updateQuotationValue(
                    session,
                    params['quotationId'],
                    params['totalValueMinor'],
                  ),
        ),
      },
    );
    connectors['scopeAnalysis'] = _is.EndpointConnector(
      name: 'scopeAnalysis',
      endpoint: endpoints['scopeAnalysis']!,
      methodConnectors: {
        'analyzeRequestAgainstScope': _is.MethodConnector(
          name: 'analyzeRequestAgainstScope',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'clientRequest': _is.ParameterDescription(
              name: 'clientRequest',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['scopeAnalysis']
                          as _i2s6gv8k.ScopeAnalysisEndpoint)
                      .analyzeRequestAgainstScope(
                        session,
                        params['projectId'],
                        params['clientRequest'],
                      ),
        ),
        'createQuotationFromAnalysis': _is.MethodConnector(
          name: 'createQuotationFromAnalysis',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'clientId': _is.ParameterDescription(
              name: 'clientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'analysis': _is.ParameterDescription(
              name: 'analysis',
              type: _is.getType<Map<String, dynamic>>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'additionalWorkValueMinor': _is.ParameterDescription(
              name: 'additionalWorkValueMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'currency': _is.ParameterDescription(
              name: 'currency',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['scopeAnalysis']
                          as _i2s6gv8k.ScopeAnalysisEndpoint)
                      .createQuotationFromAnalysis(
                        session,
                        params['projectId'],
                        params['clientId'],
                        params['workspaceId'],
                        params['analysis'],
                        params['title'],
                        params['additionalWorkValueMinor'],
                        params['currency'],
                      ),
        ),
      },
    );
    connectors['scopeAgreement'] = _is.EndpointConnector(
      name: 'scopeAgreement',
      endpoint: endpoints['scopeAgreement']!,
      methodConnectors: {
        'createScopeAgreement': _is.MethodConnector(
          name: 'createScopeAgreement',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'objectives': _is.ParameterDescription(
              name: 'objectives',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'deliverables': _is.ParameterDescription(
              name: 'deliverables',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'includedFeatures': _is.ParameterDescription(
              name: 'includedFeatures',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'excludedFeatures': _is.ParameterDescription(
              name: 'excludedFeatures',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'includedRevisions': _is.ParameterDescription(
              name: 'includedRevisions',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'paymentTerms': _is.ParameterDescription(
              name: 'paymentTerms',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'budgetMinor': _is.ParameterDescription(
              name: 'budgetMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'deadline': _is.ParameterDescription(
              name: 'deadline',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'additionalRateMinor': _is.ParameterDescription(
              name: 'additionalRateMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['scopeAgreement']
                          as _i3vljknh.ScopeAgreementEndpoint)
                      .createScopeAgreement(
                        session,
                        params['workspaceId'],
                        params['projectId'],
                        params['objectives'],
                        params['deliverables'],
                        params['includedFeatures'],
                        params['excludedFeatures'],
                        params['includedRevisions'],
                        params['paymentTerms'],
                        params['budgetMinor'],
                        params['deadline'],
                        params['additionalRateMinor'],
                        params['notes'],
                      ),
        ),
        'getScopeAgreement': _is.MethodConnector(
          name: 'getScopeAgreement',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['scopeAgreement']
                          as _i3vljknh.ScopeAgreementEndpoint)
                      .getScopeAgreement(
                        session,
                        params['projectId'],
                        params['workspaceId'],
                      ),
        ),
        'updateScopeAgreement': _is.MethodConnector(
          name: 'updateScopeAgreement',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'objectives': _is.ParameterDescription(
              name: 'objectives',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'deliverables': _is.ParameterDescription(
              name: 'deliverables',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'includedFeatures': _is.ParameterDescription(
              name: 'includedFeatures',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'excludedFeatures': _is.ParameterDescription(
              name: 'excludedFeatures',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'includedRevisions': _is.ParameterDescription(
              name: 'includedRevisions',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'paymentTerms': _is.ParameterDescription(
              name: 'paymentTerms',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'budgetMinor': _is.ParameterDescription(
              name: 'budgetMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'deadline': _is.ParameterDescription(
              name: 'deadline',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'additionalRateMinor': _is.ParameterDescription(
              name: 'additionalRateMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['scopeAgreement']
                          as _i3vljknh.ScopeAgreementEndpoint)
                      .updateScopeAgreement(
                        session,
                        params['projectId'],
                        params['workspaceId'],
                        objectives: params['objectives'],
                        deliverables: params['deliverables'],
                        includedFeatures: params['includedFeatures'],
                        excludedFeatures: params['excludedFeatures'],
                        includedRevisions: params['includedRevisions'],
                        paymentTerms: params['paymentTerms'],
                        budgetMinor: params['budgetMinor'],
                        deadline: params['deadline'],
                        additionalRateMinor: params['additionalRateMinor'],
                        notes: params['notes'],
                      ),
        ),
        'lockScopeAgreement': _is.MethodConnector(
          name: 'lockScopeAgreement',
          params: {
            'projectId': _is.ParameterDescription(
              name: 'projectId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['scopeAgreement']
                          as _i3vljknh.ScopeAgreementEndpoint)
                      .lockScopeAgreement(
                        session,
                        params['projectId'],
                        params['workspaceId'],
                      ),
        ),
      },
    );
    connectors['workspace'] = _is.EndpointConnector(
      name: 'workspace',
      endpoint: endpoints['workspace']!,
      methodConnectors: {
        'createWorkspace': _is.MethodConnector(
          name: 'createWorkspace',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ownerUserId': _is.ParameterDescription(
              name: 'ownerUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'defaultCurrency': _is.ParameterDescription(
              name: 'defaultCurrency',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workspace'] as _i9dwb32i.WorkspaceEndpoint)
                  .createWorkspace(
                    session,
                    params['name'],
                    params['type'],
                    params['ownerUserId'],
                    params['defaultCurrency'],
                  ),
        ),
        'getWorkspace': _is.MethodConnector(
          name: 'getWorkspace',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workspace'] as _i9dwb32i.WorkspaceEndpoint)
                  .getWorkspace(
                    session,
                    params['workspaceId'],
                  ),
        ),
        'listWorkspaces': _is.MethodConnector(
          name: 'listWorkspaces',
          params: {
            'ownerUserId': _is.ParameterDescription(
              name: 'ownerUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workspace'] as _i9dwb32i.WorkspaceEndpoint)
                  .listWorkspaces(
                    session,
                    params['ownerUserId'],
                  ),
        ),
        'updateWorkspace': _is.MethodConnector(
          name: 'updateWorkspace',
          params: {
            'workspaceId': _is.ParameterDescription(
              name: 'workspaceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'defaultCurrency': _is.ParameterDescription(
              name: 'defaultCurrency',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workspace'] as _i9dwb32i.WorkspaceEndpoint)
                  .updateWorkspace(
                    session,
                    params['workspaceId'],
                    params['name'],
                    params['type'],
                    params['defaultCurrency'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
