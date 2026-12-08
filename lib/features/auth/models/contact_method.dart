/// How the user identifies themselves: by email or phone number.
enum ContactMethod {
  email('Email'),
  phone('Phone');

  const ContactMethod(this.label);

  final String label;
}

/// Why an OTP is being verified; decides where the user goes next.
enum OtpPurpose { signup, resetPassword }
