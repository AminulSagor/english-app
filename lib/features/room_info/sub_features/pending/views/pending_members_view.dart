import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:vanglish/core/theme/app_sizes.dart';
import 'package:vanglish/core/theme/app_text_styles.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/core/widgets/app_search_field.dart';
import 'package:vanglish/core/widgets/app_top_bar.dart';
import 'package:vanglish/core/widgets/count_pill.dart';
import 'package:vanglish/features/room_info/models/join_request_model.dart';
import 'package:vanglish/features/room_info/sub_features/pending/_widgets/join_request_card.dart';
import 'package:vanglish/features/room_info/sub_features/pending/controllers/pending_members_controller.dart';

/// Figma "Pending Members".
class PendingMembersView extends GetView<PendingMembersController> {
  const PendingMembersView({super.key});

  static final List<JoinRequestModel> _skeleton = List.generate(
    3,
    (i) => JoinRequestModel(id: 'skeleton_$i', name: 'Member name', requestedAt: DateTime(2026)),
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
          AppTopBar(title: 'Pending Members', onClose: controller.close),
          Expanded(
            child: Obx(() {
              final isLoading = controller.isLoading.value;
              final requests = isLoading ? _skeleton : controller.visibleRequests;
              return ListView(
                padding: EdgeInsets.all(AppSpacing.lg.r),
                children: [
                  AppSearchField(hint: 'Search requests...', onChanged: controller.onSearchChanged),
                  SizedBox(height: AppSpacing.lg.h),
                  Row(
                    children: [
                      Text('Join Requests', style: AppTextStyles.titleButton),
                      const Spacer(),
                      CountPill(label: '${controller.requests.length} Pending'),
                    ],
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  if (!isLoading && requests.isEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: AppSpacing.xl.h),
                      child: Text(
                        'No pending requests.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMedium,
                      ),
                    ),
                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      children: [
                        for (final request in requests)
                          Padding(
                            padding: EdgeInsets.only(bottom: AppSpacing.md.h),
                            child: JoinRequestCard(
                              request: request,
                              isProcessing: controller.processingIds.contains(request.id),
                              onApprove: () => controller.respond(request, approve: true),
                              onDecline: () => controller.respond(request, approve: false),
                              onInfo: () => controller.showRequestInfo(request),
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
