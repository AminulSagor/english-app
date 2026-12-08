import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/auth/controllers/auth_session_helper.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/models/otp_args_model.dart';
import 'package:vanglish/features/auth/services/auth_service.dart';

abstract final class ForgotPasswordFields {
  static const String email = 'email';
  static const String phone = 'phone';
}

/// Step 1 of password reset: ask for email or phone and send a code.
class ForgotPasswordController extends GetxController {
  ForgotPasswordController(this._authService);

  final AuthService _authService;

  final formKey = GlobalKey<FormBuilderState>();
  final method = ContactMethod.email.obs;
  final isSubmitting = false.obs;

  void selectMethod(ContactMethod value) => method.value = value;

  Future<void> sendCode() async {
    AuthSessionHelper.hideKeyboard();
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) return;

    final isEmail = method.value == ContactMethod.email;
    final field = isEmail ? ForgotPasswordFields.email : ForgotPasswordFields.phone;
    final identifier = (form.value[field] as String).trim();

    isSubmitting.value = true;
    try {
      final result = await ApiErrorHandler.call(
        () => _authService.forgotPassword(method: method.value, identifier: identifier),
      );
      if (!result.isSuccess) return;
      await Get.toNamed<void>(
        AppRoutes.forgotPasswordOtp,
        arguments: OtpArgsModel(
          purpose: OtpPurpose.resetPassword,
          destination: identifier,
          method: method.value,
        ),
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  void backToLogin() => AuthSessionHelper.backToLogin();
}
