import 'package:vanglish/core/network/api_exception.dart';

/// Result of a call made through [ApiErrorHandler].
class ApiResult<T> {
  const ApiResult.success(this.data) : error = null;
  const ApiResult.failure(ApiException this.error) : data = null;

  final T? data;
  final ApiException? error;

  bool get isSuccess => error == null;
}
