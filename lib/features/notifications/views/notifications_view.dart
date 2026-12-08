import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/notifications/_widgets/notification_card.dart';
import 'package:vanglish/features/notifications/_widgets/notifications_header.dart';
import 'package:vanglish/features/notifications/controllers/notification_controller.dart';
import 'package:vanglish/features/notifications/models/notification_group_model.dart';
import 'package:vanglish/features/notifications/models/notification_model.dart';

/// Notification panel grouped by day (Figma "Notification Panel").
class NotificationsView extends GetView<NotificationController> {
  const NotificationsView({super.key});

  static final List<NotificationGroupModel> _skeletonGroups = [
    NotificationGroupModel(
      title: 'Today',
      items: List.generate(
        3,
        (i) => NotificationModel(
          id: 'skeleton_$i',
          type: NotificationType.requestApproved,
          createdAt: DateTime(2026),
          roomName: 'Loading room name',
        ),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Obx(
            () => NotificationsHeader(
              onMarkAllRead: controller.hasUnread ? controller.markAllRead : null,
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.fetchNotifications,
              child: Obx(() {
                final isLoading = controller.isLoading.value;
                final groups = isLoading ? _skeletonGroups : controller.groups;

                if (!isLoading && groups.isEmpty) {
                  return ListView(
                    children: [
                      SizedBox(height: 160.h),
                      Text(
                        "You're all caught up.",
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyLarge,
                      ),
                    ],
                  );
                }

                return Skeletonizer(
                  enabled: isLoading,
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(20.w, AppSpacing.lg.h, 20.w, AppSpacing.xxl.h),
                    children: [
                      for (final group in groups) ...[
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxs.w),
                          child: Text(group.title, style: AppTextStyles.sectionLabel),
                        ),
                        SizedBox(height: AppSpacing.lg.h),
                        for (final item in group.items)
                          Padding(
                            padding: EdgeInsets.only(bottom: AppSpacing.md.h),
                            child: NotificationCard(
                              item: item,
                              onJoin: () => controller.join(item),
                              onDismiss: () => controller.dismiss(item),
                              onReply: () => controller.reply(item),
                            ),
                          ),
                        SizedBox(height: AppSpacing.lg.h),
                      ],
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
