import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/features/dashboard/_widgets/home_header.dart';
import 'package:vanglish/features/dashboard/_widgets/home_language_chips.dart';
import 'package:vanglish/features/dashboard/_widgets/recently_visited_section.dart';
import 'package:vanglish/features/dashboard/_widgets/room_search_row.dart';
import 'package:vanglish/features/dashboard/sub_features/my_rooms/_widgets/my_room_card.dart';
import 'package:vanglish/features/dashboard/sub_features/my_rooms/controllers/my_rooms_controller.dart';

/// "My Rooms" tab (Figma "Room List View").
class MyRoomsTabView extends GetView<MyRoomsController> {
  const MyRoomsTabView({super.key});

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
    final horizontal = EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w);
    final gap = SizedBox(height: AppSpacing.lg.h);

    return RefreshIndicator(
      onRefresh: controller.fetchRooms,
      child: Obx(() {
        final isLoading = controller.isLoading.value;
        final rooms = isLoading ? _skeletonRooms : controller.visibleRooms;

        return ListView(
          padding: EdgeInsets.only(bottom: 120.h),
          children: [
            HomeHeader(
              avatar: controller.userAvatar,
              onNotifications: controller.openNotifications,
              onProfile: controller.openProfile,
            ),
            gap,
            Padding(
              padding: horizontal,
              child: Skeletonizer(
                enabled: isLoading,
                child: RecentlyVisitedSection(
                  rooms: isLoading ? _skeletonRooms : controller.recentRooms,
                  onOpen: controller.onOpenRoom,
                ),
              ),
            ),
            gap,
            Padding(
              padding: horizontal,
              child: _MyRoomsSearch(key: ObjectKey(controller), rooms: controller),
            ),
            gap,
            HomeLanguageChips(
              languages: MyRoomsController.languages,
              selected: controller.selectedLanguage.value,
              onSelected: controller.selectLanguage,
            ),
            SizedBox(height: AppSpacing.md.h),
            Padding(
              padding: horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxs.w),
                    child: Text('All Rooms', style: AppTextStyles.titleButton),
                  ),
                  SizedBox(height: AppSpacing.md.h),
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
                            child: MyRoomCard(
                              room: room,
                              isJoining: controller.joiningIds.contains(room.id),
                              onJoin: () => controller.onJoinRoom(room),
                              onOpen: () => controller.onOpenRoom(room),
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

class _MyRoomsSearch extends StatefulWidget {
  const _MyRoomsSearch({required this.rooms, super.key});

  final MyRoomsController rooms;

  @override
  State<_MyRoomsSearch> createState() => _MyRoomsSearchState();
}

class _MyRoomsSearchState extends State<_MyRoomsSearch> {
  late final _search = TextEditingController(text: widget.rooms.searchQuery.value);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RoomSearchRow(
    controller: _search,
    onChanged: widget.rooms.onSearchChanged,
    onCreateRoom: widget.rooms.onCreateRoom,
  );
}
