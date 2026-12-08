import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_back_button.dart';

/// Glass header with a back arrow, purple title and optional close button.
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    required this.title,
    super.key,
    this.subtitle,
    this.onBack,
    this.onClose,
    this.trailing,
  });

  final String title;

  /// Optional second line under the title (e.g. "34/50 participants").
  final Widget? subtitle;
  final VoidCallback? onBack;

  /// Shows a close "X" on the right when set.
  final VoidCallback? onClose;

  /// Custom right-side widget (ignored when [onClose] is set).
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppPalette.glass,
        boxShadow: [BoxShadow(color: AppPalette.cardShadow, offset: Offset(0, 24), blurRadius: 40)],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(AppSpacing.xs.w, AppSpacing.md.h, AppSpacing.sm.w, 10.h),
          child: Row(
            children: [
              AppBackButton(onPressed: onBack),
              SizedBox(width: AppSpacing.xxs.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppPalette.primaryDeep,
                        fontSize: 18.sp,
                      ),
                    ),
                    ?subtitle,
                  ],
                ),
              ),
              if (onClose != null)
                IconButton(
                  onPressed: onClose,
                  tooltip: 'Close',
                  icon: Icon(Icons.close, color: AppPalette.primaryMid, size: 22.r),
                )
              else
                ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
