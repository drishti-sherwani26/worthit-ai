// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../services/project_quotation_service.dart';
import '../state/workspace_state.dart';
import '../theme/worthit_theme.dart';
import '../widgets/worthit_button.dart';
import '../widgets/worthit_text_field.dart';

class CreateProjectScreen extends StatefulWidget {
  final WorkspaceState workspace;
  final int workspaceId;
  final VoidCallback onComplete;

  const CreateProjectScreen({
    super.key,
    required this.workspace,
    required this.workspaceId,
    required this.onComplete,
  });

  @override
  State<CreateProjectScreen> createState() => _CreateProjectScreenState();
}

class _CreateProjectScreenState extends State<CreateProjectScreen> {
  int _step = 0;
  bool _loading = false;
  String? _error;

  // Step 1: Client & project details
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  int _selectedClientId = 0;

  // Step 2: Budget, rate, costs, timeline
  final _contractValueController = TextEditingController();
  final _estimatedCostController = TextEditingController();
  final _hourlyRateController = TextEditingController();
  final _estimatedHoursController = TextEditingController();

  // Step 3: Scope agreement
  final _objectivesController = TextEditingController();
  final _deliverablesController = TextEditingController();
  final _includedFeaturesController = TextEditingController();
  final _excludedFeaturesController = TextEditingController();
  final _paymentTermsController = TextEditingController();
  final _budgetController = TextEditingController();
  final _additionalRateController = TextEditingController();
  final _notesController = TextEditingController();
  int _includedRevisions = 2;

  final _projectService = ProjectService();
  final _agreementService = ScopeAgreementService();

  bool get _isLastStep => _step == 2;

  Future<void> _nextStep() async {
    if (_step == 0) {
      if (_nameController.text.isEmpty) {
        setState(() => _error = 'Please enter a project name.');
        return;
      }
    } else if (_step == 1) {
      if (int.tryParse(_contractValueController.text) == null ||
          int.tryParse(_estimatedCostController.text) == null) {
        setState(() => _error = 'Please enter valid contract value and cost.');
        return;
      }
    } else {
      return;
    }
    setState(() {
      _step++;
      _error = null;
    });
  }

  Future<void> _previousStep() {
    setState(() {
      _step--;
      _error = null;
    });
    return Future.value();
  }

  Future<void> _saveProject() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final contractValue = int.tryParse(_contractValueController.text) ?? 0;
      final estimatedCost = int.tryParse(_estimatedCostController.text) ?? 0;
      final hourlyRate = int.tryParse(_hourlyRateController.text) ?? 0;
      final estimatedHours =
          double.tryParse(_estimatedHoursController.text) ?? 0;

      final project = await _projectService.createProject(
        workspaceId: widget.workspaceId,
        clientId: _selectedClientId,
        name: _nameController.text.trim(),
        description: _descController.text.trim(),
        contractValueMinor: contractValue,
        estimatedCostMinor: estimatedCost,
        hourlyRateMinor: hourlyRate,
        estimatedHours: estimatedHours,
        startDate: DateTime.now(),
        deadline: DateTime.now().add(const Duration(days: 30)),
        status: 'Draft',
        currency: 'INR',
      );

      // Create scope agreement
      await _agreementService.createScopeAgreement(
        workspaceId: widget.workspaceId,
        projectId: project.id!,
        objectives: _objectivesController.text.trim(),
        deliverables: _deliverablesController.text.trim(),
        includedFeatures: _includedFeaturesController.text.trim(),
        excludedFeatures: _excludedFeaturesController.text.trim(),
        includedRevisions: _includedRevisions,
        paymentTerms: _paymentTermsController.text.trim(),
        budgetMinor: contractValue,
        deadline: DateTime.now().add(const Duration(days: 30)),
        additionalRateMinor: int.tryParse(_additionalRateController.text) ?? 0,
        notes: _notesController.text.trim(),
      );

