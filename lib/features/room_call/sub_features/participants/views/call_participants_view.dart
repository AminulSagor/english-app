import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/theme/app_palette.dart';
import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_search_field.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/core/widgets/count_pill.dart';
import 'package:vanglish/features/room_call/sub_features/participants/_widgets/call_participant_tile.dart';
import 'package:vanglish/features/room_call/sub_features/participants/controllers/call_participants_controller.dart';

/// Figma "Participants List".
class CallParticipantsView extends GetView<CallParticipantsController> {
  const CallParticipantsView({super.key});

  static final List<MemberModel> _skeleton = List.generate(
    4,
    (i) => MemberModel(id: 'skeleton_$i', name: 'Participant name'),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AppTopBar(title: 'Participants'),
          Expanded(
            child: Obx(() {
              final isLoading = controller.isLoading.value;
              return ListView(
                padding: EdgeInsets.all(AppSpacing.lg.r),
                children: [
                  AppSearchField(
                    hint: 'Find people in the call...',
                    fillColor: AppPalette.surfaceHighest,
                    onChanged: controller.onSearchChanged,
                  ),
                  SizedBox(height: AppSpacing.lg.h),
                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ..._section(
                          'HOST & ADMINS',
                          isLoading ? _skeleton.take(1).toList() : controller.admins,
                        ),
                        SizedBox(height: AppSpacing.md.h),
                        ..._section('SPEAKERS', isLoading ? _skeleton : controller.speakers),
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

  List<Widget> _section(String title, List<MemberModel> members) => [
    Row(
      children: [
        Text(title, style: AppTextStyles.labelCaps),
        SizedBox(width: AppSpacing.xs.w),
        CountPill(label: '${members.length}'),
      ],
    ),
    SizedBox(height: AppSpacing.sm.h),
    if (members.isEmpty)
      Padding(
        padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
        child: Text('No one here yet.', style: AppTextStyles.bodySmall),
      ),
    for (final member in members)
      Padding(
        padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
        child: CallParticipantTile(member: member, onMenu: () => controller.openMenu(member)),
      ),
  ];
}
