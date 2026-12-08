import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/profile/services/profile_service.dart';

abstract final class ChangePasswordFields {
  static const current = 'current_password';
  static const next = 'new_password';
  static const confirm = 'confirm_password';
}

/// "Change Password".
class ChangePasswordController extends GetxController {
  ChangePasswordController(this._service);

  final ProfileService _service;

  final formKey = GlobalKey<FormBuilderState>();
  final isSaving = false.obs;

  String? get newPassword =>
      formKey.currentState?.fields[ChangePasswordFields.next]?.value as String?;

  void cancel() => Get.back<void>();

  Future<void> save() async {
    final form = formKey.currentState;
    if (isSaving.value || form == null || !form.saveAndValidate()) return;
    isSaving.value = true;
    try {
      final result = await ApiErrorHandler.call(
        () => _service.changePassword(
          current: form.value[ChangePasswordFields.current] as String,
          next: form.value[ChangePasswordFields.next] as String,
        ),
      );
      if (!result.isSuccess) return;
      Get.back<void>();
      AppSnackbar.success('Password updated.');
    } finally {
      isSaving.value = false;
    }
  }
}
