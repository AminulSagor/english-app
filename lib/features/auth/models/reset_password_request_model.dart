/// Body for the reset-password API.
class ResetPasswordRequestModel {
  const ResetPasswordRequestModel({
    required this.resetToken,
    required this.password,
    required this.confirmPassword,
  });

  final String resetToken;
  final String password;
  final String confirmPassword;

  Map<String, dynamic> toJson() => {
    'reset_token': resetToken,
    'password': password,
    'password_confirmation': confirmPassword,
  };
}
