import 'package:get/get.dart';

import 'package:vanglish/features/notifications/controllers/notification_controller.dart';
import 'package:vanglish/features/notifications/services/notification_service.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => NotificationService(Get.find()), fenix: true)
      ..lazyPut(() => NotificationController(Get.find()));
  }
}
