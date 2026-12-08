import 'package:get/get.dart';

import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/core/routes/app_routes.dart';

/// Shared helpers for the three report screens.
abstract final class ReportNavigation {
  static const _reportRoutes = {AppRoutes.report, AppRoutes.reportDetails, AppRoutes.reportSuccess};

  /// Reads the [ReportArgsModel] route argument, or a placeholder when opened without one.
  static ReportArgsModel argsFrom(Object? value) => value is ReportArgsModel
      ? value
      : const ReportArgsModel(target: ReportTarget.message, targetId: 'unknown', roomName: 'Room');

  /// Pops every report screen and returns to where the flow started.
  static void exitFlow() => Get.until((route) => !_reportRoutes.contains(route.settings.name));
}
