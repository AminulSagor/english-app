import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';

/// Purple "Join the conversation today." card with "Create Account".
class JoinBanner extends StatelessWidget {
  const JoinBanner({required this.onCreateAccount, super.key});

  final VoidCallback onCreateAccount;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppPalette.primaryMid, AppPalette.secondary],
        ),
        boxShadow: const [
          BoxShadow(
            color: AppPalette.shadowSoft,
            offset: Offset(0, 20),
            blurRadius: 25,
            spreadRadius: -5,
          ),
          BoxShadow(
            color: AppPalette.shadowSoft,
            offset: Offset(0, 8),
            blurRadius: 10,
            spreadRadius: -6,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -40.h,
            right: -30.w,
            child: GlowBlob(size: 130, color: AppPalette.surface.withValues(alpha: 0.1), blur: 20),
          ),
          Positioned(
            bottom: -30.h,
            left: 30.w,
            child: GlowBlob(size: 90, color: AppPalette.glow, blur: 12),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.xl.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Join the conversation today.',
                  style: AppTextStyles.headlineStrong.copyWith(
                    color: AppPalette.onPrimary,
                    letterSpacing: 0,
                  ),
                ),
                SizedBox(height: 7.h),
                Text(
                  'Sign up to host your own rooms and practice with native speakers worldwide.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppPalette.onPrimary.withValues(alpha: 0.9),
                    height: 22.75 / 14,
                  ),
                ),
                SizedBox(height: AppSpacing.lg.h),
                Material(
                  color: AppPalette.surface,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  elevation: 6,
                  shadowColor: AppPalette.shadowSoft,
                  child: InkWell(
                    onTap: onCreateAccount,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg.w,
                        vertical: AppSpacing.sm.h,
                      ),
                      child: Text(
                        'Create Account',
                        style: AppTextStyles.titleMedium.copyWith(color: AppPalette.primaryMid),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
