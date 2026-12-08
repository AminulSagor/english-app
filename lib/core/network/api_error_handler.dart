import 'package:dio/dio.dart';

import 'package:vanglish/core/network/api_exception.dart';
import 'package:vanglish/core/network/api_result.dart';
import 'package:vanglish/core/utils/app_logger.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';

/// Central wrapper for every service call made from a controller.
///
/// ```dart
/// final result = await ApiErrorHandler.call(
///   () => authService.login(payload),
/// );
/// if (!result.isSuccess) return;
/// ```
abstract final class ApiErrorHandler {
  static Future<ApiResult<T>> call<T>(Future<T> Function() request, {bool showError = true}) async {
    try {
      final data = await request();
      return ApiResult.success(data);
    } on DioException catch (e) {
      return _fail(ApiException.fromDio(e), showError: showError);
    } on ApiException catch (e) {
      return _fail(e, showError: showError);
    } catch (e, stackTrace) {
      AppLogger.error('Unexpected error', error: e, stackTrace: stackTrace);
      return _fail(
        const ApiException(message: 'Something went wrong. Please try again.'),
        showError: showError,
      );
    }
  }

  static ApiResult<T> _fail<T>(ApiException error, {required bool showError}) {
    AppLogger.error(error.toString());
    // 401 is handled by AuthInterceptor; cancelled requests are silent.
    final isSilent =
        error.type == ApiErrorType.cancelled || error.type == ApiErrorType.unauthorized;
    if (showError && !isSilent) {
      AppSnackbar.error(error.message);
    }
    return ApiResult.failure(error);
  }
}
