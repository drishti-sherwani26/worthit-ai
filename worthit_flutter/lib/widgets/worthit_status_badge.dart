// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../theme/worthit_theme.dart';

enum WorthItStatusTone { positive, warning, error, neutral }

/// Subtle status indicator with restrained tint and border.
class WorthItStatusBadge extends StatelessWidget {
  const WorthItStatusBadge({
    super.key,
    required this.label,
    this.tone = WorthItStatusTone.neutral,
  });

  final String label;
  final WorthItStatusTone tone;

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    Color dot;

    switch (tone) {
      case WorthItStatusTone.positive:
        bg = WorthItColors.sageAccent;
        fg = WorthItColors.primary;
        dot = WorthItColors.primary;
      case WorthItStatusTone.warning:
        bg = WorthItColors.warningBg;
        fg = WorthItColors.warning;
        dot = WorthItColors.warning;
      case WorthItStatusTone.error:
        bg = WorthItColors.errorBg;
        fg = WorthItColors.error;
        dot = WorthItColors.error;
      case WorthItStatusTone.neutral:
        bg = WorthItColors.surfaceSubtle;
        fg = WorthItColors.textSecondary;
        dot = WorthItColors.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(WorthItSpacing.radiusSm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: dot,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
