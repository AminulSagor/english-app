import 'package:get/get.dart';

import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/report/controllers/report_navigation.dart';
import 'package:vanglish/features/report/models/report_category.dart';
import 'package:vanglish/features/report/models/report_draft_model.dart';

/// "Report Issue": pick why the message or room is being reported.
class ReportTypeController extends GetxController {
  late final ReportArgsModel args;

  final selected = Rxn<ReportCategory>();

  @override
  void onInit() {
    super.onInit();
    args = ReportNavigation.argsFrom(Get.arguments);
  }

  void select(ReportCategory category) => selected.value = category;

  void continueToDetails() {
    final category = selected.value;
    if (category == null) {
      AppSnackbar.info('Choose a report type to continue.');
      return;
    }
    Get.toNamed<void>(
      AppRoutes.reportDetails,
      arguments: ReportDraftModel(args: args, category: category),
    );
  }

  void close() => ReportNavigation.exitFlow();
}
