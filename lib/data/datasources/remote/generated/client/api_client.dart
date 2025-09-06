// Generated API client
// This file is auto-generated. Do not edit manually.

import 'package:dio/dio.dart';
import 'api_interceptors.dart';

class GeneratedApiClient {
  late final Dio _dio;

  GeneratedApiClient({String? baseUrl, List<Interceptor>? interceptors}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? 'https://api.outsmartsafety.com',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add default interceptors
    _dio.interceptors.addAll([
      ApiLoggingInterceptor(),
      ApiAuthInterceptor(),
      ApiErrorInterceptor(),
    ]);

    // Add custom interceptors
    if (interceptors != null) {
      _dio.interceptors.addAll(interceptors);
    }
  }

  Dio get dio => _dio;

  void updateBaseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }

  void updateHeaders(Map<String, String> headers) {
    _dio.options.headers.addAll(headers);
  }

  void addInterceptor(Interceptor interceptor) {
    _dio.interceptors.add(interceptor);
  }

  void dispose() {
    _dio.close();
  }
}
