@Tags(['screens'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/features/auth/models/contact_method.dart';
import 'package:vanglish/features/auth/models/otp_args_model.dart';

import '../helpers/screen_harness.dart';

/// Saves a PNG of each auth screen to build/screens/ for comparison with Figma.
/// Run: flutter test --tags screens --run-skipped --update-goldens
void main() {
  final outDir = Directory('build/screens')..createSync(recursive: true);
  Uri out(String name) => Uri.file('${outDir.absolute.path}${Platform.pathSeparator}$name.png');

  setUp(ScreenHarness.setUp);
  tearDown(ScreenHarness.tearDown);

  final screens = <String, (String route, Object? args, double height)>{
    'onboarding': (AppRoutes.onboarding, null, 844),
    'guest_home': (AppRoutes.guestHome, null, 1196),
    'login': (AppRoutes.login, null, 1110),
    'signup': (AppRoutes.signup, null, 1268),
    'signup_otp': (
      AppRoutes.signupOtp,
      const OtpArgsModel(
        purpose: OtpPurpose.signup,
        destination: 'a@b.com',
        method: ContactMethod.phone,
      ),
      970,
    ),
    'registration_success': (AppRoutes.registrationSuccess, null, 1131),
    'forgot_password': (AppRoutes.forgotPassword, null, 884),
    'forgot_password_otp': (
      AppRoutes.forgotPasswordOtp,
      const OtpArgsModel(
        purpose: OtpPurpose.resetPassword,
        destination: 'a@b.com',
        method: ContactMethod.email,
      ),
      915,
    ),
    'set_new_password': (AppRoutes.setNewPassword, 'token', 884),
    'password_changed': (AppRoutes.passwordChanged, null, 884),
  };

  for (final entry in screens.entries) {
    testWidgets(entry.key, (tester) async {
      final (route, args, height) = entry.value;
      // Tests draw shadows as solid shapes by default; draw real blurs instead.
      debugDisableShadows = false;
      await ScreenHarness.pumpRoute(tester, route, arguments: args, height: height);
      await expectLater(find.byType(MaterialApp), matchesGoldenFile(out(entry.key)));
      debugDisableShadows = true;
    });
  }
}
