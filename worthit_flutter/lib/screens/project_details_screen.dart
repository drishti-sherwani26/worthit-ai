// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worthit_client/worthit_client.dart';
import '../services/project_quotation_service.dart';
import '../state/workspace_state.dart';
import '../theme/worthit_theme.dart';
import '../widgets/worthit_button.dart';
import '../widgets/worthit_status_badge.dart';

class ProjectDetailsScreen extends StatefulWidget {
  final WorkspaceState workspace;
  final int workspaceId;
  final int projectId;
  final VoidCallback onBack;
  final VoidCallback onScopeAnalysis;
  final VoidCallback onQuotations;

  const ProjectDetailsScreen({
    super.key,
    required this.workspace,
    required this.workspaceId,
    required this.projectId,
    required this.onBack,
    required this.onScopeAnalysis,
    required this.onQuotations,
  });

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WorthItColors.background,
      appBar: AppBar(
        title: const Text('Project details'),
        backgroundColor: WorthItColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: widget.onBack,
        ),
      ),
      body: FutureBuilder<ProjectRecord?>(
        future: ProjectService().getProject(widget.projectId),
        builder: (context, projectSnapshot) {
          if (projectSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final project = projectSnapshot.data;
          if (project == null) {
            return const Center(child: Text('Project not found'));
          }

          return FutureBuilder<ScopeAgreement?>(
            future: ScopeAgreementService().getScopeAgreement(
              workspaceId: widget.workspaceId,
              projectId: widget.projectId,
            ),
            builder: (context, agreementSnapshot) {
              final agreement = agreementSnapshot.data;
              final isLocked = agreement?.isLocked ?? false;

              final expectedProfit =
                  project.contractValueMinor - project.estimatedCostMinor;
              final expectedMargin = project.contractValueMinor > 0
                  ? (expectedProfit / project.contractValueMinor * 100)
                  : 0.0;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                project.name,
                                style: WorthItTheme.serifHeadline(
                                  fontSize: 28,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                project.description ?? 'No description',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 8),
                              WorthItStatusBadge(
                                label: project.status,
                                tone: WorthItStatusTone.neutral,
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            WorthItButton(
                              label: 'Scope analysis',
                              onPressed: widget.onScopeAnalysis,
                            ),
                            const SizedBox(height: 8),
                            WorthItButton(
                              label: 'Quotations',
                              onPressed: widget.onQuotations,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Overview cards
                    Row(
                      children: [
                        _MetricCard(
                          label: 'Contract value',
                          value: '₹${project.contractValueMinor / 100}',
                          color: WorthItColors.primary,
                        ),
                        const SizedBox(width: 12),
                        _MetricCard(
                          label: 'Expected cost',
                          value: '₹${project.estimatedCostMinor / 100}',
                          color: WorthItColors.textMuted,
                        ),
                        const SizedBox(width: 12),
                        _MetricCard(
                          label: 'Expected profit',
                          value: '₹${expectedProfit / 100}',
                          color: expectedProfit >= 0
                              ? WorthItColors.primary
                              : WorthItColors.error,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Expected profit margin: ${expectedMargin.toStringAsFixed(1)}%',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 32),

                    // Sections
                    Text(
                      'Original agreement',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: WorthItColors.surface,
                        borderRadius: BorderRadius.circular(
                          WorthItSpacing.radiusMd,
                        ),
                        border: Border.all(color: WorthItColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (agreement != null) ...[
                            Text(
                              'Objectives',
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(agreement.objectives),
                            const SizedBox(height: 12),
                            Text(
                              'Deliverables',
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(agreement.deliverables),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Included features',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelMedium,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(agreement.includedFeatures),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Excluded features',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelMedium,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(agreement.excludedFeatures),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Text(
                                  'Included revisions: ${agreement.includedRevisions}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const Spacer(),
                                Text(
                                  'Locked: $isLocked',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                            if (!isLocked) ...[
                              const SizedBox(height: 12),
                              WorthItButton(
                                label: 'Confirm baseline',
                                onPressed: () async {
                                  await ScopeAgreementService()
                                      .lockScopeAgreement(
                                        workspaceId: widget.workspaceId,
                                        projectId: project.id!,
                                      );
                                  if (!mounted) return;
                                  setState(() {});
                                },
                              ),
                            ],
                          ] else
                            const Text('No scope agreement yet.'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Future sections - empty states
                    _FutureSection(
                      title: 'Deliverables',
                      subtitle: 'Track agreed deliverables and progress.',
                    ),
                    _FutureSection(
                      title: 'Scope changes',
                      subtitle:
                          'Scope change detection and quotations will appear here.',
                    ),
                    _FutureSection(
                      title: 'Quotations',
                      subtitle: 'Client quotations will appear here.',
                    ),
                    _FutureSection(
                      title: 'Activity history',
                      subtitle: 'Project activity log will appear here.',
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MetricCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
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
              label,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FutureSection extends StatelessWidget {
  final String title;
  final String subtitle;

  const _FutureSection({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: WorthItColors.surface,
        borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
        border: Border.all(color: WorthItColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: WorthItColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.info_outline, size: 16, color: WorthItColors.textMuted),
        ],
      ),
    );
  }
}
