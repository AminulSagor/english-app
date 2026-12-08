import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/live_room_card.dart';
import 'package:vanglish/features/guest/_widgets/guest_header.dart';
import 'package:vanglish/features/guest/_widgets/join_banner.dart';
import 'package:vanglish/features/guest/_widgets/language_filter_chips.dart';
import 'package:vanglish/features/guest/controllers/guest_home_controller.dart';

/// Logged-out home (Figma "Logged out View").
class GuestHomeView extends GetView<GuestHomeController> {
  const GuestHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            GuestHeader(onLogin: controller.goToLogin),
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.fetchRooms,
                child: ListView(
                  padding: EdgeInsets.only(top: AppSpacing.xl.h, bottom: AppSpacing.xxl.h),
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w),
                      child: JoinBanner(onCreateAccount: controller.goToSignup),
                    ),
                    SizedBox(height: AppSpacing.md.h),
                    Obx(
                      () => LanguageFilterChips(
                        languages: GuestHomeController.languages,
                        selected: controller.selectedLanguage.value,
                        onSelected: controller.selectLanguage,
                      ),
                    ),
                    SizedBox(height: AppSpacing.md.h),
                    const _LiveRoomsSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LiveRoomsSection extends GetView<GuestHomeController> {
  const _LiveRoomsSection();

  static final List<RoomModel> _skeletonRooms = List.generate(
    3,
    (i) => RoomModel(
      id: 'skeleton_$i',
      title: 'Loading room title here',
      language: 'English',
      participantCount: 99,
      participantAvatars: MockImages.avatars.sublist(0, 2),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w),
      child: Obx(() {
        final isLoading = controller.isLoading.value;
        final rooms = isLoading ? _skeletonRooms : controller.visibleRooms;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _LiveNowHeader(count: controller.rooms.length),
            SizedBox(height: AppSpacing.lg.h),
            if (!isLoading && rooms.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xl.h),
                child: Text(
                  'No live rooms in this language right now.',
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
                      padding: EdgeInsets.only(bottom: AppSpacing.lg.h),
                      child: LiveRoomCard(room: room, onJoin: () => controller.onJoinRoom(room)),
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

class _LiveNowHeader extends StatelessWidget {
  const _LiveNowHeader({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8.r,
          height: 8.r,
          decoration: const BoxDecoration(shape: BoxShape.circle, color: AppPalette.live),
        ),
        SizedBox(width: AppSpacing.xs.w),
        Text('Live Now', style: AppTextStyles.titleLarge.copyWith(letterSpacing: -0.5)),
        const Spacer(),
        Text('$count ACTIVE ROOMS', style: AppTextStyles.labelCaps),
      ],
    );
  }
}
