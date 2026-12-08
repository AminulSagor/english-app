import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_search_field.dart';
import 'package:vanglish/features/create_room/controllers/create_room_controller.dart';
import 'package:vanglish/features/create_room/_widgets/step_heading.dart';
import 'package:vanglish/features/create_room/_widgets/topic_card.dart';

/// Step 2: "What will we talk about?".
class TopicStep extends GetView<CreateRoomController> {
  const TopicStep({super.key});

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
          title: 'What will we talk about?',
          subtitle: 'Enter a topic name or choose from the popular ones below.',
        ),
        SizedBox(height: AppSpacing.lg.h),
        AppSearchField(
          hint: 'Search or enter a new topic',
          fillColor: AppPalette.surfaceHighest,
          onChanged: controller.onTopicQueryChanged,
        ),
        SizedBox(height: AppSpacing.lg.h),
        Obx(() {
          final topics = controller.visibleTopics;
          final typed = controller.topicQuery.value.trim();
          final selected = controller.selectedTopic.value;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (typed.isNotEmpty && topics.isEmpty) _CustomTopicNote(topic: typed),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: AppSpacing.md.h,
                crossAxisSpacing: AppSpacing.md.w,
                childAspectRatio: 1.18,
                children: [
                  for (final topic in topics)
                    TopicCard(
                      topic: topic,
                      isSelected: topic == selected,
                      onTap: () => controller.selectTopic(topic),
                    ),
                ],
              ),
            ],
          );
        }),
      ],
    );
  }
}

class _CustomTopicNote extends StatelessWidget {
  const _CustomTopicNote({required this.topic});

  final String topic;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md.r),
      decoration: BoxDecoration(
        color: AppPalette.navActiveBackground,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
        border: Border.all(color: AppPalette.primaryMid, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(Icons.add_circle_outline_rounded, size: 22.r, color: AppPalette.primaryMid),
          SizedBox(width: AppSpacing.sm.w),
          Expanded(
            child: Text(
              'New topic: "$topic"',
              style: AppTextStyles.titleSmall.copyWith(color: AppPalette.primaryDeep),
            ),
          ),
        ],
      ),
    );
  }
}
