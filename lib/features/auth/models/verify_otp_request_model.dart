import 'package:vanglish/features/auth/models/contact_method.dart';

/// Body for the OTP verification API.
class VerifyOtpRequestModel {
  const VerifyOtpRequestModel({
    required this.destination,
    required this.code,
    required this.purpose,
  });

  /// Email address or phone number the code was sent to.
  final String destination;
  final String code;
  final OtpPurpose purpose;

  Map<String, dynamic> toJson() => {
    'destination': destination,
    'code': code,
    'purpose': purpose.name,
  };
}
