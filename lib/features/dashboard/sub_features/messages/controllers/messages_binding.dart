import 'package:get/get.dart';

import 'package:vanglish/features/dashboard/sub_features/messages/controllers/messages_controller.dart';
import 'package:vanglish/features/dashboard/sub_features/messages/services/messages_service.dart';

class MessagesBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => MessagesService(Get.find()), fenix: true)
      ..lazyPut(() => MessagesController(Get.find()));
  }
}
