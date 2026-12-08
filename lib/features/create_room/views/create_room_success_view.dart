import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/features/create_room/controllers/create_room_success_controller.dart';
import 'package:vanglish/features/create_room/_widgets/created_room_card.dart';

/// Figma "Create Room Step 5".
class CreateRoomSuccessView extends GetView<CreateRoomSuccessController> {
  const CreateRoomSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) controller.exit();
      },
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.center,
              colors: [AppPalette.navActiveBackground, AppPalette.background],
            ),
          ),
          child: SafeArea(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.xl.w,
                AppSpacing.xxl.h,
                AppSpacing.xl.w,
                AppSpacing.lg.h,
              ),
              children: [
                const Center(child: _Illustration()),
                SizedBox(height: AppSpacing.md.h),
                ShaderMask(
                  shaderCallback: AppPalette.titleGradient.createShader,
                  child: Text(
                    'Congratulations!',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headlineLarge.copyWith(
                      color: AppPalette.onPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.xxs.h),
                Text(
                  'Your community is ready to join.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyLarge.copyWith(color: AppPalette.textSecondary),
                ),
                SizedBox(height: AppSpacing.lg.h),
                CreatedRoomCard(room: controller.room),
                SizedBox(height: AppSpacing.lg.h),
                CustomButton(label: 'Go to Room', onPressed: controller.goToRoom),
                SizedBox(height: AppSpacing.md.h),
                CustomButton(
                  label: 'Share with Friends',
                  variant: CustomButtonVariant.secondary,
                  backgroundColor: AppPalette.surface,
                  onPressed: controller.shareWithFriends,
                  leading: Icon(Icons.share_outlined, size: 18.r, color: AppPalette.primaryMid),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Open book on a lavender disc, standing in for the Figma artwork.
class _Illustration extends StatelessWidget {
  const _Illustration();

  @override
  Widget build(BuildContext context) {
    final size = 160.r;
    return SizedBox(
      width: size + 40.r,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: AppPalette.primaryLighter.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
          ),
          Icon(Icons.auto_stories_rounded, size: 96.r, color: AppPalette.primaryDeep),
          Positioned(
            left: 8.r,
            top: 24.r,
            child: Icon(Icons.translate_rounded, size: 28.r, color: AppPalette.primaryMid),
          ),
          Positioned(
            right: 12.r,
            bottom: 16.r,
            child: Icon(Icons.edit_note_rounded, size: 32.r, color: AppPalette.violet),
          ),
        ],
      ),
    );
  }
}
