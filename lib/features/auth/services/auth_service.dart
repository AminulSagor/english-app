import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/core/network/api_exception.dart';
import 'package:vanglish/features/auth/models/auth_response_model.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/models/login_request_model.dart';
import 'package:vanglish/features/auth/models/register_request_model.dart';
import 'package:vanglish/features/auth/models/reset_password_request_model.dart';
import 'package:vanglish/features/auth/models/verify_otp_request_model.dart';
import 'package:vanglish/features/auth/services/auth_mock_data.dart';

enum SocialProvider { facebook, google }

/// Auth API calls. Returns typed models; never touches UI or navigation.
/// When `USE_MOCK_DATA=true`, returns dummy data instead of calling the API.
class AuthService {
  AuthService(this._api);

  final ApiClient _api;

  bool get _mock => EnvConfig.useMockData;

  Future<AuthResponseModel> login(LoginRequestModel request) async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return AuthMockData.authResponse(
        email: request.method == ContactMethod.email ? request.identifier : null,
        phone: request.method == ContactMethod.phone ? request.identifier : null,
      );
    }
    final json = await _api.post(ApiEndpoints.login, data: request.toJson());
    return AuthResponseModel.fromJson(json as Map<String, dynamic>);
  }

  Future<AuthResponseModel> socialLogin(SocialProvider provider) async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return AuthMockData.authResponse();
    }
    final json = await _api.post(ApiEndpoints.socialLogin, data: {'provider': provider.name});
    return AuthResponseModel.fromJson(json as Map<String, dynamic>);
  }

  /// Creates the account and sends an OTP to the email or phone.
  Future<void> register(RegisterRequestModel request) async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return;
    }
    await _api.post(ApiEndpoints.register, data: request.toJson());
  }

  /// Verifies a sign-up OTP and returns the session.
  Future<AuthResponseModel> verifySignupOtp(VerifyOtpRequestModel request) async {
    if (_mock) {
      await _checkMockOtp(request.code);
      return AuthMockData.authResponse();
    }
    final json = await _api.post(ApiEndpoints.verifyOtp, data: request.toJson());
    return AuthResponseModel.fromJson(json as Map<String, dynamic>);
  }

  /// Verifies a password-reset OTP and returns a one-time reset token.
  Future<String> verifyResetOtp(VerifyOtpRequestModel request) async {
    if (_mock) {
      await _checkMockOtp(request.code);
      return AuthMockData.resetToken;
    }
    final json = await _api.post(ApiEndpoints.verifyOtp, data: request.toJson());
    return (json as Map<String, dynamic>)['reset_token'] as String;
  }

  Future<void> resendOtp({required String destination, required OtpPurpose purpose}) async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return;
    }
    await _api.post(
      ApiEndpoints.resendOtp,
      data: {'destination': destination, 'purpose': purpose.name},
    );
  }

  /// Sends a password-reset OTP to the email or phone.
  Future<void> forgotPassword({required ContactMethod method, required String identifier}) async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return;
    }
    await _api.post(
      ApiEndpoints.forgotPassword,
      data: {'method': method.name, method.name: identifier},
    );
  }

  Future<void> resetPassword(ResetPasswordRequestModel request) async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return;
    }
    await _api.post(ApiEndpoints.resetPassword, data: request.toJson());
  }

  Future<void> _checkMockOtp(String code) async {
    await Future<void>.delayed(AppConstants.mockDelay);
    if (code != AuthMockData.validOtp) {
      throw const ApiException(
        message: 'The code is incorrect. Please try again.',
        type: ApiErrorType.badRequest,
      );
    }
  }
}
