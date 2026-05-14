import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ─── Brand Colors ───────────────────────────────────────────
  static const Color primary = Color(0xFFF83758);
  static const Color primaryLight = Color(0xFFFD6E87);
  static const Color primaryDark = Color(0xFFEB3030);
  static final Color primaryWithOpacity10 = primary.withValues(alpha: 0.10);
  static final Color primaryWithOpacity15 = primary.withValues(alpha: 0.15);
  static final Color primaryWithOpacity20 = primary.withValues(alpha: 0.20);

  // ─── Neutral Colors ────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  // ─── Text Colors ───────────────────────────────────────────
  static const Color textPrimary = Color(0xFF232327);
  static const Color textSecondary = Color(0xFFA8A8A9);
  static const Color grayStart = Color(0xFFA4A9B3);
  static const Color grayprev = Color(0xFFC4C4C4);
  static const Color yellowStar = Color(0xFFEEDB31);
  static const Color textHint = Color(0xFFBBBBBB);
  static const Color textDark = Color(0xFF21003D);

  // ─── Background Colors ─────────────────────────────────────
  static const Color scaffoldLight = Color(0xFFFFFFFF);
  static const Color scaffoldDark = Color(0xFF121212);

  // ─── Status Colors ─────────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);

  // ─── Onboarding ────────────────────────────────────────────
  static const Color dotActive = Color(0xFF17223B);
  static final Color dotInactive = dotActive.withValues(alpha: 0.2);
}
