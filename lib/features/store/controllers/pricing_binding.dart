import 'package:get/get.dart';

import 'package:vanglish/features/store/controllers/pricing_controller.dart';
import 'package:vanglish/features/store/services/store_service.dart';

class PricingBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => StoreService(Get.find()), fenix: true)
      ..lazyPut(() => PricingController(Get.find()));
  }
}
