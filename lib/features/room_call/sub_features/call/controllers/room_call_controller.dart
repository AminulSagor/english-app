import 'package:get/get.dart';

import 'package:vanglish/core/models/member_model.dart';
import 'package:vanglish/core/models/room_model.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/room_call/models/room_call_model.dart';
import 'package:vanglish/features/room_call/services/room_call_service.dart';
import 'package:vanglish/features/room_call/sub_features/call/_widgets/call_options_sheet.dart';

/// Room call: speaker grid, own mic/camera, screen sharing and options.
class RoomCallController extends GetxController {
  RoomCallController(this._service);

  final RoomCallService _service;

  late final RoomModel room;

  final isLoading = false.obs;
  final isLeaving = false.obs;
  final call = const RoomCallModel().obs;
  final isMicOn = false.obs;
  final isVideoOn = true.obs;
  final isSharingScreen = false.obs;
  final showChatToast = true.obs;

  /// Tiles shown under the main speaker before the "+N" tile.
  static const visibleTiles = 3;

  /// Others not on screen; the count includes you, who has no tile.
  int get hiddenCount {
    final shown = visibleTiles + (call.value.mainSpeaker == null ? 0 : 1) + 1;
    final rest = call.value.totalParticipants - shown;
    return rest > 0 ? rest : 0;
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    room = args is RoomModel
        ? args
        : const RoomModel(id: 'unknown', title: 'Room', language: '', participantCount: 0);
    fetchCall();
  }

  Future<void> fetchCall() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _service.getCall(room.id));
      if (result.isSuccess && result.data != null) call.value = result.data!;
    } finally {
      isLoading.value = false;
    }
  }

  void toggleMic() => isMicOn.toggle();

  void toggleVideo() => isVideoOn.toggle();

  void toggleScreenShare() => isSharingScreen.toggle();

  void stopSharing() => isSharingScreen.value = false;

  void dismissChatToast() => showChatToast.value = false;

  /// The call is opened from the room chat, so going back returns there.
  void openChat() => Get.back<void>();

  void openOptions() => Get.bottomSheet<void>(
    CallOptionsSheet(
      isVideoOn: isVideoOn.value,
      isSharingScreen: isSharingScreen.value,
      participantCount: call.value.totalParticipants,
      onMuteAll: () => _closeThen(muteAll),
      onToggleVideo: () => _closeThen(toggleVideo),
      onToggleShare: () => _closeThen(toggleScreenShare),
      onRoomInfo: () => _closeThen(openRoomInfo),
      onParticipants: () => _closeThen(openParticipants),
    ),
    isScrollControlled: true,
  );

  void _closeThen(void Function() action) {
    Get.back<void>();
    action();
  }

  Future<void> muteAll() async {
    final result = await ApiErrorHandler.call(() => _service.muteAll(room.id));
    if (!result.isSuccess) return;
    call.value = call.value.copyWith(
      participants: [
        for (final MemberModel member in call.value.participants)
          member.copyWith(isMuted: true, isSpeaking: false),
      ],
    );
    AppSnackbar.info('Everyone has been muted.');
  }

  void openRoomInfo() => Get.toNamed<void>(AppRoutes.roomInfo, arguments: room);

  void openParticipants() => Get.toNamed<void>(AppRoutes.callParticipants, arguments: room);

  Future<void> leaveCall() async {
    if (isLeaving.value) return;
    isLeaving.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _service.leaveCall(room.id));
      if (result.isSuccess) Get.back<void>();
    } finally {
      isLeaving.value = false;
    }
  }
}
