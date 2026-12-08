import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';

enum FieldLabelPosition {
  /// Small purple label on the top-left edge of the field (login).
  floating,

  /// Grey label above the field (forgot password).
  above,
}

/// Pill-shaped form field from Figma. Must be placed inside a `FormBuilder`.
/// Set [isPassword] to add a show/hide toggle.
class CustomTextField extends StatefulWidget {
  const CustomTextField({
    required this.name,
    super.key,
    this.label,
    this.labelPosition = FieldLabelPosition.floating,
    this.hint,
    this.isRequired = false,
    this.isPassword = false,
    this.validator,
    this.controller,
    this.focusNode,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.prefixIcon,
    this.prefixText,
    this.suffix,
    this.initialValue,
    this.enabled = true,
    this.fillColor,
    this.tall = false,
    this.labelBackgroundColor = AppPalette.surface,
  });

  final String name;
  final String? label;
  final FieldLabelPosition labelPosition;
  final String? hint;
  final bool isRequired;
  final bool isPassword;
  final FormFieldValidator<String>? validator;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String?>? onChanged;
  final ValueChanged<String?>? onSubmitted;

  /// SVG asset shown at the start of the field.
  final String? prefixIcon;

  /// Fixed text before the input, e.g. "@" for handles.
  final String? prefixText;
  final Widget? suffix;
  final String? initialValue;
  final bool enabled;

  /// Defaults to the theme fill (light grey).
  final Color? fillColor;

  /// 64px tall variant used on sign-up and reset screens.
  final bool tall;

  /// Colour behind a floating label; match the surface the field sits on.
  final Color labelBackgroundColor;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscure = widget.isPassword;

  void _toggleObscure() => setState(() => _obscure = !_obscure);

  @override
  Widget build(BuildContext context) {
    final field = FormBuilderTextField(
      name: widget.name,
      controller: widget.controller,
      focusNode: widget.focusNode,
      initialValue: widget.controller == null ? widget.initialValue : null,
      enabled: widget.enabled,
      obscureText: _obscure,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      inputFormatters: widget.inputFormatters,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      style: AppTextStyles.bodyLarge,
      cursorColor: AppPalette.primary,
      decoration: InputDecoration(
        hintText: widget.hint,
        prefixText: widget.prefixText,
        prefixStyle: AppTextStyles.bodyLarge.copyWith(color: AppPalette.primaryMid),
        fillColor: widget.fillColor,
        contentPadding: widget.tall
            ? EdgeInsets.symmetric(horizontal: AppSpacing.lg.w, vertical: 22.h)
            : null,
        prefixIcon: widget.prefixIcon == null
            ? null
            : Padding(
                padding: EdgeInsetsDirectional.only(start: 20.w, end: AppSpacing.sm.w),
                child: AppSvgIcon(widget.prefixIcon!, width: 18, height: 18),
              ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: widget.isPassword ? _visibilityToggle() : widget.suffix,
      ),
    );

    if (widget.label == null) return field;

    return switch (widget.labelPosition) {
      FieldLabelPosition.above => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(left: AppSpacing.md.w, bottom: AppSpacing.xs.h),
            child: Text(
              widget.label!,
              style: AppTextStyles.titleSmall.copyWith(
                color: AppPalette.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          field,
        ],
      ),
      FieldLabelPosition.floating => Stack(
        clipBehavior: Clip.none,
        children: [
          field,
          Positioned(
            left: AppSpacing.md.w,
            top: -10.h,
            child: _FloatingLabel(
              text: widget.label!,
              isRequired: widget.isRequired,
              backgroundColor: widget.labelBackgroundColor,
            ),
          ),
        ],
      ),
    };
  }

  Widget _visibilityToggle() => IconButton(
    onPressed: _toggleObscure,
    tooltip: _obscure ? 'Show password' : 'Hide password',
    icon: AppSvgIcon(
      _obscure ? AppIcons.eyeOff : AppIcons.eye,
      width: 22,
      height: 18,
      color: AppPalette.textSecondary,
    ),
  );
}

class _FloatingLabel extends StatelessWidget {
  const _FloatingLabel({
    required this.text,
    required this.isRequired,
    required this.backgroundColor,
  });

  final String text;
  final bool isRequired;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: backgroundColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxs.w),
        child: Text.rich(
          TextSpan(
            text: text,
            style: AppTextStyles.labelSmall,
            children: [
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: AppTextStyles.labelSmall.copyWith(color: AppPalette.error),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
