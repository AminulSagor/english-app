import 'package:get/get.dart';

import 'package:vanglish/features/report/sub_features/success/controllers/report_success_controller.dart';

class ReportSuccessBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(ReportSuccessController.new);
}
