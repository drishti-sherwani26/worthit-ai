// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/create_project_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/landing_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/project_details_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/quotations_screen.dart';
import 'screens/scope_analysis_screen.dart';
import 'state/workspace_state.dart';
import 'theme/worthit_theme.dart';
import 'widgets/worthit_button.dart';
import 'widgets/worthit_text_field.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const WorthItApp());
}

enum _AppRoute {
  landing,
  onboarding,
  dashboard,
  projects,
  createProject,
  projectDetails,
  scopeAnalysis,
  quotations,
}

class WorthItApp extends StatefulWidget {
  const WorthItApp({super.key, this.workspace});

  final WorkspaceState? workspace;

  @override
  State<WorthItApp> createState() => _WorthItAppState();
}

class _WorthItAppState extends State<WorthItApp> {
  late final WorkspaceState _workspace;
  _AppRoute _route = _AppRoute.landing;

  int? _selectedWorkspaceId;
  int? _selectedProjectId;

  @override
  void initState() {
    super.initState();
    _workspace = widget.workspace ?? WorkspaceState();
  }

  @override
  void dispose() {
    if (widget.workspace == null) {
      _workspace.dispose();
    }
    super.dispose();
  }

  Future<void> _showSignInDialog(BuildContext context) async {
    final nameController = TextEditingController(
      text: _workspace.rawWorkspaceName,
    );

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            'Enter workspace',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Phase 01 provides UI-level workspace entry. Production account authentication will be connected in a later phase.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 16),
                WorthItTextField(
                  label: 'Workspace name',
                  controller: nameController,
                  hintText: 'e.g. Alder Digital Studio',
                  autofocus: true,
                ),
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
              label: 'Open workspace',
              onPressed: () async {
                final entered = nameController.text.trim();
                await _workspace.configureWorkspace(
                  type: _workspace.workspaceType,
                  name: entered.isEmpty ? 'WorthIt Workspace' : entered,
                );
                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
                if (!mounted) return;
                setState(() => _route = _AppRoute.dashboard);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WorthIt. — Know your worth.',
      debugShowCheckedModeBanner: false,
      theme: WorthItTheme.light(),
      home: Builder(
        builder: (context) {
          switch (_route) {
            case _AppRoute.landing:
              return LandingScreen(
                onGetStarted: () =>
                    setState(() => _route = _AppRoute.onboarding),
                onSignIn: () => _showSignInDialog(context),
              );
            case _AppRoute.onboarding:
              return OnboardingScreen(
                initialType: _workspace.workspaceType,
                initialName: _workspace.rawWorkspaceName,
                onBack: () => setState(() => _route = _AppRoute.landing),
                onComplete: (type, name) async {
                  await _workspace.configureWorkspace(type: type, name: name);
                  if (!mounted) return;
                  setState(() => _route = _AppRoute.dashboard);
                },
              );
            case _AppRoute.dashboard:
              return DashboardScreen(
                workspace: _workspace,
                onReturnToLanding: () =>
                    setState(() => _route = _AppRoute.landing),
                onReopenOnboarding: () =>
                    setState(() => _route = _AppRoute.onboarding),
                onOpenProjects: (workspaceId) {
                  _selectedWorkspaceId = workspaceId;
                  setState(() => _route = _AppRoute.projects);
                },
              );
            case _AppRoute.projects:
              if (_selectedWorkspaceId == null) {
                return const Scaffold(
                  body: Center(child: Text('No workspace selected')),
                );
              }
              return ProjectsScreen(
                workspace: _workspace,
                workspaceId: _selectedWorkspaceId!,
                onBack: () => setState(() => _route = _AppRoute.dashboard),
                onCreateProject: () {
                  setState(() => _route = _AppRoute.createProject);
                },
                onViewProject: (projectId) {
                  _selectedProjectId = projectId;
                  setState(() => _route = _AppRoute.projectDetails);
                },
              );
            case _AppRoute.createProject:
              if (_selectedWorkspaceId == null) {
                return const Scaffold(
                  body: Center(child: Text('No workspace selected')),
                );
              }
              return CreateProjectScreen(
                workspace: _workspace,
                workspaceId: _selectedWorkspaceId!,
                onComplete: () {
                  setState(() => _route = _AppRoute.projects);
                },
              );
            case _AppRoute.projectDetails:
              if (_selectedProjectId == null || _selectedWorkspaceId == null) {
                return const Scaffold(
                  body: Center(child: Text('No project selected')),
                );
              }
              return ProjectDetailsScreen(
                workspace: _workspace,
                workspaceId: _selectedWorkspaceId!,
                projectId: _selectedProjectId!,
                onBack: () => setState(() => _route = _AppRoute.projects),
                onScopeAnalysis: () {
                  setState(() => _route = _AppRoute.scopeAnalysis);
                },
                onQuotations: () {
                  setState(() => _route = _AppRoute.quotations);
                },
              );
            case _AppRoute.scopeAnalysis:
              if (_selectedProjectId == null || _selectedWorkspaceId == null) {
                return const Scaffold(
                  body: Center(child: Text('No project selected')),
                );
              }
              return ScopeAnalysisScreen(
                workspace: _workspace,
                workspaceId: _selectedWorkspaceId!,
                projectId: _selectedProjectId!,
                onBack: () => setState(() => _route = _AppRoute.projectDetails),
              );
            case _AppRoute.quotations:
              if (_selectedWorkspaceId == null) {
                return const Scaffold(
                  body: Center(child: Text('No workspace selected')),
                );
              }
              return QuotationsScreen(
                workspace: _workspace,
                workspaceId: _selectedWorkspaceId!,
                onBack: () => setState(() => _route = _AppRoute.projects),
              );
          }
        },
      ),
    );
  }
}
