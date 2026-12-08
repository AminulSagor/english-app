import 'package:vanglish/core/models/user_model.dart';

/// Tokens and user returned after login or sign-up verification.
class AuthResponseModel {
  const AuthResponseModel({required this.accessToken, required this.user, this.refreshToken});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) => AuthResponseModel(
    accessToken: json['access_token'] as String,
    refreshToken: json['refresh_token'] as String?,
    user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
  );

  final String accessToken;
  final String? refreshToken;
  final UserModel user;

  Map<String, dynamic> toJson() => {
    'access_token': accessToken,
    'refresh_token': refreshToken,
    'user': user.toJson(),
  };

  AuthResponseModel copyWith({String? accessToken, String? refreshToken, UserModel? user}) =>
      AuthResponseModel(
        accessToken: accessToken ?? this.accessToken,
        refreshToken: refreshToken ?? this.refreshToken,
        user: user ?? this.user,
      );
}
