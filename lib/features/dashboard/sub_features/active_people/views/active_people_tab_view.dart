import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_search_field.dart';
import 'package:vanglish/core/widgets/count_pill.dart';
import 'package:vanglish/features/dashboard/_widgets/home_header.dart';
import 'package:vanglish/features/dashboard/_widgets/home_language_chips.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/_widgets/partner_card.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/controllers/active_people_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/active_people/models/partner_model.dart';

/// Figma "Active People".
class ActivePeopleTabView extends GetView<ActivePeopleController> {
  const ActivePeopleTabView({super.key});

  static final List<PartnerModel> _skeleton = List.generate(
    3,
    (i) => PartnerModel(id: 'skeleton_$i', name: 'Partner name', languages: const ['English']),
  );

  @override
  Widget build(BuildContext context) {
    final horizontal = EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w);
    return RefreshIndicator(
      onRefresh: controller.fetchPeople,
      child: Obx(() {
        final isLoading = controller.isLoading.value;
        final partners = isLoading ? _skeleton : controller.visiblePartners;
        return ListView(
          padding: EdgeInsets.only(bottom: 120.h),
          children: [
            HomeHeader(
              avatar: controller.userAvatar,
              onNotifications: controller.openNotifications,
              onProfile: controller.openProfile,
            ),
            SizedBox(height: AppSpacing.lg.h),
            Padding(
              padding: horizontal,
              child: Row(
                children: [
                  Expanded(
                    child: AppSearchField(
                      hint: 'Search language partner',
                      fillColor: AppPalette.surfaceHighest,
                      onChanged: controller.onSearchChanged,
                    ),
                  ),
                  SizedBox(width: AppSpacing.sm.w),
                  _FilterButton(
                    isActive: !controller.filter.value.isEmpty,
                    onTap: controller.openFilters,
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.md.h),
            HomeLanguageChips(
              languages: ActivePeopleController.languages,
              selected: controller.selectedLanguage.value,
              onSelected: controller.selectLanguage,
            ),
            SizedBox(height: AppSpacing.lg.h),
            Padding(
              padding: horizontal,
              child: Row(
                children: [
                  Text('Active People', style: AppTextStyles.titleButton),
                  const Spacer(),
                  if (!isLoading) CountPill(label: '${controller.people.value.onlineCount} Online'),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.md.h),
            if (!isLoading && partners.isEmpty)
              Padding(
                padding: EdgeInsets.only(top: AppSpacing.xl.h),
                child: Text(
                  'No partners match your filters.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium,
                ),
              ),
            Skeletonizer(
              enabled: isLoading,
              child: Padding(
                padding: horizontal,
                child: Column(
                  children: [
                    for (final partner in partners)
                      Padding(
                        padding: EdgeInsets.only(bottom: AppSpacing.md.h),
                        child: PartnerCard(
                          partner: partner,
                          onSayHi: () => controller.sayHi(partner),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.isActive, required this.onTap});

  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Filter partners',
      child: Material(
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          width: 48.r,
          height: 48.r,
          decoration: BoxDecoration(
            gradient: AppPalette.primaryDiagonalGradient,
            shape: BoxShape.circle,
            border: isActive ? Border.all(color: AppPalette.primaryLighter, width: 3) : null,
          ),
          child: InkWell(
            onTap: onTap,
            child: Icon(Icons.tune_rounded, size: 22.r, color: AppPalette.onPrimary),
          ),
        ),
      ),
    );
  }
}
