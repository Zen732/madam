import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: AppColors.primaryBlue,
        secondary: AppColors.accentTeal,
        background: AppColors.backgroundLight,
        surface: AppColors.cardBackground,
        onBackground: AppColors.textPrimary,
        onSurface: AppColors.textPrimary,
      ),
      scaffoldBackgroundColor: AppColors.backgroundLight,
      cardColor: AppColors.cardBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData.dark().copyWith(
      useMaterial3: true,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryBlue,
        secondary: AppColors.accentTeal,
        background: Color(0xFF121212),
        surface: Color(0xFF1E1E1E),
        onBackground: Colors.white,
        onSurface: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFF121212),
      cardColor: const Color(0xFF1E1E1E),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1E1E1E),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class AppColors {
  static const Color primaryBlue = Color(0xFFEA1E61);
  static const Color primaryIndigo = Color(0xFF18181B);
  static const Color accentTeal = Color(0xFFFF7A00);
  static const Color dark = Color(0xFF0B0B10);
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color cardBackground = Color(0xFFFDFDFD);
  static const Color textPrimary = Color(0xFF121212);
  static const Color textSecondary = Color(0xFF5A5A6E);

  // Colors for different animal classes
  static const List<Color> classColors = [
    Color(0xFFEA1E61), // Primary Pink
    Color(0xFF007A33), // Green
    Color(0xFF000000), // Black
    Color(0xFF00538C), // Blue
    Color(0xFFFEC524), // Gold
    Color(0xFF1D428A), // Royal Blue
    Color(0xFF552583), // Purple
    Color(0xFF5D76A9), // Light Blue
    Color(0xFFE03A3E), // Red
    Color(0xFF008248), // Green 2
  ];

  // Class names for reference
  static const List<String> classNames = [
    'Cow',
    'Pig',
    'Sheep',
    'Chicken',
    'Duck',
    'Horse',
    'Los Angeles Lakers',
    'Miami Heat',
    'Milwaukee Bucks',
    'Phoenix Suns',
  ];
}
