import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/dashboard/sub_features/home/_widgets/active_now_section.dart';
import 'package:vanglish/features/dashboard/_widgets/home_header.dart';
import 'package:vanglish/features/dashboard/_widgets/home_language_chips.dart';
import 'package:vanglish/features/dashboard/sub_features/home/_widgets/premium_offer_card.dart';
import 'package:vanglish/features/dashboard/_widgets/recently_visited_section.dart';
import 'package:vanglish/features/dashboard/sub_features/home/_widgets/room_feed_card.dart';
import 'package:vanglish/features/dashboard/_widgets/room_search_row.dart';
import 'package:vanglish/features/dashboard/sub_features/home/controllers/home_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/home/models/active_user_model.dart';

/// Logged-in home tab (Figma "Logged In Home").
class HomeTabView extends GetView<HomeController> {
  const HomeTabView({super.key});

  static final List<ActiveUserModel> _skeletonUsers = List.generate(
    5,
    (i) => ActiveUserModel(id: 'skeleton_$i', name: 'Name'),
  );

  static final List<RoomModel> _skeletonRooms = List.generate(
    3,
    (i) => RoomModel(
      id: 'skeleton_$i',
      title: 'Loading room title',
      description: 'Room description goes here.',
      language: 'English',
      participantCount: 9,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: 25.h);
    final horizontal = EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w);

    return RefreshIndicator(
      onRefresh: controller.fetchFeed,
      child: Obx(() {
        final isLoading = controller.isLoading.value;
        final feed = controller.feed.value;
        final rooms = isLoading ? _skeletonRooms : controller.visibleRooms;

        return ListView(
          padding: EdgeInsets.only(bottom: 120.h),
          children: [
            HomeHeader(
              avatar: feed.userAvatar,
              onNotifications: controller.openNotifications,
              onProfile: controller.openProfile,
            ),
            SizedBox(height: 15.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 7.w),
              child: PremiumOfferCard(onUpgrade: controller.onUpgrade),
            ),
            gap,
            Skeletonizer(
              enabled: isLoading,
              child: ActiveNowSection(
                users: isLoading ? _skeletonUsers : feed.activeUsers,
                onViewAll: controller.onViewAllActive,
              ),
            ),
            SizedBox(height: 6.h),
            Padding(
              padding: horizontal,
              child: Skeletonizer(
                enabled: isLoading,
                child: RecentlyVisitedSection(
                  rooms: isLoading ? _skeletonRooms : feed.recentRooms,
                  onOpen: controller.onOpenRoom,
                ),
              ),
            ),
            gap,
            Padding(
              padding: horizontal,
              child: RoomSearchRow(
                controller: controller.searchController,
                onChanged: controller.onSearchChanged,
                onCreateRoom: controller.onCreateRoom,
              ),
            ),
            gap,
            HomeLanguageChips(
              languages: HomeController.languages,
              selected: controller.selectedLanguage.value,
              onSelected: controller.selectLanguage,
            ),
            gap,
            Padding(
              padding: horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w),
                    child: Text('All Rooms', style: AppTextStyles.titleLargeStrong),
                  ),
                  SizedBox(height: AppSpacing.lg.h),
                  if (!isLoading && rooms.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.xl.h),
                      child: Text(
                        'No rooms match your search.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMedium,
                      ),
                    ),
                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      children: [
                        for (final room in rooms)
                          Padding(
                            padding: EdgeInsets.only(bottom: AppSpacing.md.h),
                            child: RoomFeedCard(
                              room: room,
                              onJoin: () => controller.onJoinRoom(room),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
