import 'package:get/get.dart';

import 'package:vanglish/features/report/services/report_service.dart';
import 'package:vanglish/features/report/sub_features/details/controllers/report_details_controller.dart';

class ReportDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..lazyPut(() => ReportService(Get.find()), fenix: true)
      ..lazyPut(() => ReportDetailsController(Get.find()));
  }
}
