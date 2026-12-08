import 'package:get/get.dart';

import 'package:vanglish/features/room_info/services/room_info_service.dart';
import 'package:vanglish/features/room_info/sub_features/pending/controllers/pending_members_controller.dart';

class PendingMembersBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => RoomInfoService(Get.find()), fenix: true)
      ..lazyPut(() => PendingMembersController(Get.find()));
  }
}
