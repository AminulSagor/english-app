import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_tag.dart';
import 'package:vanglish/features/room_call/models/room_call_model.dart';
import 'package:vanglish/features/room_call/sub_features/call/_widgets/call_chat_toast.dart';
import 'package:vanglish/features/room_call/sub_features/call/_widgets/call_controls_bar.dart';
import 'package:vanglish/features/room_call/sub_features/call/_widgets/call_header.dart';
import 'package:vanglish/features/room_call/sub_features/call/_widgets/call_video_tile.dart';
import 'package:vanglish/features/room_call/sub_features/call/_widgets/screen_share_panel.dart';
import 'package:vanglish/features/room_call/sub_features/call/controllers/room_call_controller.dart';

/// Figma "Room Call Screen" and "Screen Sharing".
class RoomCallView extends GetView<RoomCallController> {
  const RoomCallView({super.key});

  static final RoomCallModel _skeleton = RoomCallModel(
    totalParticipants: 4,
    participants: List.generate(4, (i) => MemberModel(id: 'skeleton_$i', name: 'Speaker')),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          final isLoading = controller.isLoading.value;
          final call = isLoading ? _skeleton : controller.call.value;
          final sharing = controller.isSharingScreen.value;
          return Column(
            children: [
              CallHeader(
                title: controller.room.title,
                participantCount: call.totalParticipants,
                capacity: controller.room.capacity,
                onInfo: controller.openOptions,
              ),
              Expanded(
                child: Stack(
                  children: [
                    Skeletonizer(
                      enabled: isLoading,
                      child: ListView(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.lg.w,
                          AppSpacing.md.h,
                          AppSpacing.lg.w,
                          96.h,
                        ),
                        children: sharing ? _sharingLayout(call) : _gridLayout(call),
                      ),
                    ),
                    if (!isLoading &&
                        controller.showChatToast.value &&
                        call.latestMessageText != null)
                      Positioned(
                        left: AppSpacing.lg.w,
                        right: AppSpacing.lg.w,
                        bottom: AppSpacing.md.h,
                        child: CallChatToast(
                          sender: call.latestMessageSender ?? '',
                          text: call.latestMessageText!,
                          onTap: controller.openChat,
                          onDismiss: controller.dismissChatToast,
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(AppSpacing.md.w, 0, AppSpacing.md.w, AppSpacing.md.h),
                child: CallControlsBar(
                  isMicOn: controller.isMicOn.value,
                  isVideoOn: controller.isVideoOn.value,
                  isSharingScreen: sharing,
                  isLeaving: controller.isLeaving.value,
                  onMic: controller.toggleMic,
                  onVideo: controller.toggleVideo,
                  onShare: controller.toggleScreenShare,
                  onChat: controller.openChat,
                  onLeave: controller.leaveCall,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  List<Widget> _gridLayout(RoomCallModel call) {
    final main = call.mainSpeaker;
    final others = call.others.take(RoomCallController.visibleTiles).toList();
    final gap = SizedBox(width: AppSpacing.sm.w, height: AppSpacing.sm.h);
    Widget tile(int index) =>
        index < others.length ? CallVideoTile(member: others[index]) : const SizedBox.shrink();

    return [
      if (main != null)
        SizedBox(
          height: 300.h,
          child: CallVideoTile(member: main, isMain: true),
        ),
      gap,
      SizedBox(
        height: 150.h,
        child: Row(
          children: [
            Expanded(child: tile(0)),
            gap,
            Expanded(child: tile(1)),
          ],
        ),
      ),
      gap,
      SizedBox(
        height: 150.h,
        child: Row(
          children: [
            Expanded(child: tile(2)),
            gap,
            Expanded(
              child: controller.hiddenCount > 0
                  ? CallMoreTile(count: controller.hiddenCount, onTap: controller.openParticipants)
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _sharingLayout(RoomCallModel call) {
    final people = call.participants.take(3).toList();
    return [
      ScreenSharePanel(onStop: controller.stopSharing),
      SizedBox(height: AppSpacing.lg.h),
      Row(
        children: [
          Text('PARTICIPANTS (${people.length})', style: AppTextStyles.labelCaps),
          const Spacer(),
          const AppTag(label: 'Live', color: AppPalette.live, showDot: true),
        ],
      ),
      SizedBox(height: AppSpacing.sm.h),
      GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: AppSpacing.sm.h,
        crossAxisSpacing: AppSpacing.sm.w,
        children: [for (final member in people) CallVideoTile(member: member)],
      ),
    ];
  }
}
