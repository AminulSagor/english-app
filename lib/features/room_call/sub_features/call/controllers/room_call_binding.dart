import 'package:get/get.dart';

import 'package:vanglish/features/room_call/services/room_call_service.dart';
import 'package:vanglish/features/room_call/sub_features/call/controllers/room_call_controller.dart';

class RoomCallBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => RoomCallService(Get.find()), fenix: true)
      ..lazyPut(() => RoomCallController(Get.find()));
  }
}
