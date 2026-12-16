// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worthit_client/worthit_client.dart';
import '../services/project_quotation_service.dart';
import '../state/workspace_state.dart';
import '../theme/worthit_theme.dart';
import '../widgets/worthit_button.dart';
import '../widgets/worthit_status_badge.dart';
import '../widgets/worthit_text_field.dart';

class ScopeAnalysisScreen extends StatefulWidget {
  final WorkspaceState workspace;
  final int workspaceId;
  final int projectId;
  final VoidCallback onBack;

  const ScopeAnalysisScreen({
    super.key,
    required this.workspace,
    required this.workspaceId,
    required this.projectId,
    required this.onBack,
  });

  @override
  State<ScopeAnalysisScreen> createState() => _ScopeAnalysisScreenState();
}

class _ScopeAnalysisScreenState extends State<ScopeAnalysisScreen> {
  final _analysisService = QuotationService();
  final _projectService = ProjectService();

  final _requestController = TextEditingController();
  bool _loading = false;
  String? _error;
  Map<String, dynamic>? _analysisResult;
  String? _selectedAction;
  String? _quotationError;
  String? _quotationSuccess;

  final List<_ActionOption> _actionOptions = const [
    _ActionOption(
      value: 'approve',
      label: 'Approve quotation',
      description: 'Create quotation for additional work.',
    ),
    _ActionOption(
      value: 'reject',
      label: 'Reject quotation',
      description: 'Request clarification or decline additional work.',
    ),
  ];

  @override
  void dispose() {
    _requestController.dispose();
    super.dispose();
  }

  Future<void> _analyzeRequest() async {
    final request = _requestController.text.trim();
    if (request.isEmpty) {
      setState(() => _error = 'Please enter a client request to analyze.');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _analysisResult = null;
      _quotationError = null;
      _quotationSuccess = null;
    });

    try {
      final result = await _analysisService.analyzeRequestAgainstScope(
        projectId: widget.projectId,
        clientRequest: request,
      );
      if (!mounted) return;
      setState(() {
        _loading = false;
        _analysisResult = result;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Analysis failed: $e';
      });
    }
  }

  Future<void> _createQuotationFromAnalysis() async {
    final analysis = _analysisResult;
    if (analysis == null) return;

    // Find the project to get clientId and currency
    final project = await _projectService.getProject(widget.projectId);
    if (project == null) {
      setState(() => _quotationError = 'Project not found.');
      return;
    }

    final additionalRate = (analysis['additionalRateMinor'] as int? ?? 0);
    final status = analysis['status'] as String? ?? 'ambiguous';

    if (status != 'additional') {
      setState(() {
        _quotationError =
            'This request does not require additional work quotation (status: $status).';
      });
      return;
    }

    setState(() {
      _quotationError = null;
      _quotationSuccess = null;
    });

    try {
      final quotation = await _analysisService.createQuotationFromAnalysis(
        projectId: widget.projectId,
        clientId: project.clientId,
        workspaceId: widget.workspaceId,
        analysis: analysis,
        title: 'Additional work - ${DateTime.now().toString().substring(0, 10)}',
        additionalWorkValueMinor: additionalRate,
        currency: project.currency,
      );

      if (!mounted) return;
      if (quotation == null) {
        setState(() => _quotationError = 'Failed to create quotation.');
      } else {
        setState(() {
          _quotationSuccess = 'Quotation created successfully.';
          _selectedAction = null;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _quotationError = 'Failed to create quotation: $e');
    }
  }

  WorthItStatusTone _toneForStatus(String status) {
    switch (status.toLowerCase()) {
      case 'included':
        return WorthItStatusTone.positive;
      case 'additional':
        return WorthItStatusTone.warning;
      case 'ambiguous':
        return WorthItStatusTone.neutral;
      default:
        return WorthItStatusTone.neutral;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: WorthItColors.background,
      appBar: AppBar(
        title: const Text('Scope Analysis'),
        backgroundColor: WorthItColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: widget.onBack,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Scope Analysis',
              style: WorthItTheme.serifHeadline(fontSize: 28),
            ),
            const SizedBox(height: 4),
            Text(
              'Compare a new client request against the original project scope.',
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 32),

            // Client request input
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WorthItTextField(
                  label: 'Client request',
                  controller: _requestController,
                  maxLines: 4,
                  hintText: 'e.g. Can you add multi-warehouse inventory export?',
                ),
                const SizedBox(height: 12),
                if (_error != null) ...[
                  Text(
                    _error!,
                    style: TextStyle(color: WorthItColors.error, fontSize: 13),
                  ),
                ],
                const SizedBox(height: 16),
                WorthItButton(
                  label: 'Analyze against scope',
                  onPressed: _loading ? null : _analyzeRequest,
                ),
                if (_loading) ...[
                  const SizedBox(height: 12),
                  const Center(child: CircularProgressIndicator()),
                ],
              ],
            ),

            if (_analysisResult != null) ...[
              const SizedBox(height: 32),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Analysis result',
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(width: 10),
                      WorthItStatusBadge(
                        label: '${_analysisResult!['status']}',
                        tone: _toneForStatus(
                          _analysisResult!['status'] as String,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: WorthItColors.surface,
                      borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
                      border: Border.all(color: WorthItColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reasoning',
                          style: textTheme.labelMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _analysisResult!['reasoning'] as String,
                          style: textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 12),
                        if (_analysisResult!['additionalRateMinor'] != null)
                          Text(
                            'Additional work rate: ₹${(_analysisResult!['additionalRateMinor'] as int) / 100}',
                            style: textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  if (_analysisResult!['status'] == 'additional') ...[
                    Text(
                      'Create quotation for additional work',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    WorthItTextField(
                      label: 'Quotation title',
                      controller: TextEditingController(
                        text:
                            'Additional work - ${DateTime.now().toString().substring(0, 10)}',
                      ),
                    ),
                    const SizedBox(height: 16),
                    WorthItButton(
                      label: 'Create quotation',
                      onPressed: _createQuotationFromAnalysis,
                    ),
                  ] else ...[
                    WorthItButton(
                      label: 'Request is within scope',
                      variant: WorthItButtonVariant.secondary,
                      onPressed: null,
                    ),
                  ],

                  if (_quotationError != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _quotationError!,
                      style: TextStyle(color: WorthItColors.error, fontSize: 13),
                    ),
                  ],
                  if (_quotationSuccess != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _quotationSuccess!,
                      style: TextStyle(
                        color: WorthItColors.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ],

            const SizedBox(height: 32),
            WorthItButton(
              label: 'Back to project',
              variant: WorthItButtonVariant.ghost,
              onPressed: widget.onBack,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionOption {
  const _ActionOption({
    required this.value,
    required this.label,
    required this.description,
  });

  final String value;
  final String label;
  final String description;
}
