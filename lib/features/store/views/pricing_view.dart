import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/features/store/_widgets/plan_card.dart';
import 'package:vanglish/features/store/controllers/pricing_controller.dart';

/// Figma "Pricing Plans".
class PricingView extends GetView<PricingController> {
  const PricingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: 'Pricing Plans',
            trailing: Container(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppPalette.navActiveBackground,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Text(
                'BDT',
                style: AppTextStyles.labelSmall.copyWith(color: AppPalette.primaryMid),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              final loading = controller.isLoading.value;
              final plans = controller.visiblePlans;
              return Skeletonizer(
                enabled: loading,
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontal.w,
                    AppSpacing.lg.h,
                    AppSpacing.screenHorizontal.w,
                    AppSpacing.xl.h,
                  ),
                  children: [
                    Text('Choose your studio plan', style: AppTextStyles.headlineMedium),
                    SizedBox(height: AppSpacing.xs.h),
                    Text(
                      'Purchased minutes never expire and remain available until fully used.',
                      style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.textSecondary),
                    ),
                    SizedBox(height: AppSpacing.lg.h),
                    for (final plan in plans)
                      Padding(
                        padding: EdgeInsets.only(bottom: AppSpacing.md.h),
                        child: PlanCard(plan: plan, onChoose: () => controller.choose(plan)),
                      ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
