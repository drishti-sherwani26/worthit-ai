// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../state/workspace_state.dart';
import '../theme/worthit_theme.dart';
import '../widgets/worthit_button.dart';
import '../widgets/worthit_logo.dart';
import '../widgets/worthit_text_field.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.initialType,
    required this.initialName,
    required this.onBack,
    required this.onComplete,
  });

  final WorkspaceType initialType;
  final String initialName;
  final VoidCallback onBack;
  final void Function(WorkspaceType type, String workspaceName) onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late WorkspaceType _selectedType;
  late final TextEditingController _nameController;
  String? _nameError;

  @override
  void initState() {
    super.initState();
    _selectedType = widget.initialType;
    _nameController = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    final trimmed = _nameController.text.trim();
    if (trimmed.isEmpty) {
      setState(() {
        _nameError = 'Please enter a workspace name to continue.';
      });
      return;
    }
    widget.onComplete(_selectedType, trimmed);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isCompact = MediaQuery.sizeOf(context).width < 640;

    return Scaffold(
      backgroundColor: WorthItColors.background,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 16 : 28,
              vertical: 14,
            ),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: WorthItColors.border)),
            ),
            child: Row(
              children: [
                WorthItWordmark(
                  fontSize: 20,
                  onTap: widget.onBack,
                ),
                const Spacer(),
                WorthItButton(
                  label: 'Back',
                  variant: WorthItButtonVariant.ghost,
                  compact: true,
                  icon: Icons.arrow_back,
                  onPressed: widget.onBack,
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: isCompact ? 16 : 24,
                  vertical: 32,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 540),
                  child: Container(
                    padding: EdgeInsets.all(isCompact ? 22 : 32),
                    decoration: BoxDecoration(
                      color: WorthItColors.surface,
                      borderRadius: BorderRadius.circular(
                        WorthItSpacing.radiusLg,
                      ),
                      border: Border.all(color: WorthItColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Workspace setup',
                          style: textTheme.labelMedium?.copyWith(
                            color: WorthItColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'How do you work?',
                          style: WorthItTheme.serifHeadline(
                            fontSize: isCompact ? 28 : 32,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Choose the setup that best matches your business. You can adjust this later in Settings.',
                          style: textTheme.bodySmall,
                        ),
                        const SizedBox(height: 22),
                        _WorkspaceOptionTile(
                          title: 'Agency or team',
                          description:
                              'Manage multiple clients, projects and quotations from one workspace.',
                          icon: Icons.groups_outlined,
                          selected: _selectedType == WorkspaceType.agency,
                          onTap: () => setState(
                            () => _selectedType = WorkspaceType.agency,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _WorkspaceOptionTile(
                          title: 'Independent professional',
                          description:
                              'Manage your projects, client requests and additional revenue.',
                          icon: Icons.person_outline,
                          selected: _selectedType == WorkspaceType.independent,
                          onTap: () => setState(
                            () => _selectedType = WorkspaceType.independent,
                          ),
                        ),
                        const SizedBox(height: 22),
                        WorthItTextField(
                          label: 'Workspace name',
                          controller: _nameController,
                          hintText: _selectedType == WorkspaceType.agency
                              ? 'e.g. Alder Digital Studio'
                              : 'e.g. Jordan Lee Consulting',
                          errorText: _nameError,
                          onChanged: (_) {
                            if (_nameError != null) {
                              setState(() => _nameError = null);
                            }
                          },
                          onSubmitted: (_) => _submit(),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                'Initial workspace preview — account sign-in arrives in a later phase.',
                                style: textTheme.labelMedium?.copyWith(
                                  color: WorthItColors.textMuted,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            WorthItButton(
                              label: 'Continue',
                              onPressed: _submit,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkspaceOptionTile extends StatefulWidget {
  const _WorkspaceOptionTile({
    required this.title,
    required this.description,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String description;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_WorkspaceOptionTile> createState() => _WorkspaceOptionTileState();
}

class _WorkspaceOptionTileState extends State<_WorkspaceOptionTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final borderColor = widget.selected
        ? WorthItColors.primary
        : (_hovered ? WorthItColors.borderStrong : WorthItColors.border);
    final bgColor = widget.selected
        ? WorthItColors.sageAccent.withValues(alpha: 0.45)
        : WorthItColors.surface;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
            border: Border.all(
              color: borderColor,
              width: widget.selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: widget.selected
                      ? WorthItColors.primary
                      : WorthItColors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(WorthItSpacing.radiusSm),
                ),
                child: Icon(
                  widget.icon,
                  size: 18,
                  color: widget.selected
                      ? Colors.white
                      : WorthItColors.textSecondary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.title, style: textTheme.titleSmall),
                    const SizedBox(height: 4),
                    Text(widget.description, style: textTheme.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                widget.selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                size: 18,
                color: widget.selected
                    ? WorthItColors.primary
                    : WorthItColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
