import 'package:dio/dio.dart';

enum ApiErrorType {
  noInternet,
  timeout,
  unauthorized,
  badRequest,
  notFound,
  server,
  cancelled,
  unknown,
}

/// A typed API failure with a user-friendly message.
class ApiException implements Exception {
  const ApiException({required this.message, this.type = ApiErrorType.unknown, this.statusCode});

  final String message;
  final ApiErrorType type;
  final int? statusCode;

  factory ApiException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException(message: _Messages.timeout, type: ApiErrorType.timeout);
      case DioExceptionType.connectionError:
        return const ApiException(message: _Messages.noInternet, type: ApiErrorType.noInternet);
      case DioExceptionType.cancel:
        return const ApiException(message: _Messages.cancelled, type: ApiErrorType.cancelled);
      case DioExceptionType.badResponse:
        return _fromResponse(error.response);
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return const ApiException(message: _Messages.unknown);
    }
  }

  static ApiException _fromResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;
    final serverMessage = _extractMessage(response?.data);

    final type = switch (statusCode) {
      401 || 403 => ApiErrorType.unauthorized,
      404 => ApiErrorType.notFound,
      final code? when code >= 500 => ApiErrorType.server,
      final code? when code >= 400 => ApiErrorType.badRequest,
      _ => ApiErrorType.unknown,
    };

    final fallback = switch (type) {
      ApiErrorType.unauthorized => _Messages.unauthorized,
      ApiErrorType.notFound => _Messages.notFound,
      ApiErrorType.server => _Messages.server,
      _ => _Messages.unknown,
    };

    return ApiException(message: serverMessage ?? fallback, type: type, statusCode: statusCode);
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'];
      if (message is String && message.isNotEmpty) return message;
    }
    return null;
  }

  @override
  String toString() => 'ApiException($statusCode, $type): $message';
}

abstract final class _Messages {
  static const String timeout = 'The request timed out. Please try again.';
  static const String noInternet = 'No internet connection. Please check your network.';
  static const String cancelled = 'The request was cancelled.';
  static const String unauthorized = 'Your session has expired. Please log in again.';
  static const String notFound = 'The requested item was not found.';
  static const String server = 'Server error. Please try again later.';
  static const String unknown = 'Something went wrong. Please try again.';
}
