import 'package:get/get.dart';

import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/core/routes/app_navigator.dart';
import 'package:vanglish/core/widgets/app_bottom_nav.dart';
import 'package:vanglish/features/report/controllers/report_navigation.dart';

/// Confirmation after a report is sent.
class ReportSuccessController extends GetxController {
  late final ReportArgsModel args;

  bool get isRoom => args.target == ReportTarget.room;

  String get title => isRoom ? 'Room Reported' : 'Report Received';

  String get message => isRoom
      ? 'Thanks for flagging ${args.roomName}. Our moderators will review the room and '
            'take action if it breaks our guidelines.'
      : 'Thanks for helping keep ${args.roomName} safe. We will review the message and '
            'let you know if we take action.';

  String get backLabel => isRoom ? 'Back to Room' : 'Back to Chat';

  @override
  void onInit() {
    super.onInit();
    args = ReportNavigation.argsFrom(Get.arguments);
  }

  void goBack() => ReportNavigation.exitFlow();

  void onNavSelected(AppNavTab tab) => AppNavigator.openTab(tab);
}