      if (!mounted) return;
      widget.onComplete();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Failed to save project: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WorthItColors.background,
      appBar: AppBar(
        title: Text('Create Project'),
        backgroundColor: WorthItColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress indicator
            Row(
              children: [
                _StepIndicator(
                  label: 'Details',
                  active: _step == 0,
                  completed: _step > 0,
                  currentStep: _step,
                ),
                const SizedBox(width: 8),
                Container(width: 30, height: 2, color: WorthItColors.border),
                const SizedBox(width: 8),
                _StepIndicator(
                  label: 'Budget',
                  active: _step == 1,
                  completed: _step > 1,
                  currentStep: _step,
                ),
                const SizedBox(width: 8),
                Container(width: 30, height: 2, color: WorthItColors.border),
                const SizedBox(width: 8),
                _StepIndicator(
                  label: 'Scope',
                  active: _step == 2,
                  completed: _step > 2,
                  currentStep: _step,
                ),
              ],
            ),
            const SizedBox(height: 32),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : IndexedStack(
                      index: _step,
                      children: [
                        _step1Details(),
                        _step2Budget(),
                        _step3Scope(),
                      ],
                    ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                if (_step > 0)
                  WorthItButton(
                    label: 'Back',
                    variant: WorthItButtonVariant.ghost,
                    onPressed: _previousStep,
                  ),
                const Spacer(),
                WorthItButton(
                  label: _isLastStep ? 'Save project & agreement' : 'Next',
                  onPressed: _isLastStep ? _saveProject : _nextStep,
                ),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: WorthItColors.error, fontSize: 13),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _step1Details() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Project details',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Project name',
          controller: _nameController,
          autofocus: true,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Description',
          controller: _descController,
          maxLines: 3,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Client ID',
          controller: TextEditingController(text: _selectedClientId.toString()),
          keyboardType: TextInputType.number,
          onChanged: (v) {
            _selectedClientId = int.tryParse(v) ?? 0;
          },
        ),
      ],
    );
  }

  Widget _step2Budget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Budget & timeline',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Contract value (minor units)',
          controller: _contractValueController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Estimated internal cost (minor units)',
          controller: _estimatedCostController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Hourly billing rate (minor units)',
          controller: _hourlyRateController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Estimated working hours',
          controller: _estimatedHoursController,
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }

  Widget _step3Scope() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Original scope agreement',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          'Enter the project scope manually. This becomes the baseline for AI scope detection.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Project objectives',
          controller: _objectivesController,
          maxLines: 3,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Agreed deliverables',
          controller: _deliverablesController,
          maxLines: 3,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Included features',
          controller: _includedFeaturesController,
          maxLines: 2,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Excluded features',
          controller: _excludedFeaturesController,
          maxLines: 2,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Included revisions',
          controller: TextEditingController(
            text: _includedRevisions.toString(),
          ),
          keyboardType: TextInputType.number,
          onChanged: (v) => _includedRevisions = int.tryParse(v) ?? 2,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Payment terms',
          controller: _paymentTermsController,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Original budget (minor units)',
          controller: _budgetController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Additional work billing rate (minor units)',
          controller: _additionalRateController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        WorthItTextField(
          label: 'Notes',
          controller: _notesController,
          maxLines: 2,
        ),
      ],
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final String label;
  final bool active;
  final bool completed;
  final int currentStep;

  const _StepIndicator({
    required this.label,
    required this.active,
    required this.completed,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: completed
                ? WorthItColors.primary
                : (active
                      ? WorthItColors.primary
                      : WorthItColors.surfaceSubtle),
            shape: BoxShape.circle,
            border: Border.all(
              color: active ? WorthItColors.primary : WorthItColors.border,
            ),
          ),
          child: Center(
            child: Text(
              completed
                  ? '✓'
                  : active
                  ? currentStep.toString()
                  : '',
              style: TextStyle(
                color: completed || active
                    ? Colors.white
                    : WorthItColors.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            color: active ? WorthItColors.primary : WorthItColors.textMuted,
            fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
