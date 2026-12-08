import 'package:dio/dio.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/storage/token_storage.dart';

/// Adds the bearer token and handles expired sessions (401).
class AuthInterceptor extends Interceptor {
  AuthInterceptor({required TokenStorage tokenStorage, required this.onUnauthorized})
    : _tokenStorage = tokenStorage;

  final TokenStorage _tokenStorage;

  /// Called once the session is cleared, e.g. to send the user to login.
  final Future<void> Function() onUnauthorized;

  bool _isHandlingUnauthorized = false;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _tokenStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers[ApiHeaders.authorization] = '${ApiHeaders.bearer} $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 && !_isHandlingUnauthorized) {
      _isHandlingUnauthorized = true;
      try {
        await _tokenStorage.clear();
        await onUnauthorized();
      } finally {
        _isHandlingUnauthorized = false;
      }
    }
    handler.next(err);
  }
}
