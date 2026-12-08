import 'package:vanglish/features/auth/models/contact_method.dart';

/// Body for the sign-up API.
class RegisterRequestModel {
  const RegisterRequestModel({
    required this.method,
    required this.fullName,
    required this.identifier,
    required this.username,
    required this.countryCode,
    required this.thana,
    required this.district,
    required this.password,
  });

  final ContactMethod method;
  final String fullName;

  /// Email address or phone number, depending on [method].
  final String identifier;
  final String username;
  final String countryCode;
  final String thana;
  final String district;
  final String password;

  Map<String, dynamic> toJson() => {
    'method': method.name,
    'full_name': fullName,
    method.name: identifier,
    'username': username,
    'country': countryCode,
    'thana': thana,
    'district': district,
    'password': password,
  };
}
