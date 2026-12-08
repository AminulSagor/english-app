import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

enum CustomButtonVariant {
  /// Purple gradient with shadow, e.g. "Login".
  primary,

  /// Grey pill with purple text, e.g. "Sign Up" in the join prompt.
  secondary,

  /// Light border (or white fill), e.g. "Facebook" / "Google".
  outline,

  /// Text only, e.g. "Cancel" / "Explore Rooms".
  text,

  /// Solid red with white text, e.g. "Delete".
  danger,
}

enum CustomButtonSize {
  /// 14pt label, ~40px tall (compact cards).
  small,

  /// 16pt label, ~56px tall.
  medium,

  /// 18pt label, ~64px tall.
  large,
}

/// Pill button from Figma.
class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.variant = CustomButtonVariant.primary,
    this.size = CustomButtonSize.large,
    this.isLoading = false,
    this.leading,
    this.trailing,
    this.backgroundColor,
    this.expand = true,
    this.horizontalPadding,
  });

  final String label;
  final VoidCallback? onPressed;
  final CustomButtonVariant variant;
  final CustomButtonSize size;
  final bool isLoading;
  final Widget? leading;
  final Widget? trailing;

  /// Fill for outline (transparent by default) and secondary (grey by default) buttons.
  final Color? backgroundColor;
  final bool expand;

  /// Overrides the default side padding (24) for tight layouts.
  final double? horizontalPadding;

  bool get _isEnabled => onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill.r);

    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: DecoratedBox(
        decoration: _decoration(radius),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: _isEnabled ? onPressed : null,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: (horizontalPadding ?? AppSpacing.lg).w,
                vertical: switch (size) {
                  CustomButtonSize.small => 10,
                  CustomButtonSize.medium => 16,
                  CustomButtonSize.large => 18,
                }.h,
              ),
              child: _ButtonContent(
                label: label,
                style: _textStyle(),
                loaderColor:
                    variant == CustomButtonVariant.primary || variant == CustomButtonVariant.danger
                    ? AppPalette.onPrimary
                    : AppPalette.primaryMid,
                isLoading: isLoading,
                leading: leading,
                trailing: trailing,
                expand: expand,
              ),
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoration(BorderRadius radius) => switch (variant) {
    CustomButtonVariant.primary => BoxDecoration(
      gradient: AppPalette.primaryGradient,
      borderRadius: radius,
      boxShadow: const [
        BoxShadow(
          color: AppPalette.primaryShadow,
          offset: Offset(0, 10),
          blurRadius: 15,
          spreadRadius: -3,
        ),
        BoxShadow(
          color: AppPalette.primaryShadow,
          offset: Offset(0, 4),
          blurRadius: 6,
          spreadRadius: -4,
        ),
      ],
    ),
    CustomButtonVariant.secondary => BoxDecoration(
      color: backgroundColor ?? AppPalette.surfaceHighest,
      borderRadius: radius,
    ),
    CustomButtonVariant.outline => BoxDecoration(
      color: backgroundColor,
      borderRadius: radius,
      border: backgroundColor == null ? Border.all(color: AppPalette.border) : null,
      boxShadow: backgroundColor == null
          ? null
          : const [
              BoxShadow(
                color: AppPalette.primaryShadow,
                offset: Offset(0, 10),
                blurRadius: 30,
                spreadRadius: -12,
              ),
            ],
    ),
    CustomButtonVariant.text => BoxDecoration(borderRadius: radius),
    CustomButtonVariant.danger => BoxDecoration(color: AppPalette.error, borderRadius: radius),
  };

  TextStyle _textStyle() {
    final base = switch (size) {
      CustomButtonSize.small => AppTextStyles.titleSmall,
      CustomButtonSize.medium => AppTextStyles.titleMedium,
      CustomButtonSize.large => AppTextStyles.titleButton,
    };
    return switch (variant) {
      CustomButtonVariant.primary => base.copyWith(color: AppPalette.onPrimary),
      CustomButtonVariant.secondary => base.copyWith(color: AppPalette.primaryMid),
      CustomButtonVariant.outline => AppTextStyles.titleSmall,
      CustomButtonVariant.text => AppTextStyles.titleMedium.copyWith(color: AppPalette.primaryMid),
      CustomButtonVariant.danger => base.copyWith(color: AppPalette.onPrimary),
    };
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    required this.style,
    required this.loaderColor,
    required this.isLoading,
    required this.expand,
    this.leading,
    this.trailing,
  });

  final String label;
  final TextStyle style;
  final Color loaderColor;
  final bool isLoading;
  final bool expand;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final lineHeight = (style.fontSize ?? 16) * (style.height ?? 1.4);

    return SizedBox(
      height: lineHeight,
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isLoading)
            SizedBox.square(
              dimension: lineHeight * 0.8,
              child: CircularProgressIndicator(strokeWidth: 2, color: loaderColor),
            )
          else ...[
            if (leading != null) ...[leading!, SizedBox(width: AppSpacing.sm.w)],
            Flexible(
              child: Text(
                label,
                style: style,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
            if (trailing != null) ...[SizedBox(width: AppSpacing.xs.w), trailing!],
          ],
        ],
      ),
    );
  }
}
