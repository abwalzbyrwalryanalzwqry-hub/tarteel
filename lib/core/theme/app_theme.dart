import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// 🕌 Islamic Luxury Theme System
/// Material Design 3 + Glassmorphism + RTL Support
class AppTheme {
  AppTheme._();

  // ==================== ISLAMIC LUXURY COLORS ====================

  // Primary Palette - Gold & Teal
  static const Color primaryGold = Color(0xFFD4AF37);
  static const Color primaryGoldLight = Color(0xFFE8C84B);
  static const Color primaryGoldDark = Color(0xFFB8960C);

  static const Color secondaryTeal = Color(0xFF00695C);
  static const Color secondaryTealLight = Color(0xFF009688);
  static const Color secondaryTealDark = Color(0xFF004D40);

  // Accent Colors
  static const Color accentCream = Color(0xFFF5F0E1);
  static const Color accentRose = Color(0xFFC8A2C8);
  static const Color accentSage = Color(0xFF8FBC8F);

  // Semantic Colors
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color error = Color(0xFFC62828);
  static const Color info = Color(0xFF1565C0);

  // ==================== LIGHT THEME ====================
  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGold,
        brightness: Brightness.light,
        primary: primaryGold,
        onPrimary: Colors.white,
        secondary: secondaryTeal,
        onSecondary: Colors.white,
        surface: const Color(0xFFFAF7F0),
        onSurface: const Color(0xFF1A1A1A),
        surfaceContainerHighest: const Color(0xFFF0EBE0),
        error: error,
        onError: Colors.white,
        outline: const Color(0xFF79747E),
        shadow: Colors.black.withOpacity(0.08),
      ),
    );

    return base.copyWith(
      // Typography
      textTheme: _buildTextTheme(base.textTheme, Brightness.light),

      // AppBar
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: const Color(0xFF1A1A1A),
        titleTextStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF1A1A1A),
        ),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),

      // Cards
      cardTheme: CardTheme(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        color: Colors.white.withOpacity(0.85),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: primaryGold,
          foregroundColor: Colors.white,
          textStyle: GoogleFonts.notoNaskhArabic(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          side: const BorderSide(color: primaryGold, width: 1.5),
          foregroundColor: primaryGold,
          textStyle: GoogleFonts.notoNaskhArabic(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withOpacity(0.7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryGold, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: error, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        labelStyle: GoogleFonts.notoNaskhArabic(fontSize: 14),
        hintStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 14,
          color: Colors.grey,
        ),
      ),

      // Bottom Sheet
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
      ),

      // Dialog
      dialogTheme: DialogTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        backgroundColor: Colors.white.withOpacity(0.95),
      ),

      // SnackBar
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: secondaryTeal,
        contentTextStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 14,
          color: Colors.white,
        ),
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: Color(0xFFE0D5C0),
        thickness: 1,
        space: 32,
      ),

      // List Tile
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        titleTextStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        subtitleTextStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 14,
          color: Colors.grey,
        ),
      ),

      // Chip
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        backgroundColor: primaryGold.withOpacity(0.1),
        selectedColor: primaryGold,
        labelStyle: GoogleFonts.notoNaskhArabic(fontSize: 12),
      ),

      // TabBar
      tabBarTheme: TabBarTheme(
        labelStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.notoNaskhArabic(fontSize: 14),
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: primaryGold.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      // Floating Action Button
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryGold,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),

      // Navigation Bar
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white.withOpacity(0.9),
        elevation: 0,
        indicatorColor: primaryGold.withOpacity(0.15),
        labelTextStyle: MaterialStateProperty.all(
          GoogleFonts.notoNaskhArabic(fontSize: 12),
        ),
      ),

      // Scaffold
      scaffoldBackgroundColor: const Color(0xFFFAF7F0),
    );
  }

  // ==================== DARK THEME ====================
  static ThemeData get darkTheme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGold,
        brightness: Brightness.dark,
        primary: primaryGoldLight,
        onPrimary: const Color(0xFF1A1A1A),
        secondary: secondaryTealLight,
        onSecondary: Colors.white,
        surface: const Color(0xFF0D1117),
        onSurface: const Color(0xFFE6E1E5),
        surfaceContainerHighest: const Color(0xFF161B22),
        error: const Color(0xFFEF5350),
        onError: Colors.white,
        outline: const Color(0xFF938F99),
        shadow: Colors.black.withOpacity(0.3),
      ),
    );

    return base.copyWith(
      textTheme: _buildTextTheme(base.textTheme, Brightness.dark),

      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: const Color(0xFFE6E1E5),
        titleTextStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: const Color(0xFFE6E1E5),
        ),
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),

      cardTheme: CardTheme(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        color: const Color(0xFF161B22).withOpacity(0.8),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: primaryGoldLight,
          foregroundColor: const Color(0xFF1A1A1A),
          textStyle: GoogleFonts.notoNaskhArabic(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          side: const BorderSide(color: primaryGoldLight, width: 1.5),
          foregroundColor: primaryGoldLight,
          textStyle: GoogleFonts.notoNaskhArabic(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF161B22).withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryGoldLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFEF5350), width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        labelStyle: GoogleFonts.notoNaskhArabic(fontSize: 14),
        hintStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 14,
          color: Colors.grey,
        ),
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
      ),

      dialogTheme: DialogTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        backgroundColor: const Color(0xFF161B22).withOpacity(0.95),
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: secondaryTealLight,
        contentTextStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 14,
          color: Colors.white,
        ),
      ),

      dividerTheme: const DividerThemeData(
        color: Color(0xFF30363D),
        thickness: 1,
        space: 32,
      ),

      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        titleTextStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: const Color(0xFFE6E1E5),
        ),
        subtitleTextStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 14,
          color: Colors.grey,
        ),
      ),

      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        backgroundColor: primaryGold.withOpacity(0.1),
        selectedColor: primaryGoldLight,
        labelStyle: GoogleFonts.notoNaskhArabic(fontSize: 12),
      ),

      tabBarTheme: TabBarTheme(
        labelStyle: GoogleFonts.notoNaskhArabic(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.notoNaskhArabic(fontSize: 14),
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: primaryGold.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryGoldLight,
        foregroundColor: const Color(0xFF1A1A1A),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF161B22).withOpacity(0.9),
        elevation: 0,
        indicatorColor: primaryGold.withOpacity(0.15),
        labelTextStyle: MaterialStateProperty.all(
          GoogleFonts.notoNaskhArabic(fontSize: 12),
        ),
      ),

      scaffoldBackgroundColor: const Color(0xFF0D1117),
    );
  }

  // ==================== TYPOGRAPHY ====================
  static TextTheme _buildTextTheme(TextTheme base, Brightness brightness) {
    final color = brightness == Brightness.light 
      ? const Color(0xFF1A1A1A) 
      : const Color(0xFFE6E1E5);

    return base.copyWith(
      displayLarge: GoogleFonts.notoNaskhArabic(
        fontSize: 57,
        fontWeight: FontWeight.w400,
        color: color,
      ),
      displayMedium: GoogleFonts.notoNaskhArabic(
        fontSize: 45,
        fontWeight: FontWeight.w400,
        color: color,
      ),
      displaySmall: GoogleFonts.notoNaskhArabic(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: color,
      ),
      headlineLarge: GoogleFonts.notoNaskhArabic(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: color,
      ),
      headlineMedium: GoogleFonts.notoNaskhArabic(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: color,
      ),
      headlineSmall: GoogleFonts.notoNaskhArabic(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: color,
      ),
      titleLarge: GoogleFonts.notoNaskhArabic(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: color,
      ),
      titleMedium: GoogleFonts.notoNaskhArabic(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: color,
      ),
      titleSmall: GoogleFonts.notoNaskhArabic(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: color,
      ),
      bodyLarge: GoogleFonts.notoNaskhArabic(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: color,
      ),
      bodyMedium: GoogleFonts.notoNaskhArabic(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: color,
      ),
      bodySmall: GoogleFonts.notoNaskhArabic(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: color,
      ),
      labelLarge: GoogleFonts.notoNaskhArabic(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: color,
      ),
      labelMedium: GoogleFonts.notoNaskhArabic(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: color,
      ),
      labelSmall: GoogleFonts.notoNaskhArabic(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: color,
      ),
    );
  }
}
