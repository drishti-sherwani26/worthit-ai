// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worthit_client/worthit_client.dart';
import '../services/project_quotation_service.dart';
import '../state/workspace_state.dart';
import '../theme/worthit_theme.dart';
import '../widgets/worthit_button.dart';
import '../widgets/worthit_empty_state.dart';
import '../widgets/worthit_status_badge.dart';

class QuotationsScreen extends StatefulWidget {
  final WorkspaceState workspace;
  final int workspaceId;
  final VoidCallback onBack;

  const QuotationsScreen({
    super.key,
    required this.workspace,
    required this.workspaceId,
    required this.onBack,
  });

  @override
  State<QuotationsScreen> createState() => _QuotationsScreenState();
}

class _QuotationsScreenState extends State<QuotationsScreen> {
  final _quotationService = QuotationService();

  List<QuotationRecord> _quotations = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadQuotations();
  }

  Future<void> _loadQuotations() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final quotations = await _quotationService.listQuotations(widget.workspaceId);
      setState(() {
        _quotations = quotations;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load quotations: $e';
        _loading = false;
      });
    }
  }

  Future<void> _updateQuotationStatus(int quotationId, String status) async {
    try {
      await _quotationService.updateQuotationStatus(
        quotationId: quotationId,
        status: status,
      );
      _loadQuotations();
    } catch (e) {
      setState(() => _error = 'Failed to update quotation: $e');
    }
  }

  WorthItStatusTone _statusTone(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return WorthItStatusTone.positive;
      case 'rejected':
        return WorthItStatusTone.error;
      case 'pending':
        return WorthItStatusTone.warning;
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
        title: const Text('Quotations'),
        backgroundColor: WorthItColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: widget.onBack,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quotations',
                  style: WorthItTheme.serifHeadline(fontSize: 28),
                ),
                const SizedBox(height: 4),
                Text(
                  'Review draft quotations and track client approvals.',
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 24),
                if (_error != null) ...[
                  Text(
                    _error!,
                    style: TextStyle(color: WorthItColors.error, fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                ],
                if (_loading)
                  const Center(child: CircularProgressIndicator())
                else if (_quotations.isEmpty)
                  WorthItEmptyState(
                    icon: Icons.description_outlined,
                    title: 'No quotations drafted yet',
                    description:
                        'Revised quotations prepared from flagged scope changes will appear here for review before sending to clients.',
                  )
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: _quotations.length,
                      itemBuilder: (context, index) {
                        final q = _quotations[index];
                        return _QuotationRow(
                          quotation: q,
                          onApprove: () => _updateQuotationStatus(q.id!, 'Approved'),
                          onReject: () => _updateQuotationStatus(q.id!, 'Rejected'),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuotationRow extends StatelessWidget {
  final QuotationRecord quotation;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  const _QuotationRow({
    required this.quotation,
    required this.onApprove,
    required this.onReject,
  });

  WorthItStatusTone _tone(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return WorthItStatusTone.positive;
      case 'rejected':
        return WorthItStatusTone.error;
      default:
        return WorthItStatusTone.neutral;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final status = quotation.status;
    final canAct = status.toLowerCase() == 'draft';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: WorthItColors.surface,
        borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
        border: Border.all(color: WorthItColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quotation.title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      quotation.description ?? 'No description',
                      style: textTheme.bodySmall?.copyWith(
                        color: WorthItColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  WorthItStatusBadge(
                    label: status,
                    tone: _tone(status),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₹${quotation.totalValueMinor / 100}',
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                'Client request analysis: ${quotation.aiAnalysisResult ?? 'N/A'}',
                style: textTheme.bodySmall?.copyWith(color: WorthItColors.textMuted),
              ),
              const Spacer(),
              if (canAct) ...[
                WorthItButton(
                  label: 'Approve',
                  variant: WorthItButtonVariant.secondary,
                  compact: true,
                  onPressed: onApprove,
                ),
                const SizedBox(width: 8),
                WorthItButton(
                  label: 'Reject',
                  variant: WorthItButtonVariant.ghost,
                  compact: true,
                  onPressed: onReject,
                ),
              ] else ...[
                Text(
                  'Status: $status',
                  style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
