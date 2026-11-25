import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

class AppTheme {
  /// Light Theme Configuration
  static ThemeData get lightTheme {
    final colorScheme = const ColorScheme.light(
      primary: AppColors.primaryCoral,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryCoral,
      onPrimaryContainer: AppColors.onPrimaryContainer,
      secondary: Color(0xFF51606F),
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFD2E1F3),
      onSecondaryContainer: Color(0xFF556473),
      tertiary: AppColors.success,
      onTertiary: Colors.white,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightTextPrimary,
      surfaceContainerLowest: AppColors.lightSurfaceContainerLowest,
      surfaceContainerLow: AppColors.lightSurfaceContainerLow,
      surfaceContainer: AppColors.lightSurfaceContainer,
      surfaceContainerHigh: AppColors.lightSurfaceContainerHigh,
      surfaceContainerHighest: AppColors.lightSurfaceContainerHighest,
      onSurfaceVariant: AppColors.lightTextSecondary,
      outline: AppColors.lightOutline,
      outlineVariant: AppColors.lightOutlineVariant,
      error: AppColors.error,
      onError: Colors.white,
      errorContainer: AppColors.errorContainer,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.lightBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightBackground,
        foregroundColor: AppColors.lightTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.headlineSm(color: AppColors.lightTextPrimary),
      ),
      textTheme: TextTheme(
        displayLarge: AppTypography.displayLg(color: AppColors.lightTextPrimary),
        displayMedium: AppTypography.displayMobile(color: AppColors.lightTextPrimary),
        headlineLarge: AppTypography.headlineLg(color: AppColors.lightTextPrimary),
        headlineMedium: AppTypography.headlineMd(color: AppColors.lightTextPrimary),
        headlineSmall: AppTypography.headlineSm(color: AppColors.lightTextPrimary),
        titleMedium: AppTypography.titleMd(color: AppColors.lightTextPrimary),
        bodyLarge: AppTypography.bodyLg(color: AppColors.lightTextPrimary),
        bodyMedium: AppTypography.bodyMd(color: AppColors.lightTextPrimary),
        bodySmall: AppTypography.bodySm(color: AppColors.lightTextSecondary),
        labelLarge: AppTypography.labelLg(color: AppColors.lightTextPrimary),
        labelMedium: AppTypography.labelMd(color: AppColors.lightTextSecondary),
        labelSmall: AppTypography.labelSm(color: AppColors.lightTextSecondary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 14),
        hintStyle: AppTypography.bodyMd(color: AppColors.lightTextSecondary.withValues(alpha: 0.6)),
        labelStyle: AppTypography.labelMd(color: AppColors.lightTextSecondary),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: AppColors.lightOutlineVariant, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: AppColors.lightOutlineVariant, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: AppColors.lightTextPrimary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: AppColors.error, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.roundedCard,
          side: const BorderSide(color: AppColors.lightOutlineVariant, width: 1),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryCoral,
        unselectedItemColor: Color(0xFF5C6B7A),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }

  /// Dark Theme Configuration (AI Studio Mode)
  static ThemeData get darkTheme {
    final colorScheme = const ColorScheme.dark(
      primary: AppColors.primaryCoral,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFF947DFF),
      onPrimaryContainer: Colors.white,
      secondary: Color(0xFFFFB0CE),
      onSecondary: Color(0xFF64003A),
      tertiary: AppColors.neonAqua,
      onTertiary: Color(0xFF00382E),
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkTextPrimary,
      surfaceContainerLowest: Color(0xFF0A0E19),
      surfaceContainerLow: AppColors.darkSurfaceContainerLow,
      surfaceContainer: AppColors.darkSurfaceContainer,
      surfaceContainerHigh: AppColors.darkSurfaceContainerHigh,
      surfaceContainerHighest: AppColors.darkSurfaceContainerHighest,
      onSurfaceVariant: AppColors.darkTextSecondary,
      outline: AppColors.darkOutline,
      outlineVariant: AppColors.darkOutlineVariant,
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.darkBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkBackground,
        foregroundColor: AppColors.darkTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.headlineSm(color: AppColors.darkTextPrimary),
      ),
      textTheme: TextTheme(
        displayLarge: AppTypography.displayLg(color: AppColors.darkTextPrimary),
        displayMedium: AppTypography.displayMobile(color: AppColors.darkTextPrimary),
        headlineLarge: AppTypography.headlineLg(color: AppColors.darkTextPrimary),
        headlineMedium: AppTypography.headlineMd(color: AppColors.darkTextPrimary),
        headlineSmall: AppTypography.headlineSm(color: AppColors.darkTextPrimary),
        titleMedium: AppTypography.titleMd(color: AppColors.darkTextPrimary),
        bodyLarge: AppTypography.bodyLg(color: AppColors.darkTextPrimary),
        bodyMedium: AppTypography.bodyMd(color: AppColors.darkTextPrimary),
        bodySmall: AppTypography.bodySm(color: AppColors.darkTextSecondary),
        labelLarge: AppTypography.labelLg(color: AppColors.darkTextPrimary),
        labelMedium: AppTypography.labelMd(color: AppColors.darkTextSecondary),
        labelSmall: AppTypography.labelSm(color: AppColors.darkTextSecondary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 14),
        hintStyle: AppTypography.bodyMd(color: AppColors.darkTextSecondary.withValues(alpha: 0.6)),
        labelStyle: AppTypography.labelMd(color: AppColors.darkTextSecondary),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: AppColors.darkOutlineVariant, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: AppColors.darkOutlineVariant, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: AppColors.primaryCoral, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: Color(0xFFFFB4AB), width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.roundedInput,
          borderSide: const BorderSide(color: Color(0xFFFFB4AB), width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppSpacing.roundedCard,
          side: const BorderSide(color: AppColors.darkOutlineVariant, width: 1),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkSurface,
        selectedItemColor: AppColors.primaryCoral,
        unselectedItemColor: AppColors.darkTextSecondary,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}
