import 'package:vanglish/features/auth/models/contact_method.dart';

/// Body for the login API.
class LoginRequestModel {
  const LoginRequestModel({required this.method, required this.identifier, required this.password});

  final ContactMethod method;

  /// Email address or phone number, depending on [method].
  final String identifier;
  final String password;

  Map<String, dynamic> toJson() => {
    'method': method.name,
    method.name: identifier,
    'password': password,
  };
}
