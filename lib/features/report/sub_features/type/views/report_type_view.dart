import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/features/report/models/report_category.dart';
import 'package:vanglish/features/report/sub_features/type/_widgets/report_category_tile.dart';
import 'package:vanglish/features/report/sub_features/type/controllers/report_type_controller.dart';

/// Figma "Report Screen".
class ReportTypeView extends GetView<ReportTypeController> {
  const ReportTypeView({super.key});

  @override
  Widget build(BuildContext context) {
    final subject = controller.args.target == ReportTarget.room ? 'this room' : 'this message';
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(title: 'Report Issue', onClose: controller.close),
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(AppSpacing.lg.r),
              children: [
                Text('Select Report Type', style: AppTextStyles.headlineMedium),
                SizedBox(height: AppSpacing.xs.h),
                Text(
                  'Tell us what is wrong with $subject. '
                  'Your report is anonymous and helps keep the community safe.',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.textSecondary),
                ),
                SizedBox(height: AppSpacing.lg.h),
                Obx(
                  () => Column(
                    children: [
                      for (final category in ReportCategory.values)
                        Padding(
                          padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
                          child: ReportCategoryTile(
                            category: category,
                            isSelected: controller.selected.value == category,
                            onTap: () => controller.select(category),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            minimum: EdgeInsets.fromLTRB(
              AppSpacing.lg.w,
              AppSpacing.xs.h,
              AppSpacing.lg.w,
              AppSpacing.lg.h,
            ),
            child: CustomButton(
              label: 'Report',
              onPressed: controller.continueToDetails,
              leading: Icon(Icons.flag_rounded, size: 20.r, color: AppPalette.onPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
