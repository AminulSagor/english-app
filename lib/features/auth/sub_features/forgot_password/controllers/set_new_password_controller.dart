import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/auth/controllers/auth_session_helper.dart';
import 'package:vanglish/features/auth/models/reset_password_request_model.dart';
import 'package:vanglish/features/auth/services/auth_service.dart';

abstract final class NewPasswordFields {
  static const String password = 'password';
  static const String confirm = 'confirm_password';
}

/// Step 3 of password reset. Reads the reset token from route arguments.
class SetNewPasswordController extends GetxController {
  SetNewPasswordController(this._authService);

  final AuthService _authService;

  final formKey = GlobalKey<FormBuilderState>();
  final isSubmitting = false.obs;

  late final String _resetToken;

  @override
  void onInit() {
    super.onInit();
    _resetToken = Get.arguments as String? ?? '';
  }

  /// Current value of the first password field, for the match check.
  String? get enteredPassword =>
      formKey.currentState?.fields[NewPasswordFields.password]?.value as String?;

  Future<void> submit() async {
    AuthSessionHelper.hideKeyboard();
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) return;

    final request = ResetPasswordRequestModel(
      resetToken: _resetToken,
      password: form.value[NewPasswordFields.password] as String,
      confirmPassword: form.value[NewPasswordFields.confirm] as String,
    );

    isSubmitting.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _authService.resetPassword(request));
      if (!result.isSuccess) return;
      await Get.offNamed<void>(AppRoutes.passwordChanged);
    } finally {
      isSubmitting.value = false;
    }
  }
}
