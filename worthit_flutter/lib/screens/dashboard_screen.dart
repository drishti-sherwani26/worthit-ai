// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../state/workspace_state.dart';
import '../theme/worthit_theme.dart';
import '../widgets/worthit_button.dart';
import '../widgets/worthit_empty_state.dart';
import '../widgets/worthit_logo.dart';
import '../widgets/worthit_status_badge.dart';
import '../widgets/worthit_table.dart';
import '../widgets/worthit_text_field.dart';

enum DashboardSection {
  overview('Overview', Icons.grid_view_outlined),
  clients('Clients', Icons.business_outlined),
  projects('Projects', Icons.folder_outlined),
  scopeAnalysis('Scope Analysis', Icons.fact_check_outlined),
  quotations('Quotations', Icons.description_outlined),
  profitability('Profitability', Icons.show_chart_outlined),
  activity('Activity', Icons.history_outlined),
  settings('Settings', Icons.tune_outlined);

  const DashboardSection(this.label, this.icon);
  final String label;
  final IconData icon;
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.workspace,
    required this.onReturnToLanding,
    required this.onReopenOnboarding,
    this.onOpenProjects,
  });

  final WorkspaceState workspace;
  final VoidCallback onReturnToLanding;
  final VoidCallback onReopenOnboarding;
  final void Function(int workspaceId)? onOpenProjects;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardSection _activeSection = DashboardSection.overview;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  void _selectSection(DashboardSection section) {
    setState(() => _activeSection = section);
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.workspace,
      builder: (context, _) {
        final width = MediaQuery.sizeOf(context).width;
        final isDesktop = width >= 960;

        final sidebar = _SidebarContent(
          workspace: widget.workspace,
          activeSection: _activeSection,
          onSelectSection: _selectSection,
          onReturnToLanding: widget.onReturnToLanding,
          onReopenOnboarding: widget.onReopenOnboarding,
        );

        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: WorthItColors.background,
          drawer: isDesktop
              ? null
              : Drawer(
                  backgroundColor: WorthItColors.surface,
                  surfaceTintColor: Colors.transparent,
                  width: 256,
                  child: SafeArea(child: sidebar),
                ),
          body: Row(
            children: [
              if (isDesktop)
                Container(
                  width: 236,
                  decoration: const BoxDecoration(
                    color: WorthItColors.surface,
                    border: Border(
                      right: BorderSide(color: WorthItColors.border),
                    ),
                  ),
                  child: sidebar,
                ),
              Expanded(
                child: Column(
                  children: [
                    if (!isDesktop)
                      _MobileTopBar(
                        workspaceName: widget.workspace.workspaceName,
                        sectionTitle: _activeSection.label,
                        onOpenMenu: () =>
                            _scaffoldKey.currentState?.openDrawer(),
                        onNewProject: () =>
                            showNewProjectDialog(context, widget.workspace),
                      ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: isDesktop ? 36 : 18,
                          vertical: isDesktop ? 28 : 20,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1080),
                            child: _buildSectionBody(context, isDesktop),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionBody(BuildContext context, bool isDesktop) {
    switch (_activeSection) {
      case DashboardSection.overview:
        return _OverviewView(
          workspace: widget.workspace,
          isDesktop: isDesktop,
          onNavigate: _selectSection,
        );
      case DashboardSection.clients:
        return _ClientsView(workspace: widget.workspace);
      case DashboardSection.projects:
        return _ProjectsView(workspace: widget.workspace);
      case DashboardSection.scopeAnalysis:
        return _ScopeAnalysisView(workspace: widget.workspace);
      case DashboardSection.quotations:
        return _QuotationsView(workspace: widget.workspace);
      case DashboardSection.profitability:
        return _ProfitabilityView(
          workspace: widget.workspace,
          isDesktop: isDesktop,
        );
      case DashboardSection.activity:
        return _ActivityView(workspace: widget.workspace);
      case DashboardSection.settings:
        return _SettingsView(
          workspace: widget.workspace,
          onReturnToLanding: widget.onReturnToLanding,
          onReopenOnboarding: widget.onReopenOnboarding,
        );
    }
  }
}

class _MobileTopBar extends StatelessWidget {
  const _MobileTopBar({
    required this.workspaceName,
    required this.sectionTitle,
    required this.onOpenMenu,
    required this.onNewProject,
  });

  final String workspaceName;
  final String sectionTitle;
  final VoidCallback onOpenMenu;
  final VoidCallback onNewProject;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: const BoxDecoration(
        color: WorthItColors.surface,
        border: Border(bottom: BorderSide(color: WorthItColors.border)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onOpenMenu,
            icon: const Icon(Icons.menu, size: 20),
            color: WorthItColors.textPrimary,
            tooltip: 'Open navigation',
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sectionTitle,
                  style: Theme.of(context).textTheme.titleSmall,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  workspaceName,
                  style: Theme.of(context).textTheme.labelMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          WorthItButton(
            label: 'New project',
            icon: Icons.add,
            compact: true,
            onPressed: onNewProject,
          ),
        ],
      ),
    );
  }
}

class _SidebarContent extends StatelessWidget {
  const _SidebarContent({
    required this.workspace,
    required this.activeSection,
    required this.onSelectSection,
    required this.onReturnToLanding,
    required this.onReopenOnboarding,
  });

  final WorkspaceState workspace;
  final DashboardSection activeSection;
  final ValueChanged<DashboardSection> onSelectSection;
  final VoidCallback onReturnToLanding;
  final VoidCallback onReopenOnboarding;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final workspaceTypeLabel = workspace.workspaceType == WorkspaceType.agency
        ? 'Agency workspace'
        : 'Independent workspace';

    final initials = _initialsFor(workspace.workspaceName);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WorthItWordmark(
                fontSize: 20,
                onTap: () => onSelectSection(DashboardSection.overview),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: WorthItColors.background,
                  borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
                  border: Border.all(color: WorthItColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workspace.workspaceName,
                      style: textTheme.bodySmall?.copyWith(
                        color: WorthItColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      workspaceTypeLabel,
                      style: textTheme.labelMedium?.copyWith(
                        fontSize: 11,
                        color: WorthItColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            children: [
              for (final section in DashboardSection.values)
                _SidebarNavItem(
                  label: section.label,
                  icon: section.icon,
                  selected: section == activeSection,
                  onTap: () => onSelectSection(section),
                ),
            ],
          ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: WorthItColors.sageAccent,
                  borderRadius: BorderRadius.circular(WorthItSpacing.radiusSm),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: textTheme.labelMedium?.copyWith(
                    color: WorthItColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workspace.workspaceName,
                      style: textTheme.bodySmall?.copyWith(
                        color: WorthItColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Workspace owner',
                      style: textTheme.labelMedium?.copyWith(
                        fontSize: 11,
                        color: WorthItColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                icon: const Icon(
                  Icons.more_horiz,
                  size: 18,
                  color: WorthItColors.textSecondary,
                ),
                color: WorthItColors.surface,
                tooltip: 'Workspace options',
                onSelected: (value) {
                  if (value == 'onboarding') {
                    onReopenOnboarding();
                  } else if (value == 'landing') {
                    onReturnToLanding();
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'onboarding',
                    child: Text('Switch workspace setup'),
                  ),
                  PopupMenuItem(
                    value: 'landing',
                    child: Text('Back to landing page'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _initialsFor(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'W';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}

class _SidebarNavItem extends StatefulWidget {
  const _SidebarNavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_SidebarNavItem> createState() => _SidebarNavItemState();
}

class _SidebarNavItemState extends State<_SidebarNavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.selected
        ? WorthItColors.sageAccent
        : (_hovered ? WorthItColors.background : Colors.transparent);
    final fg = widget.selected
        ? WorthItColors.primary
        : (_hovered ? WorthItColors.textPrimary : WorthItColors.textSecondary);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 3),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(WorthItSpacing.radiusSm),
          ),
          child: Row(
            children: [
              Icon(widget.icon, size: 17, color: fg),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 13.5,
                    color: fg,
                    fontWeight: widget.selected
                        ? FontWeight.w600
                        : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OverviewView extends StatelessWidget {
  const _OverviewView({
    required this.workspace,
    required this.isDesktop,
    required this.onNavigate,
  });

  final WorkspaceState workspace;
  final bool isDesktop;
  final ValueChanged<DashboardSection> onNavigate;

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final projects = workspace.projects;
    final attention = workspace.attentionItems;
    final activity = workspace.recentActivity;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // A. Welcoming header
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 16,
          runSpacing: 14,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      workspace.workspaceName,
                      style: textTheme.headlineMedium,
                    ),
                    if (workspace.isSampleDataActive) ...[
                      const SizedBox(width: 10),
                      const WorthItStatusBadge(
                        label: 'Sample preview',
                        tone: WorthItStatusTone.neutral,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${_greeting()} — track contracted work, scope changes and project margins.',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                WorthItButton(
                  label: workspace.isSampleDataActive
                      ? 'Hide sample data'
                      : 'Preview sample data',
                  variant: WorthItButtonVariant.secondary,
                  compact: true,
                  onPressed: () =>
                      workspace.toggleSampleData(!workspace.isSampleDataActive),
                ),
                WorthItButton(
                  label: 'New project',
                  icon: Icons.add,
                  compact: true,
                  onPressed: () => showNewProjectDialog(context, workspace),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 22),

        // B. Compact financial overview
        _FinancialOverviewStrip(workspace: workspace, isDesktop: isDesktop),
        const SizedBox(height: 26),

        // C. Project overview table
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Project overview', style: textTheme.titleMedium),
            if (projects.isNotEmpty)
              WorthItButton(
                label: 'View all',
                variant: WorthItButtonVariant.ghost,
                compact: true,
                onPressed: () => onNavigate(DashboardSection.projects),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (projects.isEmpty)
          WorthItEmptyState(
            icon: Icons.folder_outlined,
            title: 'No projects yet',
            description:
                'Add your first contracted project to track scope changes and protect margins, or preview sample workspace data.',
            actionLabel: 'New project',
            onAction: () => showNewProjectDialog(context, workspace),
          )
        else
          _ProjectsTable(projects: projects),
        const SizedBox(height: 26),

        // D. Needs your attention & E. Recent activity
        if (isDesktop)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: _AttentionSection(items: attention),
              ),
              const SizedBox(width: 20),
              Expanded(
                flex: 2,
                child: _RecentActivitySection(entries: activity),
              ),
            ],
          )
        else ...[
          _AttentionSection(items: attention),
          const SizedBox(height: 22),
          _RecentActivitySection(entries: activity),
        ],
      ],
    );
  }
}

class _FinancialOverviewStrip extends StatelessWidget {
  const _FinancialOverviewStrip({
    required this.workspace,
    required this.isDesktop,
  });

  final WorkspaceState workspace;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final metrics = [
      (
        'Contracted revenue',
        _formatCurrency(workspace.contractedRevenue),
        workspace.isSampleDataActive ? 'Sample total' : null,
      ),
      (
        'Additional work awaiting approval',
        _formatCurrency(workspace.awaitingApprovalRevenue),
        null,
      ),
      (
        'Approved additional revenue',
        _formatCurrency(workspace.approvedAdditionalRevenue),
        null,
      ),
      (
        'Active projects',
        '${workspace.activeProjectsCount}',
        null,
      ),
    ];

    if (isDesktop) {
      return Container(
        decoration: BoxDecoration(
          color: WorthItColors.surface,
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
          border: Border.all(color: WorthItColors.border),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              for (int i = 0; i < metrics.length; i++)
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      border: i < metrics.length - 1
                          ? const Border(
                              right: BorderSide(color: WorthItColors.border),
                            )
                          : null,
                    ),
                    child: _MetricBlock(
                      label: metrics[i].$1,
                      value: metrics[i].$2,
                      note: metrics[i].$3,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: WorthItColors.surface,
        borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
        border: Border.all(color: WorthItColors.border),
      ),
      child: Column(
        children: [
          for (int i = 0; i < metrics.length; i++)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                border: i < metrics.length - 1
                    ? const Border(
                        bottom: BorderSide(color: WorthItColors.border),
                      )
                    : null,
              ),
              child: _MetricBlock(
                label: metrics[i].$1,
                value: metrics[i].$2,
                note: metrics[i].$3,
              ),
            ),
        ],
      ),
    );
  }
}

class _MetricBlock extends StatelessWidget {
  const _MetricBlock({
    required this.label,
    required this.value,
    this.note,
  });

  final String label;
  final String value;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              value,
              style: textTheme.headlineMedium?.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (note != null)
              Text(
                note!,
                style: textTheme.labelMedium?.copyWith(
                  fontSize: 11,
                  color: WorthItColors.textMuted,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _ProjectsTable extends StatelessWidget {
  const _ProjectsTable({required this.projects});

  final List<ProjectSummary> projects;

  WorthItStatusTone _toneForStatus(String status) {
    switch (status.toLowerCase()) {
      case 'needs review':
        return WorthItStatusTone.warning;
      case 'awaiting approval':
        return WorthItStatusTone.neutral;
      case 'active':
        return WorthItStatusTone.positive;
      default:
        return WorthItStatusTone.neutral;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return WorthItTable<ProjectSummary>(
      columns: const [
        WorthItTableColumn(label: 'Client', flex: 2),
        WorthItTableColumn(label: 'Project', flex: 3),
        WorthItTableColumn(label: 'Contract value', flex: 2),
        WorthItTableColumn(label: 'Project status', flex: 2),
        WorthItTableColumn(
          label: 'Pending scope changes',
          flex: 2,
          alignment: Alignment.centerRight,
        ),
      ],
      rows: projects,
      cellBuilder: (p) => [
        Text(p.clientName, style: textTheme.bodyMedium),
        Text(
          p.projectName,
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
        ),
        Text(_formatCurrency(p.contractValue), style: textTheme.bodyMedium),
        WorthItStatusBadge(
          label: p.statusLabel,
          tone: _toneForStatus(p.statusLabel),
        ),
        Text(
          p.pendingScopeChanges == 0
              ? 'None'
              : '${p.pendingScopeChanges} pending',
          style: textTheme.bodySmall?.copyWith(
            color: p.pendingScopeChanges > 0
                ? WorthItColors.warning
                : WorthItColors.textSecondary,
            fontWeight: p.pendingScopeChanges > 0
                ? FontWeight.w500
                : FontWeight.w400,
          ),
        ),
      ],
      mobileRowBuilder: (p) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  p.projectName,
                  style: textTheme.titleSmall,
                ),
              ),
              WorthItStatusBadge(
                label: p.statusLabel,
                tone: _toneForStatus(p.statusLabel),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(p.clientName, style: textTheme.bodySmall),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatCurrency(p.contractValue),
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                p.pendingScopeChanges == 0
                    ? 'No pending scope changes'
                    : '${p.pendingScopeChanges} pending scope changes',
                style: textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttentionSection extends StatelessWidget {
  const _AttentionSection({required this.items});

  final List<AttentionItem> items;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Needs your attention', style: textTheme.titleMedium),
        const SizedBox(height: 10),
        if (items.isEmpty)
          const WorthItEmptyState(
            compact: true,
            icon: Icons.check_circle_outline,
            title: 'Nothing needs your attention right now',
            description:
                'Requests requiring scope review and quotations awaiting client approval will appear here.',
          )
        else
          Container(
            decoration: BoxDecoration(
              color: WorthItColors.surface,
              borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
              border: Border.all(color: WorthItColors.border),
            ),
            child: Column(
              children: [
                for (int i = 0; i < items.length; i++)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      border: i < items.length - 1
                          ? const Border(
                              bottom: BorderSide(color: WorthItColors.border),
                            )
                          : null,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                items[i].title,
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                items[i].subtitle,
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            WorthItStatusBadge(
                              label: items[i].typeLabel,
                              tone: items[i].isWarning
                                  ? WorthItStatusTone.warning
                                  : WorthItStatusTone.neutral,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              items[i].amountLabel,
                              style: textTheme.labelMedium?.copyWith(
                                color: WorthItColors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _RecentActivitySection extends StatelessWidget {
  const _RecentActivitySection({required this.entries});

  final List<ActivityEntry> entries;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Recent activity', style: textTheme.titleMedium),
        const SizedBox(height: 10),
        if (entries.isEmpty)
          const WorthItEmptyState(
            compact: true,
            icon: Icons.history_outlined,
            title: 'No recent activity',
            description:
                'Project updates, scope reviews and quotation milestones will appear here.',
          )
        else
          Container(
            decoration: BoxDecoration(
              color: WorthItColors.surface,
              borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
              border: Border.all(color: WorthItColors.border),
            ),
            child: Column(
              children: [
                for (int i = 0; i < entries.length; i++)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      border: i < entries.length - 1
                          ? const Border(
                              bottom: BorderSide(color: WorthItColors.border),
                            )
                          : null,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entries[i].description,
                          style: textTheme.bodySmall?.copyWith(
                            color: WorthItColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          entries[i].timestamp,
                          style: textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ClientsView extends StatelessWidget {
  const _ClientsView({required this.workspace});

  final WorkspaceState workspace;

  @override
  Widget build(BuildContext context) {
    final projects = workspace.projects;
    final Map<String, ({int count, double total, int pending})> grouped = {};
    for (final p in projects) {
      final prev = grouped[p.clientName];
      grouped[p.clientName] = (
        count: (prev?.count ?? 0) + 1,
        total: (prev?.total ?? 0) + p.contractValue,
        pending: (prev?.pending ?? 0) + p.pendingScopeChanges,
      );
    }
    final clientEntries = grouped.entries.toList();
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(
          title: 'Clients',
          subtitle: 'Client accounts and contracted engagements.',
          isSample: workspace.isSampleDataActive,
          actionLabel: 'New project',
          onAction: () => showNewProjectDialog(context, workspace),
        ),
        const SizedBox(height: 20),
        if (clientEntries.isEmpty)
          WorthItEmptyState(
            icon: Icons.business_outlined,
            title: 'No clients yet',
            description:
                'Clients are added automatically when you create a project, or you can preview sample data from Overview.',
            actionLabel: 'New project',
            onAction: () => showNewProjectDialog(context, workspace),
          )
        else
          WorthItTable<
            MapEntry<String, ({int count, double total, int pending})>
          >(
            columns: const [
              WorthItTableColumn(label: 'Client', flex: 3),
              WorthItTableColumn(label: 'Active projects', flex: 2),
              WorthItTableColumn(label: 'Contracted total', flex: 2),
              WorthItTableColumn(
                label: 'Pending scope',
                flex: 2,
                alignment: Alignment.centerRight,
              ),
            ],
            rows: clientEntries,
            cellBuilder: (entry) => [
              Text(
                entry.key,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text('${entry.value.count}', style: textTheme.bodyMedium),
              Text(
                _formatCurrency(entry.value.total),
                style: textTheme.bodyMedium,
              ),
              Text(
                entry.value.pending == 0
                    ? 'None'
                    : '${entry.value.pending} pending',
                style: textTheme.bodySmall,
              ),
            ],
            mobileRowBuilder: (entry) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.key, style: textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(
                  '${entry.value.count} project(s) · ${_formatCurrency(entry.value.total)}',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ProjectsView extends StatelessWidget {
  const _ProjectsView({required this.workspace});

  final WorkspaceState workspace;

  @override
  Widget build(BuildContext context) {
    final projects = workspace.projects;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(
          title: 'Projects',
          subtitle:
              'Manage active engagements, contract values and scope status.',
          isSample: workspace.isSampleDataActive,
          actionLabel: 'New project',
          onAction: () => showNewProjectDialog(context, workspace),
        ),
        const SizedBox(height: 20),
        if (projects.isEmpty)
          WorthItEmptyState(
            icon: Icons.folder_outlined,
            title: 'No projects yet',
            description:
                'Create your first project to begin tracking agreed deliverables and out-of-scope requests.',
            actionLabel: 'New project',
            onAction: () => showNewProjectDialog(context, workspace),
          )
        else
          _ProjectsTable(projects: projects),
      ],
    );
  }
}

class _ScopeAnalysisView extends StatelessWidget {
  const _ScopeAnalysisView({required this.workspace});

  final WorkspaceState workspace;

  @override
  Widget build(BuildContext context) {
    final items = workspace.attentionItems
        .where((item) => item.isWarning)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(
          title: 'Scope Analysis',
          subtitle:
              'Compare new client requests against signed project agreements.',
          isSample: workspace.isSampleDataActive,
        ),
        const SizedBox(height: 20),
        if (items.isEmpty)
          WorthItEmptyState(
            icon: Icons.fact_check_outlined,
            title: 'No scope requests analyzed yet',
            description:
                'When a client requests additional work, WorthIt compares it against the project scope and flags potential changes here.',
            actionLabel: workspace.isSampleDataActive
                ? null
                : 'Preview sample data',
            onAction: workspace.isSampleDataActive
                ? null
                : () => workspace.toggleSampleData(true),
          )
        else
          _AttentionSection(items: items),
      ],
    );
  }
}

class _QuotationsView extends StatelessWidget {
  const _QuotationsView({required this.workspace});

  final WorkspaceState workspace;

  @override
  Widget build(BuildContext context) {
    final items = workspace.attentionItems
        .where((item) => !item.isWarning)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(
          title: 'Quotations',
          subtitle:
              'Review editable scope revisions and track client approvals.',
          isSample: workspace.isSampleDataActive,
        ),
        const SizedBox(height: 20),
        if (items.isEmpty)
          WorthItEmptyState(
            icon: Icons.description_outlined,
            title: 'No quotations drafted yet',
            description:
                'Revised quotations prepared from flagged scope changes will appear here for review before sending to clients.',
            actionLabel: workspace.isSampleDataActive
                ? null
                : 'Preview sample data',
            onAction: workspace.isSampleDataActive
                ? null
                : () => workspace.toggleSampleData(true),
          )
        else
          _AttentionSection(items: items),
      ],
    );
  }
}

class _ProfitabilityView extends StatelessWidget {
  const _ProfitabilityView({
    required this.workspace,
    required this.isDesktop,
  });

  final WorkspaceState workspace;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final projects = workspace.projects;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(
          title: 'Profitability',
          subtitle:
              'Monitor contracted revenue alongside protected additional scope.',
          isSample: workspace.isSampleDataActive,
        ),
        const SizedBox(height: 20),
        _FinancialOverviewStrip(workspace: workspace, isDesktop: isDesktop),
        const SizedBox(height: 20),
        if (projects.isEmpty)
          WorthItEmptyState(
            icon: Icons.show_chart_outlined,
            title: 'No profitability data yet',
            description:
                'Add a project to start tracking contracted revenue versus approved additional scope.',
            actionLabel: 'New project',
            onAction: () => showNewProjectDialog(context, workspace),
          )
        else
          _ProjectsTable(projects: projects),
      ],
    );
  }
}

class _ActivityView extends StatelessWidget {
  const _ActivityView({required this.workspace});

  final WorkspaceState workspace;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(
          title: 'Activity',
          subtitle: 'Chronological record of workspace updates and approvals.',
          isSample: workspace.isSampleDataActive,
        ),
        const SizedBox(height: 20),
        _RecentActivitySection(entries: workspace.recentActivity),
      ],
    );
  }
}

class _SettingsView extends StatefulWidget {
  const _SettingsView({
    required this.workspace,
    required this.onReturnToLanding,
    required this.onReopenOnboarding,
  });

  final WorkspaceState workspace;
  final VoidCallback onReturnToLanding;
  final VoidCallback onReopenOnboarding;

  @override
  State<_SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<_SettingsView> {
  late final TextEditingController _nameController;
  late WorkspaceType _selectedType;
  String? _savedMessage;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.workspace.workspaceName,
    );
    _selectedType = widget.workspace.workspaceType;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final trimmed = _nameController.text.trim();
    if (trimmed.isEmpty) return;
    await widget.workspace.configureWorkspace(
      type: _selectedType,
      name: trimmed,
    );
    if (!mounted) return;
    setState(() => _savedMessage = 'Workspace settings updated.');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(
          title: 'Settings',
          subtitle:
              'Configure your workspace identity and preview preferences.',
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: WorthItColors.surface,
              borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
              border: Border.all(color: WorthItColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WorthItTextField(
                  label: 'Workspace name',
                  controller: _nameController,
                  hintText: 'e.g. Alder Digital Studio',
                  onChanged: (_) {
                    if (_savedMessage != null) {
                      setState(() => _savedMessage = null);
                    }
                  },
                ),
                const SizedBox(height: 18),
                Text(
                  'Workspace type',
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: WorthItColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    WorthItButton(
                      label: 'Agency or team',
                      compact: true,
                      variant: _selectedType == WorkspaceType.agency
                          ? WorthItButtonVariant.primary
                          : WorthItButtonVariant.secondary,
                      onPressed: () => setState(() {
                        _selectedType = WorkspaceType.agency;
                        _savedMessage = null;
                      }),
                    ),
                    WorthItButton(
                      label: 'Independent professional',
                      compact: true,
                      variant: _selectedType == WorkspaceType.independent
                          ? WorthItButtonVariant.primary
                          : WorthItButtonVariant.secondary,
                      onPressed: () => setState(() {
                        _selectedType = WorkspaceType.independent;
                        _savedMessage = null;
                      }),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sample workspace preview',
                            style: textTheme.titleSmall,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Display clearly labeled demonstration projects, scope flags and quotations.',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: widget.workspace.isSampleDataActive,
                      activeThumbColor: WorthItColors.primary,
                      onChanged: widget.workspace.toggleSampleData,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    WorthItButton(
                      label: 'Save changes',
                      compact: true,
                      onPressed: _save,
                    ),
                    if (_savedMessage != null) ...[
                      const SizedBox(width: 14),
                      Text(
                        _savedMessage!,
                        style: textTheme.bodySmall?.copyWith(
                          color: WorthItColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: WorthItColors.surface,
              borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
              border: Border.all(color: WorthItColors.border),
            ),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Navigation', style: textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      'Revisit workspace setup or return to the public landing page.',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    WorthItButton(
                      label: 'Workspace setup',
                      variant: WorthItButtonVariant.secondary,
                      compact: true,
                      onPressed: widget.onReopenOnboarding,
                    ),
                    WorthItButton(
                      label: 'Landing page',
                      variant: WorthItButtonVariant.ghost,
                      compact: true,
                      onPressed: widget.onReturnToLanding,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    this.isSample = false,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String subtitle;
  final bool isSample;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 16,
      runSpacing: 12,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: textTheme.headlineMedium),
                if (isSample) ...[
                  const SizedBox(width: 10),
                  const WorthItStatusBadge(
                    label: 'Sample preview',
                    tone: WorthItStatusTone.neutral,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: textTheme.bodySmall),
          ],
        ),
        if (actionLabel != null && onAction != null)
          WorthItButton(
            label: actionLabel!,
            icon: Icons.add,
            compact: true,
            onPressed: onAction,
          ),
      ],
    );
  }
}

String _formatCurrency(double amount) {
  final rounded = amount.round();
  final digits = rounded.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return '\$$buffer';
}
