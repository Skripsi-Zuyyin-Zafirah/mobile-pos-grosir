import 'package:flutter/material.dart';

class AppColors {
  // Base Colors
  static const Color background = Color(0xFFF8F9FA); // surface/background
  static const Color primary = Color(0xFF00488D);
  static const Color primaryContainer = Color(0xFF005FB8);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFFCADCFF);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF535F70);
  static const Color secondaryContainer = Color(0xFFD7E3F8);
  
  // Tertiary & Status Colors
  static const Color tertiary = Color(0xFF225200); // High Status Text
  static const Color tertiaryContainer = Color(0xFF2F6D01); // High Status Soft
  static const Color error = Color(0xFFBA1A1A); // Low Status Text
  static const Color errorContainer = Color(0xFFFFDAD6); // Low Status Soft
  
  // Surface Colors for Tonal Architecture
  static const Color surface = Color(0xFFF8F9FA); // Overall App background
  static const Color surfaceContainer = Color(0xFFEDEEEF); // Sidebars / Utilities
  static const Color surfaceContainerLow = Color(0xFFF3F4F5); // "The Desk" (Base cards fallback)
  static const Color surfaceContainerHighest = Color(0xFFE1E3E4); // Input Fields bg
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF); // Interactive focus "Paper" (Cards)
  
  // Typography Colors
  static const Color onSurface = Color(0xFF191C1D); // Main Text Instead of Pure Black
  static const Color onSurfaceVariant = Color(0xFF424752); // Muted Text
  static const Color outline = Color(0xFF727783); // Unfocused borders
  static const Color outlineVariant = Color(0xFFC2C6D4); // Subtle lines / Ghost border

  // Additional Tonal mappings from JSON
  static const Color inverseOnSurface = Color(0xFFF0F1F2);
  static const Color inversePrimary = Color(0xFFA8C8FF);
  static const Color inverseSurface = Color(0xFF2E3132);
}
