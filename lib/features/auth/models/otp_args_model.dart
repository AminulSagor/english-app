import 'package:vanglish/features/auth/models/contact_method.dart';

/// Route arguments for the OTP screens.
class OtpArgsModel {
  const OtpArgsModel({required this.purpose, required this.destination, required this.method});

  final OtpPurpose purpose;

  /// Email address or phone number the code was sent to.
  final String destination;
  final ContactMethod method;
}
