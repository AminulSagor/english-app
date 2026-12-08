import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';

/// "You are sharing your screen" pill plus the active-share card.
class ScreenSharePanel extends StatelessWidget {
  const ScreenSharePanel({required this.onStop, super.key});

  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.xs.h),
          decoration: BoxDecoration(
            color: AppPalette.primaryLighter,
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.screen_share_rounded, size: 16.r, color: AppPalette.primaryMid),
              SizedBox(width: AppSpacing.xs.w),
              Flexible(
                child: Text(
                  'You are sharing your screen',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelTiny.copyWith(color: AppPalette.tagTextMid),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.md.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppSpacing.lg.r),
          decoration: BoxDecoration(
            color: AppPalette.surface,
            borderRadius: BorderRadius.circular(AppRadius.card.r),
          ),
          child: Column(
            children: [
              Container(
                width: 64.r,
                height: 64.r,
                decoration: BoxDecoration(
                  color: AppPalette.primaryLighter.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.present_to_all_rounded, size: 30.r, color: AppPalette.primaryMid),
              ),
              SizedBox(height: AppSpacing.md.h),
              Text('Screen Sharing is Active', style: AppTextStyles.titleLarge),
              SizedBox(height: AppSpacing.xs.h),
              Text(
                'Everyone in the room can see your screen. '
                'Close private windows before you continue.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.textSecondary),
              ),
              SizedBox(height: AppSpacing.lg.h),
              CustomButton(
                label: 'Stop Sharing',
                size: CustomButtonSize.small,
                expand: false,
                horizontalPadding: AppSpacing.xl,
                onPressed: onStop,
                leading: Icon(
                  Icons.stop_screen_share_rounded,
                  size: 18.r,
                  color: AppPalette.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
