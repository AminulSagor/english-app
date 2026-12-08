import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/storage/token_storage.dart';
import 'package:vanglish/features/auth/models/auth_response_model.dart';

/// Shared auth steps used by login, sign-up and password reset controllers.
abstract final class AuthSessionHelper {
  static Future<void> saveSession(AuthResponseModel response) => Get.find<TokenStorage>()
      .saveTokens(accessToken: response.accessToken, refreshToken: response.refreshToken);

  /// Goes to Login, keeping the guest home underneath it.
  static void backToLogin() {
    Get.offNamedUntil<void>(AppRoutes.login, (route) => route.settings.name == AppRoutes.guestHome);
  }

  /// Leaves the auth flow and opens the logged-in home.
  static void goHome() => Get.offAllNamed<void>(AppRoutes.home);

  /// Drops keyboard focus before submitting.
  static void hideKeyboard() => FocusManager.instance.primaryFocus?.unfocus();
}
