import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_svg_icon.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/core/widgets/glow_blob.dart';
import 'package:vanglish/features/auth/sub_features/signup/controllers/registration_success_controller.dart';

/// Figma "Registration Completion Screen".
class RegistrationSuccessView extends GetView<RegistrationSuccessController> {
  const RegistrationSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              onPressed: controller.close,
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              icon: const AppSvgIcon(AppIcons.close, width: 14, height: 14),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.lg.w,
                  AppSpacing.xl.h,
                  AppSpacing.lg.w,
                  AppSpacing.xxl.h,
                ),
                child: Column(
                  children: [
                    const _CelebrationArt(),
                    SizedBox(height: 48.h),
                    Text(
                      'Registration\nSuccessful!',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.hero.copyWith(color: AppPalette.primaryDeep),
                    ),
                    SizedBox(height: 39.h),
                    Text(
                      "Your account has been created. You're ready to start practicing with "
                      'language enthusiasts around the world.',
                      style: AppTextStyles.bodyXLarge.copyWith(height: 29.25 / 18),
                    ),
                    SizedBox(height: 64.h),
                    CustomButton(label: 'Start Learning', onPressed: controller.startLearning),
                    SizedBox(height: AppSpacing.lg.h),
                    CustomButton(
                      label: 'Explore Rooms',
                      variant: CustomButtonVariant.text,
                      onPressed: controller.exploreRooms,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CelebrationArt extends StatelessWidget {
  const _CelebrationArt();

  static const double _tilt = 12 * math.pi / 180;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 288.r,
      height: 288.r,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            width: 316.r,
            height: 316.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppPalette.primaryMid.withValues(alpha: 0.1), width: 4),
            ),
          ),
          Container(
            width: 360.r,
            height: 360.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppPalette.primaryMid.withValues(alpha: 0.05)),
            ),
          ),
          GlowBlob(size: 320, color: AppPalette.glow),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill.r),
            child: Image.asset(
              AppImages.registrationSuccess,
              width: 288.r,
              height: 288.r,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: -16.r,
            right: -16.r,
            child: const _FloatingIcon(
              size: 64,
              angle: _tilt,
              icon: AppIcons.celebrate,
              iconSize: 27,
            ),
          ),
          Positioned(
            bottom: -24.r,
            left: -24.r,
            child: const _FloatingIcon(size: 80, angle: -_tilt, icon: AppIcons.globe, iconSize: 30),
          ),
        ],
      ),
    );
  }
}

class _FloatingIcon extends StatelessWidget {
  const _FloatingIcon({
    required this.size,
    required this.angle,
    required this.icon,
    required this.iconSize,
  });

  final double size;
  final double angle;
  final String icon;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: Container(
        width: size.r,
        height: size.r,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppPalette.glass,
          boxShadow: [
            BoxShadow(
              color: AppPalette.shadowSoft,
              offset: Offset(0, 10),
              blurRadius: 15,
              spreadRadius: -3,
            ),
          ],
        ),
        child: AppSvgIcon(icon, width: iconSize, height: iconSize),
      ),
    );
  }
}
