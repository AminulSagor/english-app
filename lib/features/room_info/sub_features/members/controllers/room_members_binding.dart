import 'package:get/get.dart';

import 'package:vanglish/features/room_info/services/room_info_service.dart';
import 'package:vanglish/features/room_info/sub_features/members/controllers/room_members_controller.dart';

class RoomMembersBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => RoomInfoService(Get.find()), fenix: true)
      ..lazyPut(() => RoomMembersController(Get.find()));
  }
}
