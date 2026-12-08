import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/features/report/sub_features/success/_widgets/report_success_badge.dart';
import 'package:vanglish/features/report/sub_features/success/controllers/report_success_controller.dart';

/// Figma "Report Success" (message) and "Room Reported" (room).
class ReportSuccessView extends GetView<ReportSuccessController> {
  const ReportSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) controller.goBack();
      },
      child: Scaffold(
        bottomNavigationBar: AppBottomNav(
          current: AppNavTab.myRooms,
          onSelected: controller.onNavSelected,
        ),
        body: Column(
          children: [
            AppTopBar(title: 'Success', onBack: controller.goBack, onClose: controller.goBack),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.lg.w,
                  AppSpacing.xxl.h,
                  AppSpacing.lg.w,
                  AppSpacing.lg.h,
                ),
                children: [
                  const Center(child: ReportSuccessBadge()),
                  SizedBox(height: AppSpacing.xl.h),
                  Text(
                    controller.title,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headlineStrong,
                  ),
                  SizedBox(height: AppSpacing.sm.h),
                  Text(
                    controller.message,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.textSecondary),
                  ),
                  SizedBox(height: AppSpacing.xl.h),
                  const _UnderReviewCard(),
                  SizedBox(height: AppSpacing.xl.h),
                  CustomButton(label: controller.backLabel, onPressed: controller.goBack),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UnderReviewCard extends StatelessWidget {
  const _UnderReviewCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: AppPalette.primaryLighter.withValues(alpha: 0.6),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.gavel_rounded, size: 20.r, color: AppPalette.primaryMid),
          ),
          SizedBox(width: AppSpacing.md.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Under Review', style: AppTextStyles.titleSmall),
                SizedBox(height: AppSpacing.xxs.h),
                Text(
                  'Reports typically take less than 24 hours to process. '
                  'We will notify you once a decision is made.',
                  style: AppTextStyles.bodySmall.copyWith(color: AppPalette.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
