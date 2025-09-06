// Generated API client for authentication endpoints
// This file is auto-generated. Do not edit manually.

import 'package:dio/dio.dart';
import '../models/api_user_model.dart';

abstract class AuthApi {
  Future<Response<ApiUserModel>> signIn({
    required String email,
    required String password,
  });

  Future<Response<ApiUserModel>> signUp({
    required String email,
    required String password,
    required String name,
  });

  Future<Response<void>> signOut();

  Future<Response<ApiUserModel>> verifyOtp({
    required String otp,
    required String sessionId,
  });

  Future<Response<void>> resendOtp({required String sessionId});
}
