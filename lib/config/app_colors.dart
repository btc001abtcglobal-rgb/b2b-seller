import 'package:flutter/material.dart';

class AppColors {
  // 1:1 Reference Palette (Vibrant Institutional Modern)
  static const Color primary = Color(0xFF304FFE); // Electric Blue/Indigo
  static const Color accent = Color(0xFF536DFE);
  static const Color secondary = Color(0xFF8C9EFF);

  static const Color background = Color(
    0xFFF1F5F9,
  ); // Lighter background for card contrast
  static const Color surface = Color(0xFFFFFFFF); // Pure White

  static const Color textPrimary = Color(0xFF0F172A); // Deep Slate
  static const Color textSecondary = Color(0xFF475569); // Medium Slate
  static const Color textTertiary = Color(0xFF94A3B8); // Light Slate

  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // Exact Metric Card Background Tints
  static const Color iconBgLeads = Color(0xFFE8EAF6);
  static const Color iconBgSales = Color(0xFFF3E5F5);
  static const Color iconBgViews = Color(0xFFE8F5E9);
  static const Color iconBgOrders = Color(0xFFFFF3E0);

  // Exact Metric Card Icon Colors
  static const Color iconLeads = Color(0xFF3F51B5);
  static const Color iconSales = Color(0xFF9C27B0);
  static const Color iconViews = Color(0xFF4CAF50);
  static const Color iconOrders = Color(0xFFFF9800);

  // Reference Gradient
  static const List<Color> welcomeGradient = [
    Color(0xFF1A237E),
    Color(0xFF3D5AFE),
  ];

  // Premium Card Shadows
  static const List<BoxShadow> softShadow = [
    BoxShadow(color: Color(0x0F000000), blurRadius: 24, offset: Offset(0, 12)),
  ];

  static const List<BoxShadow> activeShadow = [
    BoxShadow(
      color: Color(0x3D304FFE), // Vibrant Glow
      blurRadius: 20,
      offset: Offset(0, 8),
    ),
  ];
}
