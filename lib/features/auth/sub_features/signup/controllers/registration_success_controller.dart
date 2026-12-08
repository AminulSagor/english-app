import 'package:get/get.dart';

import 'package:vanglish/features/auth/controllers/auth_session_helper.dart';

/// Actions on the "Registration Successful!" screen.
class RegistrationSuccessController extends GetxController {
  void startLearning() => AuthSessionHelper.goHome();

  /// Rooms tab is part of home; opens home until the rooms screen exists.
  void exploreRooms() => AuthSessionHelper.goHome();

  void close() => AuthSessionHelper.goHome();
}
