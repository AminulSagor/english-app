import 'package:dio/dio.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/storage/prefs_storage.dart';

/// Adds base and language headers to every request.
class HeaderInterceptor extends Interceptor {
  HeaderInterceptor(this._prefs);

  final PrefsStorage _prefs;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[ApiHeaders.accept] = ApiHeaders.applicationJson;
    options.headers.putIfAbsent(ApiHeaders.contentType, () => ApiHeaders.applicationJson);
    options.headers[ApiHeaders.acceptLanguage] = _prefs.languageCode;
    handler.next(options);
  }
}
