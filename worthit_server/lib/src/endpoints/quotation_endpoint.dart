import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Quotation endpoint for managing quotations.
class QuotationEndpoint extends Endpoint {
  /// Creates a new quotation.
  Future<QuotationRecord> createQuotation(
    Session session,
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
  ) async {
    final quotation = QuotationRecord(
      workspaceId: workspaceId,
      projectId: projectId,
      clientId: clientId,
      title: title,
      description: description,
      originalContractValueMinor: originalContractValueMinor,
      additionalWorkValueMinor: additionalWorkValueMinor,
      totalValueMinor: totalValueMinor,
      status: status,
      currency: currency,
      aiAnalysisResult: aiAnalysisResult,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await QuotationRecord.db.insertRow(session, quotation);
    return quotation;
  }

  /// Lists all quotations in a workspace.
  Future<List<QuotationRecord>> listQuotations(
    Session session,
    int workspaceId, {
    int? limit,
    int? offset,
  }) async {
    return await QuotationRecord.db.find(
      session,
      where: (t) => t.workspaceId.equals(workspaceId),
      orderBy: (t) => t.createdAt,
      limit: limit,
      offset: offset,
    );
  }

  /// Retrieves a quotation by ID, verifying workspace ownership.
  Future<QuotationRecord?> getQuotation(
    Session session,
    int quotationId,
    int workspaceId,
  ) async {
    final quotation = await QuotationRecord.db.findById(session, quotationId);
    if (quotation == null || quotation.workspaceId != workspaceId) return null;
    return quotation;
  }

  /// Updates a quotation status (approve/reject), verifying workspace ownership.
  Future<QuotationRecord?> updateQuotationStatus(
    Session session,
    int quotationId,
    String status,
    int workspaceId,
  ) async {
    final quotation = await QuotationRecord.db.findById(session, quotationId);
    if (quotation == null || quotation.workspaceId != workspaceId) return null;

    final updated = quotation.copyWith(
      status: status,
      updatedAt: DateTime.now(),
    );

    return await QuotationRecord.db.updateRow(session, updated);
  }

  /// Updates quotation total value (for revenue tracking).
  Future<QuotationRecord?> updateQuotationValue(
    Session session,
    int quotationId,
    int totalValueMinor,
  ) async {
    final quotation = await QuotationRecord.db.findById(session, quotationId);
    if (quotation == null) return null;

    final updated = quotation.copyWith(
      totalValueMinor: totalValueMinor,
      updatedAt: DateTime.now(),
    );

    return await QuotationRecord.db.updateRow(session, updated);
  }
}

/// AI Scope Analysis endpoint - analyzes client requests against project scope.
class ScopeAnalysisEndpoint extends Endpoint {
  /// Analyzes a client request against the original project scope.
  /// Returns whether the request is included, additional, or ambiguous.
  Future<Map<String, dynamic>> analyzeRequestAgainstScope(
    Session session,
    int projectId,
    String clientRequest,
  ) async {
    final project = await ProjectRecord.db.findById(session, projectId);
    if (project == null) {
      throw ArgumentError('Project not found');
    }

    final agreement = await ScopeAgreement.db.findFirstRow(
      session,
      where: (t) => t.projectId.equals(projectId),
    );

    if (agreement == null) {
      throw ArgumentError('Scope agreement not found');
    }

    // Build context for AI analysis
    final analysisContext =
        '''
PROJECT: ${project.name}
CONTRACT VALUE: ${project.contractValueMinor} minor units
ESTIMATED HOURS: ${project.estimatedHours}

SCOPE AGREEMENT:
Objectives: ${agreement.objectives}
Deliverables: ${agreement.deliverables}
Included Features: ${agreement.includedFeatures}
Excluded Features: ${agreement.excludedFeatures}
Included Revisions: ${agreement.includedRevisions}
Payment Terms: ${agreement.paymentTerms}

CLIENT REQUEST:
$clientRequest
''';

    // Perform AI analysis using server-side LLM
    // NOTE: In production, integrate with actual LLM API server-side
    // Never expose API keys in Flutter frontend
    final analysisResult = _performAiScopeAnalysis(
      analysisContext,
      clientRequest,
      agreement,
    );

    return analysisResult;
  }

  /// Perform AI scope analysis server-side.
  /// This is the production LLM integration point.
  Map<String, dynamic> _performAiScopeAnalysis(
    String context,
    String clientRequest,
    ScopeAgreement agreement,
  ) {
    // TODO: Integrate with actual server-side LLM API (e.g., Gemini API)
    // Read API key from secure server environment/configuration
    // Never hardcode or expose API keys

    // For demonstration, use deterministic keyword-based analysis
    // In production, replace with actual LLM API call
    final excluded = agreement.excludedFeatures.toLowerCase();
    final included = agreement.includedFeatures.toLowerCase();
    final objectives = agreement.objectives.toLowerCase();
    final request = clientRequest.toLowerCase();

    // Check if request mentions excluded features
    final excludedKeywords = excluded
        .split(',')
        .where((k) => k.trim().isNotEmpty)
        .map((k) => k.trim());

    final includedKeywords = included
        .split(',')
        .where((k) => k.trim().isNotEmpty)
        .map((k) => k.trim());

    final hasExcludedMatch = excludedKeywords.any((k) => request.contains(k));
    final hasIncludedMatch = includedKeywords.any((k) => request.contains(k));
    final hasObjectiveMatch = objectives
        .split(' ')
        .where((w) => w.length > 4)
        .any((w) => request.contains(w));

    final String status;
    final String reasoning;
    if (hasExcludedMatch && !hasIncludedMatch) {
      status = 'additional';
      reasoning =
          'Request references excluded features: additional work required.';
    } else if (hasIncludedMatch || hasObjectiveMatch) {
      status = 'included';
      reasoning = 'Request falls within included scope or objectives.';
    } else {
      status = 'ambiguous';
      reasoning = 'Request is ambiguous - requires clarification.';
    }

    return {
      'status': status,
      'reasoning': reasoning,
      'projectId': agreement.projectId,
      'analysisContext': context,
      'additionalRateMinor': agreement.additionalRateMinor,
      'includedRevisionsRemaining': agreement.includedRevisions,
    };
  }

  /// Convert analysis result into an editable quotation draft.
  Future<QuotationRecord?> createQuotationFromAnalysis(
    Session session,
    int projectId,
    int clientId,
    int workspaceId,
    Map<String, dynamic> analysis,
    String title,
    int additionalWorkValueMinor,
    String currency,
  ) async {
    final project = await ProjectRecord.db.findById(session, projectId);
    if (project == null) return null;

    final totalValueMinor =
        project.contractValueMinor + additionalWorkValueMinor;

    final quotation = QuotationRecord(
      workspaceId: workspaceId,
      projectId: projectId,
      clientId: clientId,
      title: title,
      description: analysis['reasoning'],
      originalContractValueMinor: project.contractValueMinor,
      additionalWorkValueMinor: additionalWorkValueMinor,
      totalValueMinor: totalValueMinor,
      status: 'Draft',
      currency: currency,
      aiAnalysisResult: analysis['status'],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await QuotationRecord.db.insertRow(session, quotation);
    return quotation;
  }
}
