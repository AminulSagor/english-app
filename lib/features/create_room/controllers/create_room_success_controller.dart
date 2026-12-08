import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/routes/app_navigator.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';

/// "Congratulations!" after a room is published.
class CreateRoomSuccessController extends GetxController {
  late final RoomModel room;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    room = args is RoomModel
        ? args
        : const RoomModel(id: 'unknown', title: 'New Room', language: '', participantCount: 0);
  }

  void goToRoom() => Get.offNamed<void>(AppRoutes.roomChat, arguments: room);

  Future<void> shareWithFriends() async {
    await Clipboard.setData(
      ClipboardData(text: 'Join "${room.title}" on ${AppConstants.appName}. Room ID: ${room.id}'),
    );
    AppSnackbar.success('Invite copied. Paste it to your friends.');
  }

  /// Leaving this screen goes to My Rooms, not back into the wizard.
  void exit() => AppNavigator.openTab(AppNavTab.myRooms);
}
