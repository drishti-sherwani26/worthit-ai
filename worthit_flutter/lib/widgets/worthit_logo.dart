// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../theme/worthit_theme.dart';

/// Minimal wordmark for WorthIt.
class WorthItWordmark extends StatelessWidget {
  const WorthItWordmark({
    super.key,
    this.fontSize = 20,
    this.onTap,
  });

  final double fontSize;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final wordmark = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          'WorthIt',
          style: WorthItTheme.serifHeadline(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
            height: 1.0,
            color: WorthItColors.textPrimary,
          ),
        ),
        Text(
          '.',
          style: WorthItTheme.serifHeadline(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            height: 1.0,
            color: WorthItColors.primary,
          ),
        ),
      ],
    );

    if (onTap == null) return wordmark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(WorthItSpacing.radiusSm),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: wordmark,
      ),
    );
  }
}
