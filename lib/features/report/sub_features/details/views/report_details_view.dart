import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/features/report/sub_features/details/_widgets/report_category_card.dart';
import 'package:vanglish/features/report/sub_features/details/_widgets/report_info_chip.dart';
import 'package:vanglish/features/report/sub_features/details/_widgets/report_tips_card.dart';
import 'package:vanglish/features/report/sub_features/details/controllers/report_details_controller.dart';

/// Figma "Write Report Details".
class ReportDetailsView extends GetView<ReportDetailsController> {
  const ReportDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(title: 'Report Details', onClose: controller.close),
          Expanded(
            child: FormBuilder(
              key: controller.formKey,
              child: ListView(
                padding: EdgeInsets.all(AppSpacing.lg.r),
                children: [
                  ReportCategoryCard(category: controller.draft.category),
                  SizedBox(height: AppSpacing.lg.h),
                  Text('Additional Details', style: AppTextStyles.titleMedium),
                  SizedBox(height: AppSpacing.sm.h),
                  const _DetailsField(),
                  SizedBox(height: AppSpacing.lg.h),
                  const ReportTipsCard(),
                  SizedBox(height: AppSpacing.md.h),
                  const Row(
                    children: [
                      Expanded(
                        child: ReportInfoChip(
                          icon: Icons.lock_outline_rounded,
                          eyebrow: 'PRIVACY FOCUS',
                          label: 'Anonymous reporting',
                        ),
                      ),
                      SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: ReportInfoChip(
                          icon: Icons.bolt_rounded,
                          eyebrow: 'FAST REVIEW',
                          label: '24h average response',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.xl.h),
                  Obx(
                    () => CustomButton(
                      label: 'Submit Report',
                      isLoading: controller.isSubmitting.value,
                      onPressed: controller.submit,
                      trailing: Icon(Icons.send_rounded, size: 18.r, color: AppPalette.onPrimary),
                    ),
                  ),
                  SizedBox(height: AppSpacing.sm.h),
                  Text(
                    'By submitting, you confirm this report follows our Community Guidelines.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyTiny.copyWith(color: AppPalette.textHint),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailsField extends StatelessWidget {
  const _DetailsField();

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg.r),
      borderSide: BorderSide.none,
    );
    return FormBuilderTextField(
      name: ReportDetailsFields.details,
      minLines: 5,
      maxLines: 8,
      maxLength: ReportDetailsController.maxLength,
      textCapitalization: TextCapitalization.sentences,
      validator: FormBuilderValidators.maxLength(ReportDetailsController.maxLength),
      style: AppTextStyles.bodyMedium.copyWith(color: AppPalette.textPrimary),
      decoration: InputDecoration(
        hintText: 'Describe what happened, the more detail the better...',
        hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppPalette.textHint),
        filled: true,
        fillColor: AppPalette.surface,
        contentPadding: EdgeInsets.all(AppSpacing.md.r),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(borderSide: const BorderSide(color: AppPalette.primaryMid)),
      ),
    );
  }
}
