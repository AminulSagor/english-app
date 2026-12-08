import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/widgets/custom_button.dart';

/// White bottom bar with "Cancel" and a gradient save button.
class FormActionBar extends StatelessWidget {
  const FormActionBar({
    required this.saveLabel,
    required this.onSave,
    required this.onCancel,
    super.key,
    this.isSaving = false,
  });

  final String saveLabel;
  final VoidCallback onSave;
  final VoidCallback onCancel;
  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg.r)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.md.w,
            AppSpacing.sm.h,
            AppSpacing.md.w,
            AppSpacing.sm.h,
          ),
          child: Row(
            children: [
              CustomButton(
                label: 'Cancel',
                variant: CustomButtonVariant.text,
                size: CustomButtonSize.small,
                expand: false,
                onPressed: isSaving ? null : onCancel,
              ),
              SizedBox(width: AppSpacing.sm.w),
              Expanded(
                child: CustomButton(
                  label: saveLabel,
                  size: CustomButtonSize.small,
                  isLoading: isSaving,
                  onPressed: onSave,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
