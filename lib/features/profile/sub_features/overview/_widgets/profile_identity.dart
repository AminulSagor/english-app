import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/features/profile/models/profile_model.dart';

/// Avatar, name, handle and remaining minutes.
class ProfileIdentity extends StatelessWidget {
  const ProfileIdentity({required this.profile, super.key});

  final ProfileModel profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(4.r),
          decoration: const BoxDecoration(
            color: AppPalette.navActiveBackground,
            shape: BoxShape.circle,
          ),
          child: AppAvatar(image: profile.avatar, size: 84),
        ),
        SizedBox(height: AppSpacing.sm.h),
        Text(profile.fullName, style: AppTextStyles.titleLarge),
        Text(
          '@${profile.handle}',
          style: AppTextStyles.bodySmall.copyWith(color: AppPalette.textSecondary),
        ),
        SizedBox(height: AppSpacing.xs.h),
        Container(
          padding: EdgeInsets.fromLTRB(4.r, 4.r, AppSpacing.sm.w, 4.r),
          decoration: BoxDecoration(
            color: AppPalette.surface,
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(3.r),
                decoration: const BoxDecoration(
                  color: AppPalette.navActiveBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.timer_outlined, size: 14.r, color: AppPalette.primaryMid),
              ),
              SizedBox(width: AppSpacing.xs.w),
              Text('${profile.minutesLeft} minutes', style: AppTextStyles.labelTiny),
            ],
          ),
        ),
      ],
    );
  }
}
