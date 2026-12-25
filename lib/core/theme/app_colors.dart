import 'package:flutter/material.dart';

/// Momentum / StartNow design tokens extracted directly from Stitch:
/// "Kinetic Silence & Terra Sanctuary"
/// Built around warm basalt, glowing embers, and tactile intentionality.
class AppColors {
  AppColors._();

  // ─── Brand Colors (Stitch) ───────────────────────────────
  /// Ember Spark (#F97316): Reserved exclusively for activation moments
  static const Color primary = Color(0xFFF97316);
  static const Color primaryLight = Color(0xFFFFB690);
  static const Color primaryDark = Color(0xFF9D4300);

  /// Terra Sage (#4A7C59): Sanctuary and organic calming accents
  static const Color sage = Color(0xFF4A7C59);
  static const Color sageLight = Color(0xFFC8E8D0);

  /// Warm Filament (#FED7AA / #E6C095): Muted glowing peach for active indicators
  static const Color secondary = Color(0xFFFED7AA);
  static const Color secondaryDark = Color(0xFFE6C095);

  /// Cooled Ash (#78716C): Balanced stone gray for helper text
  static const Color tertiary = Color(0xFF78716C);
  static const Color textTertiaryDark = Color(0xFF78716C);

  // ─── Semantic Tiers (Dark-first Basalt) ────────────────────
  /// Deep Void (#0C0A09): Absolute backdrop canvas
  static const Color background = Color(0xFF0C0A09);
  static const Color backgroundDark = Color(0xFF0C0A09);
  static const Color backgroundLight = Color(0xFFF9F8F6);

  /// Warm Basalt (#161311 / #1C1917): Focal containers
  static const Color surface = Color(0xFF161311);
  static const Color surfaceDark = Color(0xFF161311);
  static const Color surfaceContainer = Color(0xFF221F1D);
  static const Color surfaceContainerLow = Color(0xFF1E1B19);
  static const Color surfaceContainerHigh = Color(0xFF2D2927);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceElevated = Color(0xFF1C1917);
  static const Color surfaceCard = Color(0xFF221F1D);

  // ─── Text Tiers ──────────────────────────────────────────
  /// Pristine off-white (#FAFAF9 / #E9E1DD)
  static const Color textPrimary = Color(0xFFFAFAF9);
  static const Color textPrimaryDark = Color(0xFFFAFAF9);
  static const Color textPrimaryLight = Color(0xFF1E2420);

  /// Neutral mid-tone (#A8A29E)
  static const Color textSecondary = Color(0xFFA8A29E);
  static const Color textSecondaryDark = Color(0xFFA8A29E);
  static const Color textSecondaryLight = Color(0xFF6B6358);

  /// Subdued disabled text (#5A5A6E)
  static const Color textDisabled = Color(0xFF5A5A6E);
  static const Color disabled = Color(0xFF2E2C33);
  static const Color disabledText = Color(0xFF5A5A6E);

  // ─── Borders & Outlines ──────────────────────────────────
  static const Color border = Color(0x1FFFFFFF);
  static const Color borderFocal = Color(0x3DF97316);
  static const Color outline = Color(0xFF584237);

  // ─── Status ──────────────────────────────────────────────
  static const Color success = Color(0xFF4ADE80);
  static const Color successSoft = Color(0xFF1A3A2A);
  static const Color stuck = Color(0xFFFF6B8A);
  static const Color stuckSoft = Color(0xFF3A1A24);
  static const Color fire = Color(0xFFF97316);

  // ─── Radiance & Gradients ────────────────────────────────
  static const BoxShadow emberGlow = BoxShadow(
    color: Color(0x40F97316),
    blurRadius: 28,
    offset: Offset(0, 8),
  );

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFFFF944D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
