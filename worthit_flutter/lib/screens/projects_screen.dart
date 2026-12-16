// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worthit_client/worthit_client.dart';
import '../services/project_quotation_service.dart';
import '../state/workspace_state.dart';
import '../theme/worthit_theme.dart';
import '../widgets/worthit_button.dart';
import '../widgets/worthit_empty_state.dart';
import '../widgets/worthit_status_badge.dart';

class ProjectsScreen extends StatefulWidget {
  final WorkspaceState workspace;
  final int workspaceId;
  final VoidCallback onBack;
  final VoidCallback onCreateProject;
  final void Function(int projectId) onViewProject;

  const ProjectsScreen({
    super.key,
    required this.workspace,
    required this.workspaceId,
    required this.onBack,
    required this.onCreateProject,
    required this.onViewProject,
  });

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  final ProjectService _projectService = ProjectService();
  List<ProjectRecord> _projects = [];
  bool _loading = true;
  final String _searchQuery = '';
  final String _statusFilter = 'All';
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final projects = await _projectService.listProjects(widget.workspaceId);
      if (!mounted) return;
      setState(() {
        _projects = projects;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Failed to load projects: $e';
        _loading = false;
      });
    }
  }

  List<ProjectRecord> get _filteredProjects {
    return _projects.where((p) {
      final matchesSearch = p.name.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      final matchesStatus =
          _statusFilter == 'All' || p.status == _statusFilter;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  Future<void> _archiveProject(int projectId) async {
    try {
      await _projectService.archiveProject(projectId);
      if (!mounted) return;
      _loadProjects();
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Failed to archive project: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WorthItColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(
            title: 'Projects',
            subtitle:
                'Manage project agreements and track scope for your clients.',
            onAdd: () => widget.onCreateProject(),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? _ErrorState(error: _error!, onRetry: _loadProjects)
                    : _filteredProjects.isEmpty
                        ? WorthItEmptyState(
                            title: 'No projects yet',
                            description:
                                'Create your first project to begin tracking agreements and scope changes.',
                            actionLabel: 'Create project',
                            onAction: () => widget.onCreateProject(),
                          )
                        : _ProjectTable(
                            projects: _filteredProjects,
                            onArchive: _archiveProject,
                            onEdit: (_) {},
                            onView: widget.onViewProject,
                          ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onAdd;

  const _Header({
    required this.title,
    required this.subtitle,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 640;
    return Container(
      padding: EdgeInsets.all(isCompact ? 16 : 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: WorthItTheme.serifHeadline(
                        fontSize: isCompact ? 28 : 36,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              WorthItButton(
                label: 'New project',
                onPressed: onAdd,
              ),
            ],
          ),
          const Divider(),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;

  const _ErrorState({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48, color: WorthItColors.error),
          const SizedBox(height: 16),
          Text(error, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          WorthItButton(
            label: 'Retry',
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

class _ProjectTable extends StatelessWidget {
  final List<ProjectRecord> projects;
  final void Function(int projectId) onArchive;
  final void Function(ProjectRecord project) onEdit;
  final void Function(int projectId) onView;

  const _ProjectTable({
    required this.projects,
    required this.onArchive,
    required this.onEdit,
    required this.onView,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'All projects',
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: projects.length,
              itemBuilder: (context, index) {
                final p = projects[index];
                return _ProjectRow(
                  project: p,
                  onArchive: () => onArchive(p.id!),
                  onEdit: () => onEdit(p),
                  onView: () => onView(p.id!),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectRow extends StatelessWidget {
  final ProjectRecord project;
  final VoidCallback onArchive;
  final VoidCallback onEdit;
  final VoidCallback onView;

  const _ProjectRow({
    required this.project,
    required this.onArchive,
    required this.onEdit,
    required this.onView,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: WorthItColors.surface,
        borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
        border: Border.all(color: WorthItColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  project.description ?? 'No description',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: WorthItColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Contract: ₹${project.contractValueMinor / 100}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 4),
                WorthItStatusBadge(
                  label: project.status,
                  tone: _statusTone(project.status),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                WorthItButton(
                  label: 'Edit',
                  variant: WorthItButtonVariant.ghost,
                  compact: true,
                  onPressed: onEdit,
                ),
                const SizedBox(width: 8),
                WorthItButton(
                  label: 'Archive',
                  variant: WorthItButtonVariant.ghost,
                  compact: true,
                  onPressed: onArchive,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  WorthItStatusTone _statusTone(String status) {
    switch (status.toLowerCase()) {
      case 'in progress':
        return WorthItStatusTone.positive;
      case 'on hold':
        return WorthItStatusTone.warning;
      case 'completed':
        return WorthItStatusTone.positive;
      case 'cancelled':
        return WorthItStatusTone.error;
      default:
        return WorthItStatusTone.neutral;
    }
  }
}
