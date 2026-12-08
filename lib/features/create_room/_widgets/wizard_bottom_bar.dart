import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// White bar with "< BACK" and a gradient "NEXT >" pill.
class WizardBottomBar extends StatelessWidget {
  const WizardBottomBar({
    required this.nextLabel,
    required this.onBack,
    required this.onNext,
    super.key,
    this.isLoading = false,
  });

  final String nextLabel;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final caps = AppTextStyles.labelTiny.copyWith(letterSpacing: 1.4);
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.card.r)),
        boxShadow: const [
          BoxShadow(color: AppPalette.navShadow, blurRadius: 24, offset: Offset(0, -6)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.md.w,
            AppSpacing.md.h,
            AppSpacing.lg.w,
            AppSpacing.md.h,
          ),
          child: Row(
            children: [
              TextButton.icon(
                onPressed: isLoading ? null : onBack,
                icon: Icon(Icons.chevron_left_rounded, size: 20.r, color: AppPalette.textSecondary),
                label: Text('BACK', style: caps.copyWith(color: AppPalette.textSecondary)),
              ),
              const Spacer(),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: AppPalette.primaryDiagonalGradient,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  boxShadow: const [
                    BoxShadow(
                      color: AppPalette.primaryShadow,
                      blurRadius: 16,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    onTap: isLoading ? null : onNext,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg.w,
                        vertical: AppSpacing.sm.h,
                      ),
                      child: isLoading
                          ? SizedBox.square(
                              dimension: 20.r,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppPalette.onPrimary,
                              ),
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(nextLabel, style: caps.copyWith(color: AppPalette.onPrimary)),
                                SizedBox(width: AppSpacing.xxs.w),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  size: 20.r,
                                  color: AppPalette.onPrimary,
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
