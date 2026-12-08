import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/report/controllers/report_navigation.dart';
import 'package:vanglish/features/report/models/report_category.dart';
import 'package:vanglish/features/report/models/report_draft_model.dart';
import 'package:vanglish/features/report/models/report_request_model.dart';
import 'package:vanglish/features/report/services/report_service.dart';

abstract final class ReportDetailsFields {
  static const details = 'details';
}

/// "Report Details": optional description, then submit.
class ReportDetailsController extends GetxController {
  ReportDetailsController(this._service);

  static const maxLength = 500;

  final ReportService _service;

  final formKey = GlobalKey<FormBuilderState>();
  final isSubmitting = false.obs;

  late final ReportDraftModel draft;

  @override
  void onInit() {
    super.onInit();
    final value = Get.arguments;
    draft = value is ReportDraftModel
        ? value
        : ReportDraftModel(args: ReportNavigation.argsFrom(value), category: ReportCategory.other);
  }

  Future<void> submit() async {
    final form = formKey.currentState;
    if (isSubmitting.value || form == null || !form.saveAndValidate()) return;
    isSubmitting.value = true;
    try {
      final request = ReportRequestModel(
        target: draft.args.target,
        targetId: draft.args.targetId,
        category: draft.category,
        details: (form.value[ReportDetailsFields.details] as String? ?? '').trim(),
        reportedUserName: draft.args.reportedUserName,
      );
      final result = await ApiErrorHandler.call(() => _service.submitReport(request));
      if (!result.isSuccess) return;
      await Get.offNamed<void>(AppRoutes.reportSuccess, arguments: draft.args);
    } finally {
      isSubmitting.value = false;
    }
  }

  void close() => ReportNavigation.exitFlow();
}
