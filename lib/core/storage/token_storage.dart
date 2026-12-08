import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:vanglish/core/constants/storage_keys.dart';
import 'package:vanglish/core/utils/app_logger.dart';

/// Stores auth tokens in encrypted secure storage.
class TokenStorage {
  TokenStorage({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  Future<String?> getAccessToken() => _storage.read(key: StorageKeys.accessToken);

  Future<String?> getRefreshToken() => _storage.read(key: StorageKeys.refreshToken);

  Future<void> saveTokens({required String accessToken, String? refreshToken}) async {
    await _storage.write(key: StorageKeys.accessToken, value: accessToken);
    if (refreshToken != null) {
      await _storage.write(key: StorageKeys.refreshToken, value: refreshToken);
    }
  }

  /// Treats unreadable storage (e.g. keystore reset after reinstall) as logged out.
  Future<bool> hasAccessToken() async {
    try {
      final token = await getAccessToken();
      return token != null && token.isNotEmpty;
    } on Exception catch (e, st) {
      AppLogger.error('Token read failed', error: e, stackTrace: st, tag: 'TokenStorage');
      await clear().catchError((Object _) {});
      return false;
    }
  }

  Future<void> clear() async {
    await _storage.delete(key: StorageKeys.accessToken);
    await _storage.delete(key: StorageKeys.refreshToken);
  }
}
