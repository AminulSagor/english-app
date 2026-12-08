import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/create_room/controllers/create_room_controller.dart';
import 'package:vanglish/features/create_room/_widgets/step_heading.dart';
import 'package:vanglish/features/create_room/_widgets/topic_card.dart';

/// Step 4: "Ready to go live?" summary.
class ReviewStep extends GetView<CreateRoomController> {
  const ReviewStep({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg.w,
        AppSpacing.lg.h,
        AppSpacing.lg.w,
        AppSpacing.xl.h,
      ),
      children: [
        const StepHeading(
          title: 'Ready to go live?',
          subtitle: 'Your room is configured and ready for the community to join the conversation.',
        ),
        SizedBox(height: AppSpacing.lg.h),
        Obx(
          () => Container(
            padding: EdgeInsets.all(AppSpacing.xl.r),
            decoration: BoxDecoration(
              color: AppPalette.surface,
              borderRadius: BorderRadius.circular(AppRadius.card.r),
              boxShadow: const [
                BoxShadow(color: AppPalette.cardShadow, blurRadius: 40, offset: Offset(0, 16)),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 72.r,
                  height: 72.r,
                  decoration: BoxDecoration(
                    color: AppPalette.navActiveBackground,
                    borderRadius: BorderRadius.circular(AppRadius.md.r),
                  ),
                  child: Icon(
                    controller.selectedTopic.value?.icon ?? Icons.tag_rounded,
                    size: 32.r,
                    color: AppPalette.primaryMid,
                  ),
                ),
                SizedBox(height: AppSpacing.md.h),
                Text(
                  controller.roomName.value,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.titleLargeStrong,
                ),
                SizedBox(height: AppSpacing.md.h),
                _SummaryRow(
                  icon: Icons.tag_rounded,
                  label: 'Topic',
                  value: controller.topicHashtag,
                ),
                _SummaryRow(
                  icon: Icons.bar_chart_rounded,
                  label: 'Skill Level',
                  value: controller.skillLevel.value.label,
                ),
                _SummaryRow(
                  icon: controller.isPrivate.value
                      ? Icons.lock_outline_rounded
                      : Icons.lock_open_rounded,
                  label: 'Privacy',
                  value: controller.isPrivate.value ? 'Private' : 'Public',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: AppSpacing.sm.h),
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.sm.h),
      decoration: BoxDecoration(
        color: AppPalette.surfaceHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppRadius.md.r),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20.r, color: AppPalette.primaryMid),
          SizedBox(width: AppSpacing.xs.w),
          Text(
            label,
            style: AppTextStyles.bodyMediumStrong.copyWith(color: AppPalette.textPrimary),
          ),
          SizedBox(width: AppSpacing.sm.w),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.titleSmall.copyWith(color: AppPalette.primaryMid),
            ),
          ),
        ],
      ),
    );
  }
}
