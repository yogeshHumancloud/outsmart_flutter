// Generated API interceptors
// This file is auto-generated. Do not edit manually.

import 'package:dio/dio.dart';
import '../../../../../core/utils/logger.dart';

class ApiLoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.debug('API Request: ${options.method} ${options.uri}');
    if (options.data != null) {
      AppLogger.debug('Request Data: ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLogger.debug(
      'API Response: ${response.statusCode} ${response.requestOptions.uri}',
    );
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Log API error with additional context for Sentry
    AppLogger.error(
      'API Error: ${err.message} - ${err.requestOptions.method} ${err.requestOptions.uri}',
      err,
      err.stackTrace,
    );

    // Add additional context to Sentry
    AppLogger.setContext('api_error', {
      'method': err.requestOptions.method,
      'url': err.requestOptions.uri.toString(),
      'status_code': err.response?.statusCode,
      'response_data': err.response?.data?.toString() ?? 'No response data',
      'error_type': err.type.name,
    });

    super.onError(err, handler);
  }
}

class ApiAuthInterceptor extends Interceptor {
  String? _accessToken;

  void setAccessToken(String? token) {
    _accessToken = token;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_accessToken != null) {
      options.headers['Authorization'] = 'Bearer $_accessToken';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // Token expired or invalid
      _accessToken = null;
      AppLogger.warning('Authentication token expired or invalid');
      // TODO: Trigger refresh token flow or logout
    }
    super.onError(err, handler);
  }
}

class ApiErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Log critical API errors to Sentry for monitoring
    AppLogger.error(
      'Critical API Error: ${err.type.name} - ${err.requestOptions.uri}',
      err,
      err.stackTrace,
    );

    // Transform API errors to standardized format
    final customError = _transformError(err);
    super.onError(customError, handler);
  }

  DioException _transformError(DioException error) {
    String message;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = 'Connection timeout. Please check your internet connection.';
        break;
      case DioExceptionType.badResponse:
        message =
            _extractErrorMessage(error.response?.data) ??
            'Server error occurred. Please try again.';
        break;
      case DioExceptionType.cancel:
        message = 'Request was cancelled.';
        break;
      case DioExceptionType.connectionError:
        message = 'No internet connection. Please check your network.';
        break;
      default:
        message = 'An unexpected error occurred. Please try again.';
    }

    return DioException(
      requestOptions: error.requestOptions,
      response: error.response,
      type: error.type,
      error: error.error,
      message: message,
    );
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] ?? data['error'] ?? data['detail'];
    }
    return null;
  }
}
