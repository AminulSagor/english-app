import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';

/// White card with topic, skill level and tag pills.
class RoomTopicCard extends StatelessWidget {
  const RoomTopicCard({
    required this.topic,
    required this.skillLevel,
    required this.tags,
    super.key,
  });

  final String topic;
  final String skillLevel;
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    final caption = AppTextStyles.caption.copyWith(color: AppPalette.primaryMid, letterSpacing: 1);
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.r),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppRadius.card.r),
        boxShadow: const [
          BoxShadow(color: AppPalette.feedShadow, offset: Offset(0, 12), blurRadius: 24),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('TOPIC', style: caption),
          SizedBox(height: AppSpacing.xs.h),
          Text(topic, style: AppTextStyles.bodyXLarge.copyWith(color: AppPalette.textPrimary)),
          SizedBox(height: AppSpacing.md.h),
          Text('SKILL LEVEL', style: caption),
          SizedBox(height: AppSpacing.xxs.h),
          Text(skillLevel, style: AppTextStyles.titleButton),
          Divider(height: AppSpacing.xl.h),
          Wrap(
            spacing: AppSpacing.xs.w,
            runSpacing: AppSpacing.xs.h,
            children: [
              for (final tag in tags)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppPalette.primaryLighter.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text(
                    tag,
                    style: AppTextStyles.caption.copyWith(
                      color: AppPalette.tagTextMid,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
