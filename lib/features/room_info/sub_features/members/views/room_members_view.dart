import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/core/widgets/app_search_field.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/core/widgets/count_pill.dart';
import 'package:vanglish/features/room_info/sub_features/members/_widgets/member_tile.dart';
import 'package:vanglish/features/room_info/sub_features/members/controllers/room_members_controller.dart';

/// All members of a room (Figma "See all member list").
class RoomMembersView extends GetView<RoomMembersController> {
  const RoomMembersView({super.key});

  static final List<MemberModel> _skeleton = List.generate(
    5,
    (i) => MemberModel(id: 'skeleton_$i', name: 'Member name'),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        current: AppNavTab.myRooms,
        onSelected: controller.onNavSelected,
      ),
      body: Column(
        children: [
          const AppTopBar(title: 'Member List'),
          Expanded(
            child: Obx(() {
              final isLoading = controller.isLoading.value;
              final members = isLoading ? _skeleton : controller.visibleMembers;
              return ListView(
                padding: EdgeInsets.all(AppSpacing.lg.r),
                children: [
                  AppSearchField(
                    hint: 'Search community members...',
                    onChanged: controller.onSearchChanged,
                  ),
                  SizedBox(height: AppSpacing.lg.h),
                  Row(
                    children: [
                      Text('Community Hub', style: AppTextStyles.titleButton),
                      const Spacer(),
                      CountPill(
                        label: '${controller.onlineCount}/${controller.room.capacity}  Active',
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      children: [
                        for (final member in members)
                          Padding(
                            padding: EdgeInsets.only(bottom: AppSpacing.md.h),
                            child: MemberTile(
                              member: member,
                              onMenu: () => controller.openMemberMenu(member),
                              onMessage: () => controller.messageMember(member),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}
