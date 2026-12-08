import 'package:dio/dio.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/utils/app_logger.dart';

/// Logs requests and responses. Only added in dev builds.
/// Never logs the Authorization header or request bodies (may hold passwords).
class LoggingInterceptor extends Interceptor {
  static const String _tag = 'API';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final headers = Map<String, dynamic>.of(options.headers)..remove(ApiHeaders.authorization);
    AppLogger.log('→ ${options.method} ${options.uri}\nheaders: $headers', tag: _tag);
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    AppLogger.log(
      '← ${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.uri}',
      tag: _tag,
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error(
      '✕ ${err.response?.statusCode ?? err.type.name} '
      '${err.requestOptions.method} ${err.requestOptions.uri}',
      tag: _tag,
    );
    handler.next(err);
  }
}
