// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worthit_client/worthit_client.dart';
import '../theme/worthit_theme.dart';
import '../widgets/worthit_button.dart';
import '../widgets/worthit_text_field.dart';
import '../services/project_quotation_service.dart';

enum WorkspaceType { agency, independent }

class ProjectSummary {
  const ProjectSummary({
    required this.clientName,
    required this.projectName,
    required this.contractValue,
    required this.statusLabel,
    required this.pendingScopeChanges,
    this.isSample = false,
  });

  final String clientName;
  final String projectName;
  final double contractValue;
  final String statusLabel;
  final int pendingScopeChanges;
  final bool isSample;
}

class AttentionItem {
  const AttentionItem({
    required this.title,
    required this.subtitle,
    required this.typeLabel,
    required this.amountLabel,
    required this.isWarning,
  });

  final String title;
  final String subtitle;
  final String typeLabel;
  final String amountLabel;
  final bool isWarning;
}

class ActivityEntry {
  const ActivityEntry({
    required this.description,
    required this.timestamp,
  });

  final String description;
  final String timestamp;
}

/// Phase 01 UI state for workspace onboarding, sample preview toggle, and
/// client-side project creation before Phase 02 database persistence.
class WorkspaceState extends ChangeNotifier {
  WorkspaceType _workspaceType = WorkspaceType.agency;
  String _workspaceName = '';
  bool _isSampleDataActive = false;
  final List<ProjectSummary> _userProjects = [];
  int _workspaceId = 0;

  WorkspaceType get workspaceType => _workspaceType;
  String get workspaceName => _workspaceName.trim().isEmpty
      ? 'WorthIt Workspace'
      : _workspaceName.trim();
  String get rawWorkspaceName => _workspaceName;
  bool get isSampleDataActive => _isSampleDataActive;
  int get workspaceId => _workspaceId;

  List<ProjectSummary> get projects =>
      _isSampleDataActive ? _sampleProjects : _userProjects;

  double get contractedRevenue => projects.fold(
    0,
    (sum, p) => sum + p.contractValue,
  );

  double get awaitingApprovalRevenue => _isSampleDataActive ? 4250 : 0;

  double get approvedAdditionalRevenue => _isSampleDataActive ? 6800 : 0;

  int get activeProjectsCount => projects.length;

  List<AttentionItem> get attentionItems =>
      _isSampleDataActive ? _sampleAttentionItems : const [];

  List<ActivityEntry> get recentActivity =>
      _isSampleDataActive ? _sampleActivity : _userActivity;

  final List<ActivityEntry> _userActivity = [];

  ProjectService? _projectService;

  /// Creates a persistent workspace record and switches to it, clearing stale state.
  Future<Workspace> configureWorkspace({
    required WorkspaceType type,
    required String name,
  }) async {
    // Clear stale frontend state from any previous workspace.
    _userProjects.clear();
    _userActivity.clear();
    _isSampleDataActive = false;

    _workspaceType = type;
    _workspaceName = name.trim();

    final workspace = await WorkspaceService().createWorkspace(
      name: _workspaceName,
      type: _workspaceType == WorkspaceType.agency ? 'agency' : 'independent',
      ownerUserId: 1,
      defaultCurrency: 'INR',
    );

    _workspaceId = workspace.id!;
    _projectService = ProjectService();
    notifyListeners();
    return workspace;
  }

  /// Loads real projects from the Serverpod backend for the given workspace.
  Future<List<ProjectRecord>> loadProjects(int workspaceId) async {
    final service = _projectService ?? ProjectService();
    try {
      return await service.listProjects(workspaceId);
    } catch (e) {
      return [];
    }
  }

  /// Loads real project details by ID from the backend.
  Future<ProjectRecord?> getProject(int projectId) async {
    final service = _projectService ?? ProjectService();
    try {
      return await service.getProject(projectId);
    } catch (e) {
      return null;
    }
  }

  void toggleSampleData(bool enabled) {
    _isSampleDataActive = enabled;
    notifyListeners();
  }

  void addProject({
    required String clientName,
    required String projectName,
    required double contractValue,
  }) {
    _isSampleDataActive = false;
    _userProjects.insert(
      0,
      ProjectSummary(
        clientName: clientName.trim(),
        projectName: projectName.trim(),
        contractValue: contractValue,
        statusLabel: 'Active',
        pendingScopeChanges: 0,
      ),
    );
    _userActivity.insert(
      0,
      ActivityEntry(
        description:
            'Created project "${projectName.trim()}" for ${clientName.trim()}.',
        timestamp: 'Just now',
      ),
    );
    notifyListeners();
  }

