import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// App-wide snackbars. Call from controllers or ApiErrorHandler, never services.
abstract final class AppSnackbar {
  static void success(String message, {String? title}) =>
      _show(message, title: title ?? 'Success', color: AppPalette.success);

  static void error(String message, {String? title}) =>
      _show(message, title: title ?? 'Error', color: AppPalette.error);

  static void info(String message, {String? title}) =>
      _show(message, title: title ?? 'Info', color: AppPalette.primary);

  static void _show(String message, {required String title, required Color color}) {
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: color,
      colorText: AppPalette.surface,
      titleText: Text(title, style: AppTextStyles.titleSmall.copyWith(color: AppPalette.surface)),
      messageText: Text(
        message,
        style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.surface),
      ),
      margin: const EdgeInsets.all(AppSpacing.md),
      borderRadius: AppRadius.md,
      duration: AppConstants.snackbarDuration,
    );
  }
}
