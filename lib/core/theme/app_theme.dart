import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constant/app_colors.dart';
import 'app_theme_colors.dart';

class _LightColors {
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textTertiary = Color(0xFF94A3B8);
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFE2E8F0);
}

class _DarkColors {
  static const Color background = Color(0xFF020617);
  static const Color surface = Color(0xFF0B1220);
  static const Color surfaceVariant = Color(0xFF111827);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFCBD5F5);
  static const Color textTertiary = Color(0xFF94A3B8);
  static const Color border = Color(0xFF1F2937);
  static const Color divider = Color(0xFF111827);
}

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme => _buildTheme(
    brightness: Brightness.light,
    background: _LightColors.background,
    surface: _LightColors.surface,
    surfaceVariant: _LightColors.surfaceVariant,
    textPrimary: _LightColors.textPrimary,
    textSecondary: _LightColors.textSecondary,
    textTertiary: _LightColors.textTertiary,
    border: _LightColors.border,
    divider: _LightColors.divider,
  );

  static ThemeData get darkTheme => _buildTheme(
    brightness: Brightness.dark,
    background: _DarkColors.background,
    surface: _DarkColors.surface,
    surfaceVariant: _DarkColors.surfaceVariant,
    textPrimary: _DarkColors.textPrimary,
    textSecondary: _DarkColors.textSecondary,
    textTertiary: _DarkColors.textTertiary,
    border: _DarkColors.border,
    divider: _DarkColors.divider,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color surfaceVariant,
    required Color textPrimary,
    required Color textSecondary,
    required Color textTertiary,
    required Color border,
    required Color divider,
  }) {
    final isLight = brightness == Brightness.light;
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: isLight
          ? ColorScheme.light(
              primary: AppColors.primary,
              secondary: AppColors.secondary,
              tertiary: AppColors.accent,
              surface: surface,
              error: AppColors.error,
              onPrimary: AppColors.textOnPrimary,
              onSecondary: AppColors.textOnDark,
              onSurface: textPrimary,
              onError: AppColors.textOnPrimary,
              outline: border,
            )
          : ColorScheme.dark(
              primary: AppColors.primary,
              secondary: AppColors.secondary,
              tertiary: AppColors.accent,
              surface: surface,
              error: AppColors.error,
              onPrimary: AppColors.textOnPrimary,
              onSecondary: AppColors.textOnDark,
              onSurface: textPrimary,
              onError: AppColors.textOnPrimary,
              outline: border,
            ),
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: background,
        foregroundColor: textPrimary,
        iconTheme: IconThemeData(color: textPrimary),
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 22.sp,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        surfaceTintColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceVariant,
        contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: border, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: AppColors.primary, width: 2.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: AppColors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: AppColors.error, width: 2.5),
        ),
        hintStyle: TextStyle(color: textTertiary, fontSize: 15.sp),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnPrimary,
          padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 18.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          textStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
          shadowColor: AppColors.shadowGlow,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceVariant,
        selectedColor: AppColors.primary,
        labelStyle: TextStyle(color: textPrimary),
        secondaryLabelStyle: TextStyle(color: AppColors.textOnPrimary),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      dividerTheme: DividerThemeData(color: divider, thickness: 1, space: 1),
      drawerTheme: DrawerThemeData(backgroundColor: surface, elevation: 0),
      extensions: [
        AppThemeColors(
          background: background,
          surface: surface,
          surfaceVariant: surfaceVariant,
          textPrimary: textPrimary,
          textSecondary: textSecondary,
          textTertiary: textTertiary,
          border: border,
          divider: divider,
        ),
      ],
    );
  }
}