  static const List<ProjectSummary> _sampleProjects = [
    ProjectSummary(
      clientName: 'Northstar Logistics',
      projectName: 'Customer Portal Redesign',
      contractValue: 28000,
      statusLabel: 'Needs review',
      pendingScopeChanges: 2,
      isSample: true,
    ),
    ProjectSummary(
      clientName: 'Alder & Co. Architecture',
      projectName: 'Portfolio & CMS Platform',
      contractValue: 18500,
      statusLabel: 'Active',
      pendingScopeChanges: 1,
      isSample: true,
    ),
    ProjectSummary(
      clientName: 'Brightleaf Health',
      projectName: 'Patient Onboarding Flow',
      contractValue: 22000,
      statusLabel: 'Active',
      pendingScopeChanges: 0,
      isSample: true,
    ),
    ProjectSummary(
      clientName: 'Kestrel Coffee Roasters',
      projectName: 'Wholesale Ordering Portal',
      contractValue: 14200,
      statusLabel: 'Awaiting approval',
      pendingScopeChanges: 1,
      isSample: true,
    ),
  ];

  static const List<AttentionItem> _sampleAttentionItems = [
    AttentionItem(
      title: 'Multi-warehouse inventory export requested',
      subtitle: 'Northstar Logistics · Customer Portal Redesign',
      typeLabel: 'Scope review',
      amountLabel: '+\$2,800 est.',
      isWarning: true,
    ),
    AttentionItem(
      title: 'Revised quotation #Q-104 awaiting client sign-off',
      subtitle: 'Kestrel Coffee Roasters · Wholesale Ordering Portal',
      typeLabel: 'Quotation sent',
      amountLabel: '+\$1,450',
      isWarning: false,
    ),
  ];

  static const List<ActivityEntry> _sampleActivity = [
    ActivityEntry(
      description: 'Sample quotation #Q-104 sent to Kestrel Coffee Roasters.',
      timestamp: '2 hours ago',
    ),
    ActivityEntry(
      description:
          'Potential scope change flagged on Customer Portal Redesign.',
      timestamp: 'Yesterday',
    ),
    ActivityEntry(
      description:
          'Alder & Co. Architecture approved additional CMS migration scope.',
      timestamp: '3 days ago',
    ),
  ];
}

/// Clean modal dialog for creating a project in Phase 01.
Future<void> showNewProjectDialog(
  BuildContext context,
  WorkspaceState workspace,
) async {
  final clientController = TextEditingController();
  final projectController = TextEditingController();
  final valueController = TextEditingController();
  String? errorText;

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setState) {
          void submit() {
            final client = clientController.text.trim();
            final project = projectController.text.trim();
            final rawValue = valueController.text
                .trim()
                .replaceAll(',', '')
                .replaceAll('\$', '');
            final value = double.tryParse(rawValue);

            if (client.isEmpty ||
                project.isEmpty ||
                value == null ||
                value <= 0) {
              setState(() {
                errorText =
                    'Please enter a client, project name, and valid contract value.';
              });
              return;
            }

            workspace.addProject(
              clientName: client,
              projectName: project,
              contractValue: value,
            );
            Navigator.of(dialogContext).pop();
          }

          return AlertDialog(
            title: Text(
              'New project',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            content: SizedBox(
              width: 420,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Add a contracted project to track scope changes and protect margins.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  WorthItTextField(
                    label: 'Client name',
                    controller: clientController,
                    hintText: 'e.g. Northstar Logistics',
                    autofocus: true,
                  ),
                  const SizedBox(height: 14),
                  WorthItTextField(
                    label: 'Project name',
                    controller: projectController,
                    hintText: 'e.g. Customer Portal Redesign',
                  ),
                  const SizedBox(height: 14),
                  WorthItTextField(
                    label: 'Contract value (USD)',
                    controller: valueController,
                    hintText: 'e.g. 18500',
                    keyboardType: TextInputType.number,
                    onSubmitted: (_) => submit(),
                  ),
                  if (errorText != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      errorText!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: WorthItColors.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
            actions: [
              WorthItButton(
                label: 'Cancel',
                variant: WorthItButtonVariant.ghost,
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
              WorthItButton(
                label: 'Create project',
                onPressed: submit,
              ),
            ],
          );
        },
      );
    },
  );
}
