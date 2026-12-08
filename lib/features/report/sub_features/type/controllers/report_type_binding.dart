import 'package:get/get.dart';

import 'package:vanglish/features/report/sub_features/type/controllers/report_type_controller.dart';

class ReportTypeBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(ReportTypeController.new);
}
