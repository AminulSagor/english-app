import 'package:get/get.dart';

import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/core/network/network_info.dart';
import 'package:vanglish/core/routes/app_routes.dart';
import 'package:vanglish/core/storage/prefs_storage.dart';
import 'package:vanglish/core/storage/token_storage.dart';

/// Registers app-wide services once, before `runApp`.
/// Feature controllers and services are registered in each feature's binding.
abstract final class AppDependencies {
  static Future<void> init() async {
    final prefs = await PrefsStorage.init();
    final tokenStorage = TokenStorage();

    Get
      ..put<PrefsStorage>(prefs, permanent: true)
      ..put<TokenStorage>(tokenStorage, permanent: true)
      ..put<NetworkInfo>(NetworkInfo(), permanent: true)
      ..put<ApiClient>(
        ApiClient(
          tokenStorage: tokenStorage,
          prefsStorage: prefs,
          onUnauthorized: () async => Get.offAllNamed<void>(AppRoutes.login),
        ),
        permanent: true,
      );
  }
}
