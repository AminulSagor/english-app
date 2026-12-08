import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/core/models/user_model.dart';
import 'package:vanglish/features/auth/models/auth_response_model.dart';

/// Dummy responses used while `USE_MOCK_DATA=true`.
abstract final class AuthMockData {
  /// The only code the dummy OTP check accepts.
  static const String validOtp = '1234';

  static const String resetToken = 'mock-reset-token';

  static AuthResponseModel authResponse({String? email, String? phone, String? fullName}) =>
      AuthResponseModel(
        accessToken: 'mock-access-token',
        refreshToken: 'mock-refresh-token',
        user: UserModel(
          id: 'u_1001',
          fullName: fullName ?? 'Aminul Islam',
          email: email,
          phone: phone,
          username: 'aminul',
          avatarUrl: MockImages.avatars.first,
          country: 'BD',
        ),
      );
}
