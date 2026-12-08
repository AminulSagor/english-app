import 'package:dio/dio.dart';

import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/network/interceptors/auth_interceptor.dart';
import 'package:vanglish/core/network/interceptors/header_interceptor.dart';
import 'package:vanglish/core/network/interceptors/logging_interceptor.dart';
import 'package:vanglish/core/storage/prefs_storage.dart';
import 'package:vanglish/core/storage/token_storage.dart';

/// The single Dio client. All services must make requests through this class.
/// Errors are thrown as [DioException]; wrap calls with ApiErrorHandler.
class ApiClient {
  ApiClient({
    required TokenStorage tokenStorage,
    required PrefsStorage prefsStorage,
    required Future<void> Function() onUnauthorized,
  }) : _dio = Dio(
         BaseOptions(
           baseUrl: EnvConfig.baseUrl,
           connectTimeout: EnvConfig.connectTimeout,
           receiveTimeout: EnvConfig.receiveTimeout,
           sendTimeout: EnvConfig.receiveTimeout,
         ),
       ) {
    _dio.interceptors.addAll([
      HeaderInterceptor(prefsStorage),
      AuthInterceptor(tokenStorage: tokenStorage, onUnauthorized: onUnauthorized),
      if (EnvConfig.isDev) LoggingInterceptor(),
    ]);
  }

  final Dio _dio;

  Future<dynamic> get(String path, {Map<String, dynamic>? query, CancelToken? cancelToken}) async {
    final response = await _dio.get<dynamic>(
      path,
      queryParameters: query,
      cancelToken: cancelToken,
    );
    return response.data;
  }

  Future<dynamic> post(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    final response = await _dio.post<dynamic>(
      path,
      data: data,
      queryParameters: query,
      cancelToken: cancelToken,
    );
    return response.data;
  }

  Future<dynamic> put(String path, {Object? data, CancelToken? cancelToken}) async {
    final response = await _dio.put<dynamic>(path, data: data, cancelToken: cancelToken);
    return response.data;
  }

  Future<dynamic> patch(String path, {Object? data, CancelToken? cancelToken}) async {
    final response = await _dio.patch<dynamic>(path, data: data, cancelToken: cancelToken);
    return response.data;
  }

  Future<dynamic> delete(String path, {Object? data, CancelToken? cancelToken}) async {
    final response = await _dio.delete<dynamic>(path, data: data, cancelToken: cancelToken);
    return response.data;
  }
}
