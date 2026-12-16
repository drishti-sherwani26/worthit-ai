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
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:worthit_client/src/protocol/activity_log.dart' as _is47w59r;
import 'package:worthit_client/src/protocol/client_record.dart' as _il7ajkw1;
import 'package:worthit_client/src/protocol/greetings/greeting.dart'
    as _i4npdluq;
import 'package:worthit_client/src/protocol/project_record.dart' as _idx9ew9s;
import 'package:worthit_client/src/protocol/quotation_record.dart' as _i0ij1jak;
import 'package:worthit_client/src/protocol/scope_agreement.dart' as _i2k2purc;
import 'package:worthit_client/src/protocol/workspace.dart' as _ie0rikgq;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Activity log endpoint for tracking workspace events.
/// {@category Endpoint}
class EndpointActivityLog extends _isc.EndpointRef {
  EndpointActivityLog(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'activityLog';

  /// Logs an activity event.
  _ida.Future<_is47w59r.ActivityLog> logActivity(
    int workspaceId,
    int actorUserId,
    String eventType,
    String? entityReference,
  ) => caller.callServerEndpoint<_is47w59r.ActivityLog>(
    'activityLog',
    'logActivity',
    {
      'workspaceId': workspaceId,
      'actorUserId': actorUserId,
      'eventType': eventType,
      'entityReference': entityReference,
    },
  );

  /// Retrieves activity logs for a workspace.
  _ida.Future<List<_is47w59r.ActivityLog>> getActivityLogs(
    int workspaceId, {
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_is47w59r.ActivityLog>>(
    'activityLog',
    'getActivityLogs',
    {
      'workspaceId': workspaceId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Retrieves recent activity logs for a workspace.
  _ida.Future<List<_is47w59r.ActivityLog>> getRecentActivity(
    int workspaceId, {
    required int limit,
  }) => caller.callServerEndpoint<List<_is47w59r.ActivityLog>>(
    'activityLog',
    'getRecentActivity',
    {
      'workspaceId': workspaceId,
      'limit': limit,
    },
  );
}

/// Client endpoint for managing clients.
/// {@category Endpoint}
class EndpointClient extends _isc.EndpointRef {
  EndpointClient(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'client';

  /// Creates a new client in a workspace.
  _ida.Future<_il7ajkw1.ClientRecord> createClient(
    int workspaceId,
    String name,
    String contactPerson,
    String email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
  ) => caller.callServerEndpoint<_il7ajkw1.ClientRecord>(
    'client',
    'createClient',
    {
      'workspaceId': workspaceId,
      'name': name,
      'contactPerson': contactPerson,
      'email': email,
      'phone': phone,
      'industry': industry,
      'website': website,
      'notes': notes,
    },
  );

  /// Lists all clients in a workspace.
  _ida.Future<List<_il7ajkw1.ClientRecord>> listClients(
    int workspaceId, {
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_il7ajkw1.ClientRecord>>(
    'client',
    'listClients',
    {
      'workspaceId': workspaceId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Retrieves a client by ID, verifying workspace ownership.
  _ida.Future<_il7ajkw1.ClientRecord?> getClient(
    int clientId,
    int workspaceId,
  ) => caller.callServerEndpoint<_il7ajkw1.ClientRecord?>(
    'client',
    'getClient',
    {
      'clientId': clientId,
      'workspaceId': workspaceId,
    },
  );

  /// Updates a client, verifying workspace ownership.
  _ida.Future<_il7ajkw1.ClientRecord?> updateClient(
    int clientId,
    int workspaceId, {
    String? name,
    String? contactPerson,
    String? email,
    String? phone,
    String? industry,
    String? website,
    String? notes,
    String? status,
  }) => caller.callServerEndpoint<_il7ajkw1.ClientRecord?>(
    'client',
    'updateClient',
    {
      'clientId': clientId,
      'workspaceId': workspaceId,
      'name': name,
      'contactPerson': contactPerson,
      'email': email,
      'phone': phone,
      'industry': industry,
      'website': website,
      'notes': notes,
      'status': status,
    },
  );

  /// Archives a client (sets status to Archived), verifying workspace ownership.
  _ida.Future<_il7ajkw1.ClientRecord?> archiveClient(
    int clientId,
    int workspaceId,
  ) => caller.callServerEndpoint<_il7ajkw1.ClientRecord?>(
    'client',
    'archiveClient',
    {
      'clientId': clientId,
      'workspaceId': workspaceId,
    },
  );

  /// Restores an archived client (sets status to Active), verifying workspace ownership.
  _ida.Future<_il7ajkw1.ClientRecord?> restoreClient(
    int clientId,
    int workspaceId,
  ) => caller.callServerEndpoint<_il7ajkw1.ClientRecord?>(
    'client',
    'restoreClient',
    {
      'clientId': clientId,
      'workspaceId': workspaceId,
    },
  );
}

/// Project endpoint for managing projects.
/// {@category Endpoint}
class EndpointProject extends _isc.EndpointRef {
  EndpointProject(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'project';

  /// Creates a new project in a workspace.
  _ida.Future<_idx9ew9s.ProjectRecord> createProject(
    int workspaceId,
    int clientId,
    String name,
    String description,
    int contractValueMinor,
    int estimatedCostMinor,
    int hourlyRateMinor,
    double estimatedHours,
    DateTime startDate,
    DateTime deadline,
    String status,
    String currency,
  ) => caller.callServerEndpoint<_idx9ew9s.ProjectRecord>(
    'project',
    'createProject',
    {
      'workspaceId': workspaceId,
      'clientId': clientId,
      'name': name,
      'description': description,
      'contractValueMinor': contractValueMinor,
      'estimatedCostMinor': estimatedCostMinor,
      'hourlyRateMinor': hourlyRateMinor,
      'estimatedHours': estimatedHours,
      'startDate': startDate,
      'deadline': deadline,
      'status': status,
      'currency': currency,
    },
  );

  /// Lists all projects in a workspace.
  _ida.Future<List<_idx9ew9s.ProjectRecord>> listProjects(
    int workspaceId, {
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_idx9ew9s.ProjectRecord>>(
    'project',
    'listProjects',
    {
      'workspaceId': workspaceId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Retrieves a project by ID.
  _ida.Future<_idx9ew9s.ProjectRecord?> getProject(int projectId) =>
      caller.callServerEndpoint<_idx9ew9s.ProjectRecord?>(
        'project',
        'getProject',
        {'projectId': projectId},
      );

  /// Updates a project.
  _ida.Future<_idx9ew9s.ProjectRecord?> updateProject(
    int projectId,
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
  ) => caller.callServerEndpoint<_idx9ew9s.ProjectRecord?>(
    'project',
    'updateProject',
    {
      'projectId': projectId,
      'name': name,
      'description': description,
      'contractValueMinor': contractValueMinor,
      'estimatedCostMinor': estimatedCostMinor,
      'hourlyRateMinor': hourlyRateMinor,
      'estimatedHours': estimatedHours,
      'startDate': startDate,
      'deadline': deadline,
      'status': status,
      'currency': currency,
    },
  );

  /// Archives a project.
  _ida.Future<_idx9ew9s.ProjectRecord?> archiveProject(int projectId) =>
      caller.callServerEndpoint<_idx9ew9s.ProjectRecord?>(
        'project',
        'archiveProject',
        {'projectId': projectId},
      );

  /// Restores an archived project.
  _ida.Future<_idx9ew9s.ProjectRecord?> restoreProject(int projectId) =>
      caller.callServerEndpoint<_idx9ew9s.ProjectRecord?>(
        'project',
        'restoreProject',
        {'projectId': projectId},
      );
}

/// Quotation endpoint for managing quotations.
/// {@category Endpoint}
class EndpointQuotation extends _isc.EndpointRef {
  EndpointQuotation(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'quotation';

  /// Creates a new quotation.
  _ida.Future<_i0ij1jak.QuotationRecord> createQuotation(
    int workspaceId,
    int projectId,
    int clientId,
    String title,
    int originalContractValueMinor,
    int additionalWorkValueMinor,
    int totalValueMinor,
    String status,
    String currency,
    String? description,
    String? aiAnalysisResult,
  ) => caller.callServerEndpoint<_i0ij1jak.QuotationRecord>(
    'quotation',
    'createQuotation',
    {
      'workspaceId': workspaceId,
      'projectId': projectId,
      'clientId': clientId,
      'title': title,
      'originalContractValueMinor': originalContractValueMinor,
      'additionalWorkValueMinor': additionalWorkValueMinor,
      'totalValueMinor': totalValueMinor,
      'status': status,
      'currency': currency,
      'description': description,
      'aiAnalysisResult': aiAnalysisResult,
    },
  );

  /// Lists all quotations in a workspace.
  _ida.Future<List<_i0ij1jak.QuotationRecord>> listQuotations(
    int workspaceId, {
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_i0ij1jak.QuotationRecord>>(
    'quotation',
    'listQuotations',
    {
      'workspaceId': workspaceId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Retrieves a quotation by ID, verifying workspace ownership.
  _ida.Future<_i0ij1jak.QuotationRecord?> getQuotation(
    int quotationId,
    int workspaceId,
  ) => caller.callServerEndpoint<_i0ij1jak.QuotationRecord?>(
    'quotation',
    'getQuotation',
    {
      'quotationId': quotationId,
      'workspaceId': workspaceId,
    },
  );

  /// Updates a quotation status (approve/reject), verifying workspace ownership.
  _ida.Future<_i0ij1jak.QuotationRecord?> updateQuotationStatus(
    int quotationId,
    String status,
    int workspaceId,
  ) => caller.callServerEndpoint<_i0ij1jak.QuotationRecord?>(
    'quotation',
    'updateQuotationStatus',
    {
      'quotationId': quotationId,
      'status': status,
      'workspaceId': workspaceId,
    },
  );

  /// Updates quotation total value (for revenue tracking).
  _ida.Future<_i0ij1jak.QuotationRecord?> updateQuotationValue(
    int quotationId,
    int totalValueMinor,
  ) => caller.callServerEndpoint<_i0ij1jak.QuotationRecord?>(
    'quotation',
    'updateQuotationValue',
    {
      'quotationId': quotationId,
      'totalValueMinor': totalValueMinor,
    },
  );
}

/// AI Scope Analysis endpoint - analyzes client requests against project scope.
/// {@category Endpoint}
class EndpointScopeAnalysis extends _isc.EndpointRef {
  EndpointScopeAnalysis(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'scopeAnalysis';

  /// Analyzes a client request against the original project scope.
  /// Returns whether the request is included, additional, or ambiguous.
  _ida.Future<Map<String, dynamic>> analyzeRequestAgainstScope(
    int projectId,
    String clientRequest,
  ) => caller.callServerEndpoint<Map<String, dynamic>>(
    'scopeAnalysis',
    'analyzeRequestAgainstScope',
    {
      'projectId': projectId,
      'clientRequest': clientRequest,
    },
  );

  /// Convert analysis result into an editable quotation draft.
  _ida.Future<_i0ij1jak.QuotationRecord?> createQuotationFromAnalysis(
    int projectId,
    int clientId,
    int workspaceId,
    Map<String, dynamic> analysis,
    String title,
    int additionalWorkValueMinor,
    String currency,
  ) => caller.callServerEndpoint<_i0ij1jak.QuotationRecord?>(
    'scopeAnalysis',
    'createQuotationFromAnalysis',
    {
      'projectId': projectId,
      'clientId': clientId,
      'workspaceId': workspaceId,
      'analysis': analysis,
      'title': title,
      'additionalWorkValueMinor': additionalWorkValueMinor,
      'currency': currency,
    },
  );
}

/// {@category Endpoint}
class EndpointScopeAgreement extends _isc.EndpointRef {
  EndpointScopeAgreement(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'scopeAgreement';

  _ida.Future<_i2k2purc.ScopeAgreement> createScopeAgreement(
    int workspaceId,
    int projectId,
    String objectives,
    String deliverables,
    String includedFeatures,
    String excludedFeatures,
    int includedRevisions,
    String paymentTerms,
    int budgetMinor,
    DateTime deadline,
    int additionalRateMinor,
    String notes,
  ) => caller.callServerEndpoint<_i2k2purc.ScopeAgreement>(
    'scopeAgreement',
    'createScopeAgreement',
    {
      'workspaceId': workspaceId,
      'projectId': projectId,
      'objectives': objectives,
      'deliverables': deliverables,
      'includedFeatures': includedFeatures,
      'excludedFeatures': excludedFeatures,
      'includedRevisions': includedRevisions,
      'paymentTerms': paymentTerms,
      'budgetMinor': budgetMinor,
      'deadline': deadline,
      'additionalRateMinor': additionalRateMinor,
      'notes': notes,
    },
  );

  _ida.Future<_i2k2purc.ScopeAgreement?> getScopeAgreement(
    int projectId,
    int workspaceId,
  ) => caller.callServerEndpoint<_i2k2purc.ScopeAgreement?>(
    'scopeAgreement',
    'getScopeAgreement',
    {
      'projectId': projectId,
      'workspaceId': workspaceId,
    },
  );

  _ida.Future<_i2k2purc.ScopeAgreement?> updateScopeAgreement(
    int projectId,
    int workspaceId, {
    String? objectives,
    String? deliverables,
    String? includedFeatures,
    String? excludedFeatures,
    int? includedRevisions,
    String? paymentTerms,
    int? budgetMinor,
    DateTime? deadline,
    int? additionalRateMinor,
    String? notes,
  }) => caller.callServerEndpoint<_i2k2purc.ScopeAgreement?>(
    'scopeAgreement',
    'updateScopeAgreement',
    {
      'projectId': projectId,
      'workspaceId': workspaceId,
      'objectives': objectives,
      'deliverables': deliverables,
      'includedFeatures': includedFeatures,
      'excludedFeatures': excludedFeatures,
      'includedRevisions': includedRevisions,
      'paymentTerms': paymentTerms,
      'budgetMinor': budgetMinor,
      'deadline': deadline,
      'additionalRateMinor': additionalRateMinor,
      'notes': notes,
    },
  );

  _ida.Future<_i2k2purc.ScopeAgreement?> lockScopeAgreement(
    int projectId,
    int workspaceId,
  ) => caller.callServerEndpoint<_i2k2purc.ScopeAgreement?>(
    'scopeAgreement',
    'lockScopeAgreement',
    {
      'projectId': projectId,
      'workspaceId': workspaceId,
    },
  );
}

/// Workspace endpoint for managing workspaces.
/// {@category Endpoint}
class EndpointWorkspace extends _isc.EndpointRef {
  EndpointWorkspace(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'workspace';

  /// Creates a new workspace.
  _ida.Future<_ie0rikgq.Workspace> createWorkspace(
    String name,
    String type,
    int ownerUserId,
    String defaultCurrency,
  ) => caller.callServerEndpoint<_ie0rikgq.Workspace>(
    'workspace',
    'createWorkspace',
    {
      'name': name,
      'type': type,
      'ownerUserId': ownerUserId,
      'defaultCurrency': defaultCurrency,
    },
  );

  /// Retrieves a workspace by ID, verifying access.
  _ida.Future<_ie0rikgq.Workspace?> getWorkspace(int workspaceId) =>
      caller.callServerEndpoint<_ie0rikgq.Workspace?>(
        'workspace',
        'getWorkspace',
        {'workspaceId': workspaceId},
      );

  /// Retrieves all workspaces owned by the user.
  _ida.Future<List<_ie0rikgq.Workspace>> listWorkspaces(int ownerUserId) =>
      caller.callServerEndpoint<List<_ie0rikgq.Workspace>>(
        'workspace',
        'listWorkspaces',
        {'ownerUserId': ownerUserId},
      );

  /// Updates workspace settings.
  _ida.Future<_ie0rikgq.Workspace?> updateWorkspace(
    int workspaceId,
    String? name,
    String? type,
    String? defaultCurrency,
  ) => caller.callServerEndpoint<_ie0rikgq.Workspace?>(
    'workspace',
    'updateWorkspace',
    {
      'workspaceId': workspaceId,
      'name': name,
      'type': type,
      'defaultCurrency': defaultCurrency,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i4npdluq.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i4npdluq.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointActivityLog activityLog = EndpointActivityLog(this);

  late final EndpointClient client = EndpointClient(this);

  late final EndpointProject project = EndpointProject(this);

  late final EndpointQuotation quotation = EndpointQuotation(this);

  late final EndpointScopeAnalysis scopeAnalysis = EndpointScopeAnalysis(this);

  late final EndpointScopeAgreement scopeAgreement = EndpointScopeAgreement(
    this,
  );

  late final EndpointWorkspace workspace = EndpointWorkspace(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'activityLog': activityLog,
    'client': client,
    'project': project,
    'quotation': quotation,
    'scopeAnalysis': scopeAnalysis,
    'scopeAgreement': scopeAgreement,
    'workspace': workspace,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
