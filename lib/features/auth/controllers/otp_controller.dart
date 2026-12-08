import 'dart:async';

import 'package:get/get.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/auth/controllers/auth_session_helper.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/models/otp_args_model.dart';
import 'package:vanglish/features/auth/models/verify_otp_request_model.dart';
import 'package:vanglish/features/auth/services/auth_service.dart';

/// OTP entry for sign-up and password reset.
/// Reads [OtpArgsModel] from the route arguments.
class OtpController extends GetxController {
  OtpController(this._authService);

  final AuthService _authService;

  late final OtpArgsModel args;

  final code = ''.obs;
  final isSubmitting = false.obs;
  final isResending = false.obs;
  final resendSeconds = 0.obs;

  Timer? _resendTimer;

  bool get isComplete => code.value.length == AppConstants.otpLength;
  bool get canResend => resendSeconds.value == 0 && !isResending.value;

  @override
  void onInit() {
    super.onInit();
    args = Get.arguments as OtpArgsModel;
    _startCooldown();
  }

  void onCodeChanged(String value) => code.value = value;

  Future<void> verify() async {
    if (!isComplete) {
      AppSnackbar.error('Enter all ${AppConstants.otpLength} digits of the code.');
      return;
    }
    AuthSessionHelper.hideKeyboard();
    final request = VerifyOtpRequestModel(
      destination: args.destination,
      code: code.value,
      purpose: args.purpose,
    );

    isSubmitting.value = true;
    try {
      switch (args.purpose) {
        case OtpPurpose.signup:
          final result = await ApiErrorHandler.call(() => _authService.verifySignupOtp(request));
          if (!result.isSuccess) return;
          await AuthSessionHelper.saveSession(result.data!);
          await Get.offAllNamed<void>(AppRoutes.registrationSuccess);
        case OtpPurpose.resetPassword:
          final result = await ApiErrorHandler.call(() => _authService.verifyResetOtp(request));
          if (!result.isSuccess) return;
          await Get.offNamed<void>(AppRoutes.setNewPassword, arguments: result.data);
      }
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> resend() async {
    if (!canResend) return;
    isResending.value = true;
    try {
      final result = await ApiErrorHandler.call(
        () => _authService.resendOtp(destination: args.destination, purpose: args.purpose),
      );
      if (!result.isSuccess) return;
      AppSnackbar.success('A new code has been sent.');
      _startCooldown();
    } finally {
      isResending.value = false;
    }
  }

  void backToLogin() => AuthSessionHelper.backToLogin();

  void _startCooldown() {
    _resendTimer?.cancel();
    resendSeconds.value = AppConstants.otpResendCooldown.inSeconds;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendSeconds.value <= 1) {
        resendSeconds.value = 0;
        timer.cancel();
      } else {
        resendSeconds.value--;
      }
    });
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    super.onClose();
  }
}
