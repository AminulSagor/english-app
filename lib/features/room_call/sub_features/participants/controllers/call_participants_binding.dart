import 'package:get/get.dart';

import 'package:vanglish/features/room_call/services/room_call_service.dart';
import 'package:vanglish/features/room_call/sub_features/participants/controllers/call_participants_controller.dart';

class CallParticipantsBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => RoomCallService(Get.find()), fenix: true)
      ..lazyPut(() => CallParticipantsController(Get.find()));
  }
}
