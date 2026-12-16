// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../theme/worthit_theme.dart';
import 'worthit_button.dart';

/// Calm editorial empty state for new workspaces and unpopulated views.
class WorthItEmptyState extends StatelessWidget {
  const WorthItEmptyState({
    super.key,
    required this.title,
    required this.description,
    this.icon,
    this.actionLabel,
    this.onAction,
    this.compact = false,
  });

  final String title;
  final String description;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: WorthItSpacing.lg,
        vertical: compact ? WorthItSpacing.lg : WorthItSpacing.xl,
      ),
      decoration: BoxDecoration(
        color: WorthItColors.surface,
        borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
        border: Border.all(color: WorthItColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: WorthItColors.surfaceSubtle,
                borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
              ),
              child: Icon(
                icon,
                size: 18,
                color: WorthItColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
          ],
          Text(
            title,
            textAlign: TextAlign.center,
            style: textTheme.titleSmall,
          ),
          const SizedBox(height: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: textTheme.bodySmall,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 16),
            WorthItButton(
              label: actionLabel!,
              onPressed: onAction,
              variant: WorthItButtonVariant.secondary,
              compact: true,
            ),
          ],
        ],
      ),
    );
  }
}
