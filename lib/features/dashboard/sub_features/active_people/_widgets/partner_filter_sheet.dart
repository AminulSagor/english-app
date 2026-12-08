import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/location_data.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_dropdown.dart';
import 'package:vanglish/core/widgets/custom_button.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/controllers/active_people_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_filter_model.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_model.dart';

/// Figma "Filter Partners" bottom sheet.
class PartnerFilterSheet extends StatelessWidget {
  const PartnerFilterSheet({required this.controller, super.key});

  final ActivePeopleController controller;

  @override
  Widget build(BuildContext context) {
    final section = AppTextStyles.labelCaps.copyWith(color: AppPalette.primaryMid);
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.card.r)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg.w,
            AppSpacing.lg.h,
            AppSpacing.lg.w,
            AppSpacing.lg.h,
          ),
          child: Obx(() {
            final draft = controller.draft.value;
            final hasDivisions = LocationData.hasDivisions(draft.country);
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text('Filter Partners', style: AppTextStyles.titleLarge)),
                    TextButton(onPressed: controller.resetFilters, child: const Text('Reset')),
                    IconButton(
                      onPressed: Get.back<void>,
                      tooltip: 'Close',
                      style: IconButton.styleFrom(backgroundColor: AppPalette.surfaceHighest),
                      icon: Icon(Icons.close_rounded, size: 18.r, color: AppPalette.textSecondary),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.md.h),
                Text('LOCATION', style: section),
                SizedBox(height: AppSpacing.sm.h),
                AppDropdown(
                  label: 'Country',
                  hint: 'Any country',
                  items: LocationData.countries,
                  value: draft.country,
                  onChanged: controller.setCountry,
                ),
                if (hasDivisions) ...[
                  SizedBox(height: AppSpacing.sm.h),
                  Row(
                    children: [
                      Expanded(
                        child: AppDropdown(
                          label: 'Division',
                          hint: 'Any',
                          items: LocationData.divisions,
                          value: draft.division,
                          onChanged: controller.setDivision,
                        ),
                      ),
                      SizedBox(width: AppSpacing.sm.w),
                      Expanded(
                        child: AppDropdown(
                          label: 'District',
                          hint: 'Any',
                          items: LocationData.districtsOf(draft.division),
                          value: draft.district,
                          onChanged: controller.setDistrict,
                        ),
                      ),
                    ],
                  ),
                ],
                SizedBox(height: AppSpacing.lg.h),
                Text('GENDER', style: section),
                SizedBox(height: AppSpacing.sm.h),
                Row(
                  children: [
                    for (final gender in Gender.values) ...[
                      _GenderChip(
                        label: gender.label,
                        isSelected: draft.gender == gender,
                        onTap: () => controller.setGender(gender),
                      ),
                      SizedBox(width: AppSpacing.xs.w),
                    ],
                  ],
                ),
                SizedBox(height: AppSpacing.lg.h),
                Row(
                  children: [
                    Text('AGE RANGE', style: section),
                    const Spacer(),
                    Text(
                      '${draft.minAge} - ${draft.maxAge}'
                      '${draft.maxAge == PartnerFilterModel.maxAllowedAge ? '+' : ''}',
                      style: AppTextStyles.titleSmall.copyWith(color: AppPalette.primaryMid),
                    ),
                  ],
                ),
                RangeSlider(
                  values: RangeValues(draft.minAge.toDouble(), draft.maxAge.toDouble()),
                  min: PartnerFilterModel.minAllowedAge.toDouble(),
                  max: PartnerFilterModel.maxAllowedAge.toDouble(),
                  divisions: PartnerFilterModel.maxAllowedAge - PartnerFilterModel.minAllowedAge,
                  activeColor: AppPalette.primaryMid,
                  inactiveColor: AppPalette.primaryLighter,
                  onChanged: (range) =>
                      controller.setAgeRange(range.start.round(), range.end.round()),
                ),
                SizedBox(height: AppSpacing.md.h),
                CustomButton(label: 'Apply Filters', onPressed: controller.applyFilters),
              ],
            );
          }),
        ),
      ),
    );
  }
}

class _GenderChip extends StatelessWidget {
  const _GenderChip({required this.label, required this.isSelected, required this.onTap});

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.full);
    return Material(
      color: isSelected ? AppPalette.primaryMid : AppPalette.surfaceHighest,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.xs.h),
          child: Text(
            label,
            style: AppTextStyles.labelTiny.copyWith(
              color: isSelected ? AppPalette.onPrimary : AppPalette.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
