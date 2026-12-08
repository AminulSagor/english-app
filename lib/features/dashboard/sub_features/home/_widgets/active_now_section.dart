import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/features/dashboard/_widgets/home_section_header.dart';
import 'package:vanglish/features/dashboard/sub_features/home/models/active_user_model.dart';

/// "Active Now" strip of online people.
class ActiveNowSection extends StatelessWidget {
  const ActiveNowSection({required this.users, required this.onViewAll, super.key});

  final List<ActiveUserModel> users;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.xl.w),
          child: HomeSectionHeader(
            title: 'Active Now',
            action: GestureDetector(
              onTap: onViewAll,
              child: Text(
                'View All',
                style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.primaryMid),
              ),
            ),
          ),
        ),
        SizedBox(height: AppSpacing.md.h),
        SizedBox(
          height: 92.r,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.xl.w),
            itemCount: users.length,
            separatorBuilder: (_, _) => SizedBox(width: AppSpacing.md.w),
            itemBuilder: (_, index) => _ActiveUser(user: users[index]),
          ),
        ),
      ],
    );
  }
}

class _ActiveUser extends StatelessWidget {
  const _ActiveUser({required this.user});

  final ActiveUserModel user;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              padding: EdgeInsets.all(AppSpacing.xxs.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppPalette.primaryMid, width: 2),
              ),
              child: AppAvatar(image: user.avatar, size: 52),
            ),
            if (user.isOnline)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 16.r,
                  height: 16.r,
                  decoration: BoxDecoration(
                    color: AppPalette.online,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppPalette.surface, width: 2),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: AppSpacing.xs.r),
        Text(user.name, style: AppTextStyles.bodyTiny),
      ],
    );
  }
}
