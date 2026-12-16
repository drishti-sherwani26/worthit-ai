// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized visual design system for WorthIt.
///
/// Warm, editorial light-mode palette inspired by Notion, Attio, Stripe, and Linear.
abstract final class WorthItColors {
  static const Color background = Color(0xFFF8F7F4);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSubtle = Color(0xFFF3F1EC);

  static const Color textPrimary = Color(0xFF272822);
  static const Color textSecondary = Color(0xFF777970);
  static const Color textMuted = Color(0xFF9A9C93);

  static const Color primary = Color(0xFF486B57);
  static const Color primaryHover = Color(0xFF3B5948);
  static const Color sageAccent = Color(0xFFE1E9DD);

  static const Color border = Color(0xFFE5E2DC);
  static const Color borderStrong = Color(0xFFD5D1C8);

  static const Color error = Color(0xFFB4534B);
  static const Color errorBg = Color(0xFFF8ECEB);

  static const Color warning = Color(0xFFA67C32);
  static const Color warningBg = Color(0xFFF9F3E6);
}

abstract final class WorthItSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double section = 72;

  static const double radiusSm = 6;
  static const double radiusMd = 8;
  static const double radiusLg = 10;
}

abstract final class WorthItTheme {
  static TextStyle serifHeadline({
    double fontSize = 44,
    FontWeight fontWeight = FontWeight.w500,
    double height = 1.15,
    double letterSpacing = -0.6,
    Color color = WorthItColors.textPrimary,
  }) {
    return GoogleFonts.newsreader(
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  static ThemeData light() {
    final baseTextTheme = GoogleFonts.interTextTheme();
    final textTheme = baseTextTheme.copyWith(
      displaySmall: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.5,
        height: 1.2,
        color: WorthItColors.textPrimary,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.4,
        height: 1.25,
        color: WorthItColors.textPrimary,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
        height: 1.3,
        color: WorthItColors.textPrimary,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        height: 1.35,
        color: WorthItColors.textPrimary,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: WorthItColors.textPrimary,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.55,
        color: WorthItColors.textPrimary,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: WorthItColors.textPrimary,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: WorthItColors.textSecondary,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: WorthItColors.textSecondary,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: WorthItColors.background,
      colorScheme: const ColorScheme.light(
        primary: WorthItColors.primary,
        onPrimary: Colors.white,
        secondary: WorthItColors.sageAccent,
        onSecondary: WorthItColors.textPrimary,
        surface: WorthItColors.surface,
        onSurface: WorthItColors.textPrimary,
        error: WorthItColors.error,
        onError: Colors.white,
        outline: WorthItColors.border,
      ),
      textTheme: textTheme,
      dividerColor: WorthItColors.border,
      dividerTheme: const DividerThemeData(
        color: WorthItColors.border,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WorthItColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        hintStyle: GoogleFonts.inter(
          fontSize: 14,
          color: WorthItColors.textMuted,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
          borderSide: const BorderSide(color: WorthItColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
          borderSide: const BorderSide(color: WorthItColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
          borderSide: const BorderSide(
            color: WorthItColors.primary,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
          borderSide: const BorderSide(color: WorthItColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
          borderSide: const BorderSide(color: WorthItColors.error, width: 1.5),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: WorthItColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(WorthItSpacing.radiusLg),
          side: const BorderSide(color: WorthItColors.border),
        ),
      ),
    );
  }
}
