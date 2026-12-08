import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/features/room_info/sub_features/details/_widgets/participant_tile.dart';
import 'package:vanglish/features/room_info/sub_features/details/_widgets/pending_approvals_card.dart';
import 'package:vanglish/features/room_info/sub_features/details/_widgets/room_danger_actions.dart';
import 'package:vanglish/features/room_info/sub_features/details/_widgets/room_info_tabs.dart';
import 'package:vanglish/features/room_info/sub_features/details/_widgets/room_profile_header.dart';
import 'package:vanglish/features/room_info/sub_features/details/_widgets/room_topic_card.dart';
import 'package:vanglish/features/room_info/sub_features/details/controllers/room_details_controller.dart';

/// Room profile (Figma "Room Info").
class RoomDetailsView extends GetView<RoomDetailsController> {
  const RoomDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        current: AppNavTab.myRooms,
        onSelected: controller.onNavSelected,
      ),
      body: Column(
        children: [
          const AppTopBar(title: 'Room Details'),
          Expanded(
            child: Obx(() {
              final isLoading = controller.isLoading.value;
              final details = controller.details.value;
              final gap = SizedBox(height: AppSpacing.lg.h);

              return Skeletonizer(
                enabled: isLoading,
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.lg.w,
                    AppSpacing.lg.h,
                    AppSpacing.lg.w,
                    AppSpacing.xl.h,
                  ),
                  children: [
                    RoomProfileHeader(
                      title: controller.room.title,
                      hostName: isLoading ? 'Host name' : details.hostName,
                      roomCode: isLoading ? '000-000' : details.roomCode,
                      image: controller.room.coverImage,
                    ),
                    gap,
                    RoomTopicCard(
                      topic: isLoading ? 'Room topic goes here' : details.topic,
                      skillLevel: isLoading ? 'Level' : details.skillLevel,
                      tags: isLoading ? const ['Tag', 'Tag'] : details.tags,
                    ),
                    if (details.isHost && details.pendingRequests > 0) ...[
                      gap,
                      PendingApprovalsCard(
                        count: details.pendingRequests,
                        onReview: controller.reviewRequests,
                      ),
                    ],
                    gap,
                    RoomInfoTabs(
                      selected: controller.selectedTab.value,
                      onSelected: controller.selectTab,
                    ),
                    gap,
                    if (controller.selectedTab.value == RoomInfoTab.members) ...[
                      Row(
                        children: [
                          Text(
                            'Participants (${details.participantCount})',
                            style: AppTextStyles.titleMedium,
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: controller.openAllMembers,
                            child: Text(
                              'See All',
                              style: AppTextStyles.titleSmall.copyWith(
                                color: AppPalette.primaryMid,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.sm.h),
                      for (final member in details.participants)
                        Padding(
                          padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
                          child: ParticipantTile(
                            member: member,
                            onMessage: () => controller.messageMember(member),
                          ),
                        ),
                    ] else
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.xl.h),
                        child: Text(
                          'Nothing shared yet.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                    SizedBox(height: AppSpacing.xl.h),
                    RoomDangerActions(
                      onReport: controller.reportRoom,
                      onLeave: controller.confirmLeave,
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
