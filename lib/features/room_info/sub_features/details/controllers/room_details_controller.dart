import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_navigator.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/features/dashboard/controllers/dashboard_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/my_rooms/controllers/my_rooms_controller.dart';
import 'package:vanglish/features/room_info/models/room_details_model.dart';
import 'package:vanglish/features/room_info/services/room_info_service.dart';
import 'package:vanglish/features/room_info/sub_features/details/_widgets/leave_room_dialog.dart';

/// Tabs under the room profile.
enum RoomInfoTab { members, photos, files, links }

/// "Room Details": profile, topic, requests, participants, report and leave.
class RoomDetailsController extends GetxController {
  RoomDetailsController(this._service);

  final RoomInfoService _service;

  late final RoomModel room;

  final isLoading = false.obs;
  final isLeaving = false.obs;
  final details = const RoomDetailsModel().obs;
  final selectedTab = RoomInfoTab.members.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    room = args is RoomModel
        ? args
        : const RoomModel(id: 'unknown', title: 'Room', language: '', participantCount: 0);
    fetchDetails();
  }

  Future<void> fetchDetails() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _service.getDetails(room.id));
      if (result.isSuccess && result.data != null) details.value = result.data!;
    } finally {
      isLoading.value = false;
    }
  }

  void selectTab(RoomInfoTab tab) => selectedTab.value = tab;

  void openAllMembers() => Get.toNamed<void>(AppRoutes.roomMembers, arguments: room);

  void reviewRequests() => Get.toNamed<void>(AppRoutes.roomPendingMembers, arguments: room);

  void messageMember(MemberModel member) =>
      Get.toNamed<void>(AppRoutes.directChat, arguments: member);

  void reportRoom() => Get.toNamed<void>(
    AppRoutes.report,
    arguments: ReportArgsModel(target: ReportTarget.room, targetId: room.id, roomName: room.title),
  );

  Future<void> confirmLeave() async {
    if (isLeaving.value) return;
    final navigator = Get.key.currentState;
    if (navigator == null) return;
    isLeaving.value = true;
    try {
      final dialog = DialogRoute<bool>(
        context: navigator.context,
        builder: (context) => LeaveRoomDialog(
          onLeave: () => Navigator.of(context).pop(true),
          onCancel: () => Navigator.of(context).pop(false),
        ),
      );
      final confirmed = await navigator.push(dialog);
      await dialog.completed;
      if (confirmed != true || isClosed) return;

      final result = await ApiErrorHandler.call(() => _service.leaveRoom(room.id));
      if (!result.isSuccess || isClosed || !navigator.mounted) return;
      if (Get.currentRoute != AppRoutes.roomInfo) return;

      if (Get.isRegistered<DashboardController>()) {
        Get.find<DashboardController>().selectTab(AppNavTab.myRooms);
        navigator.popUntil((route) => route.settings.name == AppRoutes.home || route.isFirst);
        Get.find<MyRoomsController>().fetchRooms();
      } else {
        AppNavigator.openTab(AppNavTab.myRooms);
      }
      AppSnackbar.info('You left ${room.title}.');
    } finally {
      if (!isClosed) isLeaving.value = false;
    }
  }

  void onNavSelected(AppNavTab tab) => AppNavigator.openTab(tab);
}
