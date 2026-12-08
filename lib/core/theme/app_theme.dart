import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// Builds the app ThemeData. Call inside ScreenUtilInit so `.sp`/`.r` work.
abstract final class AppTheme {
  static ThemeData get light {
    final pillBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.pill.r),
      borderSide: BorderSide.none,
    );

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppPalette.background,
      colorScheme: const ColorScheme.light(
        primary: AppPalette.primary,
        onPrimary: AppPalette.onPrimary,
        secondary: AppPalette.primaryDark,
        surface: AppPalette.surface,
        onSurface: AppPalette.textPrimary,
        error: AppPalette.error,
        outline: AppPalette.outline,
      ),
      textTheme: TextTheme(
        displayLarge: AppTextStyles.displayLarge,
        headlineMedium: AppTextStyles.headlineMedium,
        titleLarge: AppTextStyles.titleLarge,
        titleMedium: AppTextStyles.titleMedium,
        titleSmall: AppTextStyles.titleSmall,
        bodyLarge: AppTextStyles.bodyLarge,
        bodyMedium: AppTextStyles.bodyMedium,
        bodySmall: AppTextStyles.bodySmall,
        labelLarge: AppTextStyles.labelLarge,
        labelSmall: AppTextStyles.labelSmall,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppPalette.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        foregroundColor: AppPalette.primary,
        titleTextStyle: AppTextStyles.titleMedium,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.surfaceContainer,
        hintStyle: AppTextStyles.bodyLarge.copyWith(color: AppPalette.textHint),
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        border: pillBorder,
        enabledBorder: pillBorder,
        focusedBorder: pillBorder.copyWith(borderSide: const BorderSide(color: AppPalette.primary)),
        errorBorder: pillBorder.copyWith(borderSide: const BorderSide(color: AppPalette.error)),
        focusedErrorBorder: pillBorder.copyWith(
          borderSide: const BorderSide(color: AppPalette.error),
        ),
        errorStyle: AppTextStyles.bodySmall.copyWith(color: AppPalette.error),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppPalette.primary
              : AppPalette.surfaceContainer,
        ),
        side: const BorderSide(color: AppPalette.outline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xs.r)),
      ),
      dividerTheme: const DividerThemeData(color: AppPalette.divider, thickness: 1, space: 1),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: AppPalette.primary),
    );
  }
}
