import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/storage/prefs_storage.dart';
import 'package:vanglish/features/auth/controllers/auth_session_helper.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/models/login_request_model.dart';
import 'package:vanglish/features/auth/services/auth_service.dart';

abstract final class LoginFields {
  static const String email = 'email';
  static const String phone = 'phone';
  static const String password = 'password';
}

class LoginController extends GetxController {
  LoginController({required AuthService authService, required PrefsStorage prefs})
    : _authService = authService,
      _prefs = prefs;

  final AuthService _authService;
  final PrefsStorage _prefs;

  final formKey = GlobalKey<FormBuilderState>();
  final method = ContactMethod.email.obs;
  final rememberMe = false.obs;
  final isSubmitting = false.obs;
  final isSocialLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    rememberMe.value = _prefs.rememberMe;
  }

  void selectMethod(ContactMethod value) => method.value = value;

  void toggleRememberMe({bool? value}) => rememberMe.value = value ?? !rememberMe.value;

  Future<void> login() async {
    AuthSessionHelper.hideKeyboard();
    final form = formKey.currentState;
    if (form == null || !form.saveAndValidate()) return;

    final isEmail = method.value == ContactMethod.email;
    final request = LoginRequestModel(
      method: method.value,
      identifier: (form.value[isEmail ? LoginFields.email : LoginFields.phone] as String).trim(),
      password: form.value[LoginFields.password] as String,
    );

    isSubmitting.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _authService.login(request));
      if (!result.isSuccess) return;
      await AuthSessionHelper.saveSession(result.data!);
      await _prefs.setRememberMe(value: rememberMe.value);
      AuthSessionHelper.goHome();
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> socialLogin(SocialProvider provider) async {
    isSocialLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(() => _authService.socialLogin(provider));
      if (!result.isSuccess) return;
      await AuthSessionHelper.saveSession(result.data!);
      AuthSessionHelper.goHome();
    } finally {
      isSocialLoading.value = false;
    }
  }

  void goToForgotPassword() => Get.toNamed<void>(AppRoutes.forgotPassword);

  void goToSignup() => Get.offNamed<void>(AppRoutes.signup);
}
