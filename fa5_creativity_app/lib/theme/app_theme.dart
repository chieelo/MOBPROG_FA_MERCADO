
import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static final ThemeData light = _buildLightTheme();
  static final ThemeData dark = _buildDarkTheme();

  static ThemeData _buildLightTheme() {
    const colorScheme = ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.lavender,
      surface: AppColors.lightSurface,
      onPrimary: Colors.white,
      onSecondary: AppColors.deepPurple,
      onSurface: AppColors.lightText,
      error: AppColors.danger,
      onError: Colors.white,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      background: AppColors.lightBackground,
      surface: AppColors.lightSurface,
      text: AppColors.lightText,
      muted: AppColors.lightMuted,
      border: AppColors.pink,
      inputFill: AppColors.lightSurface,
    );
  }

  static ThemeData _buildDarkTheme() {
    const colorScheme = ColorScheme.dark(
      primary: AppColors.lavender,
      secondary: AppColors.pink,
      surface: AppColors.darkSurface,
      onPrimary: AppColors.darkBackground,
      onSecondary: AppColors.darkText,
      onSurface: AppColors.darkText,
      error: AppColors.danger,
      onError: Colors.white,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      background: AppColors.darkBackground,
      surface: AppColors.darkSurface,
      text: AppColors.darkText,
      muted: AppColors.darkMuted,
      border: AppColors.darkBorder,
      inputFill: AppColors.darkCard,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color background,
    required Color surface,
    required Color text,
    required Color muted,
    required Color border,
    required Color inputFill,
  }) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,

      textTheme: TextTheme(
        bodyLarge: TextStyle(
          color: text,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: TextStyle(
          color: text,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: TextStyle(
          color: muted,
          fontWeight: FontWeight.w400,
        ),
        titleLarge: TextStyle(
          color: text,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: TextStyle(
          color: text,
          fontWeight: FontWeight.w700,
        ),
        titleSmall: TextStyle(
          color: text,
          fontWeight: FontWeight.w700,
        ),
        headlineLarge: TextStyle(
          color: text,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: TextStyle(
          color: text,
          fontWeight: FontWeight.w700,
        ),
        headlineSmall: TextStyle(
          color: text,
          fontWeight: FontWeight.w700,
        ),
        labelLarge: TextStyle(
          color: text,
          fontWeight: FontWeight.w600,
        ),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
      ),

      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: border),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.primary),
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: inputFill,
        hintStyle: TextStyle(color: muted),
        labelStyle: TextStyle(color: muted),
        prefixIconColor: colorScheme.primary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: 1.5,
          ),
        ),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: muted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: colorScheme.primary,
        secondarySelectedColor: colorScheme.primary,
        labelStyle: TextStyle(color: text),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 8,
        ),
        shape: StadiumBorder(
          side: BorderSide(color: border),
        ),
      ),

      dividerColor: border,
      iconTheme: IconThemeData(color: colorScheme.primary),
    );
  }
}
