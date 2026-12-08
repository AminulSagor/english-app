import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/widgets/app_avatar.dart';
import 'package:vanglish/core/widgets/app_logo.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';

/// Glass top bar: logo, notifications bell and profile photo.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.avatar,
    required this.onNotifications,
    required this.onProfile,
    super.key,
  });

  final String? avatar;
  final VoidCallback onNotifications;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppPalette.glass,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(AppRadius.card.r)),
        boxShadow: const [
          BoxShadow(color: AppPalette.cardShadow, offset: Offset(0, 24), blurRadius: 40),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 58.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.xl.w),
            child: Row(
              children: [
                const AppLogo(size: 40),
                const Spacer(),
                IconButton(
                  onPressed: onNotifications,
                  tooltip: 'Notifications',
                  icon: const AppSvgIcon(AppIcons.bell, width: 16, height: 20),
                ),
                SizedBox(width: AppSpacing.xs.w),
                Semantics(
                  button: true,
                  label: 'Profile',
                  child: GestureDetector(
                    onTap: onProfile,
                    child: Container(
                      padding: EdgeInsets.all(2.r),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppPalette.primaryMid, width: 2),
                      ),
                      child: AppAvatar(image: avatar, size: 32),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
