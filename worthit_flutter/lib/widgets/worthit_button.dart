// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../theme/worthit_theme.dart';

enum WorthItButtonVariant { primary, secondary, ghost }

/// Reusable button component with restrained hover and focus states.
class WorthItButton extends StatefulWidget {
  const WorthItButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = WorthItButtonVariant.primary,
    this.icon,
    this.compact = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final WorthItButtonVariant variant;
  final IconData? icon;
  final bool compact;
  final bool expand;

  @override
  State<WorthItButton> createState() => _WorthItButtonState();
}

class _WorthItButtonState extends State<WorthItButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null;
    final horizontalPadding = widget.compact ? 14.0 : 18.0;
    final verticalPadding = widget.compact ? 9.0 : 12.0;

    Color backgroundColor;
    Color foregroundColor;
    BorderSide borderSide;

    switch (widget.variant) {
      case WorthItButtonVariant.primary:
        backgroundColor = isDisabled
            ? WorthItColors.borderStrong
            : (_hovered ? WorthItColors.primaryHover : WorthItColors.primary);
        foregroundColor = Colors.white;
        borderSide = BorderSide.none;
      case WorthItButtonVariant.secondary:
        backgroundColor = _hovered
            ? WorthItColors.surfaceSubtle
            : WorthItColors.surface;
        foregroundColor = isDisabled
            ? WorthItColors.textMuted
            : WorthItColors.textPrimary;
        borderSide = BorderSide(
          color: _hovered ? WorthItColors.borderStrong : WorthItColors.border,
        );
      case WorthItButtonVariant.ghost:
        backgroundColor = _hovered
            ? WorthItColors.surfaceSubtle
            : Colors.transparent;
        foregroundColor = isDisabled
            ? WorthItColors.textMuted
            : WorthItColors.textPrimary;
        borderSide = BorderSide.none;
    }

    final child = Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          Icon(
            widget.icon,
            size: widget.compact ? 15 : 16,
            color: foregroundColor,
          ),
          const SizedBox(width: 8),
        ],
        Text(
          widget.label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: widget.compact ? 13 : 14,
            fontWeight: FontWeight.w500,
            color: foregroundColor,
          ),
        ),
      ],
    );

    return MouseRegion(
      cursor: isDisabled ? SystemMouseCursors.basic : SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Material(
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
          side: borderSide,
        ),
        child: InkWell(
          onTap: widget.onPressed,
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
