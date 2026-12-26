import 'package:flutter/material.dart';

/// Application theme definitions for the Padhai app.
class LawAppTheme {
  LawAppTheme._();

  // --- Refreshed Legal Color Palette (Higher Contrast) ---
  static const Color _primaryColor = Color(0xFF5D4037); // Rich Walnut Brown
  static const Color _secondaryColor = Color(0xFFD4A24C); // Warm Gold
  static const Color _tertiaryColor = Color(0xFF6B8E23); // Olive Accent
  static const Color _backgroundColor = Color(0xFFFFFBF5); // Off-White Cream
  static const Color _surfaceColor = Color(0xFFF5EFE3); // Light Parchment
  static const Color _appBarColor = Color(0xFFFFFBF5); // Match Background
  static const Color _textColor = Color(0xFF3E2723); // Dark Espresso
  static const Color _hintTextColor = Color(0xFF8D7B6C); // Warm Grey
  static const Color _errorColor = Color(0xFFD32F2F);

  static const _textTheme = TextTheme(
    headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    headlineMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
    headlineSmall: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
    titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
    labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
  );

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: _primaryColor,
    scaffoldBackgroundColor: _backgroundColor,
    colorScheme: const ColorScheme.light(
      primary: _primaryColor,
      secondary: _secondaryColor,
      tertiary: _tertiaryColor,
      surface: _surfaceColor,
      onSurface: _textColor,
      onPrimary: Colors.white,
      onSecondary: _textColor,
      error: _errorColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _appBarColor,
      elevation: 0,
      centerTitle: true,
      scrolledUnderElevation: 2,
      iconTheme: IconThemeData(color: _primaryColor),
      titleTextStyle: TextStyle(
        color: _textColor,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
      ),
    ),
    textTheme: _textTheme.apply(
      bodyColor: _textColor,
      displayColor: _textColor,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        shadowColor: _primaryColor.withValues(alpha: 0.4),
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.6),
      hintStyle: const TextStyle(color: _hintTextColor),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFBCAAA4), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFBCAAA4), width: 1),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide(color: _primaryColor, width: 2),
      ),
    ),
    cardTheme: CardThemeData(
      color: _surfaceColor,
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    ),
    dividerTheme: DividerThemeData(
      color: _primaryColor.withValues(alpha: 0.2),
      thickness: 1,
      space: 1,
    ),
    iconTheme: const IconThemeData(color: _primaryColor, size: 24),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: _secondaryColor,
      foregroundColor: _textColor,
      elevation: 4,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: _appBarColor,
      selectedItemColor: _primaryColor,
      unselectedItemColor: _hintTextColor,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: _backgroundColor,
      scrimColor: Colors.black26,
      elevation: 4,
    ),
  );
}
