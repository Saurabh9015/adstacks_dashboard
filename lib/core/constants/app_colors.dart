import 'package:flutter/material.dart';

class AppColors {
  // Backgrounds
  static const Color scaffoldBg = Color(0xFFF1F4FA);
  static const Color sidebarBg = Colors.white;
  static const Color cardBg = Colors.white;
  static const Color darkCardBg = Color(0xFF1B254B);

  // Brand Colors
  static const Color primary = Color(0xFF707EAE);
  static const Color accentPurple = Color(0xFF4318FF);
  static const Color sidebarActive = Color(0xFF4318FF);

  // Gradients
  static const LinearGradient bannerGradient = LinearGradient(
    colors: [Color(0xFF6E48AA), Color(0xFF9D50BB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text Colors
  static const Color textPrimary = Color(0xFF2B3674);
  static const Color textSecondary = Color(0xFFA3AED0);
  static const Color textWhite = Colors.white;

  // Status
  static const Color success = Color(0xFF05CD99);
  static const Color error = Color(0xFFEE5D50);
}