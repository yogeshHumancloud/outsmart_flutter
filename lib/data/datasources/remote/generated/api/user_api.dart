// Generated API client for user endpoints
// This file is auto-generated. Do not edit manually.

import 'package:dio/dio.dart';
import '../models/api_user_model.dart';

abstract class UserApi {
  Future<Response<ApiUserModel>> getProfile();

  Future<Response<ApiUserModel>> updateProfile({
    required Map<String, dynamic> userData,
  });

  Future<Response<void>> deleteAccount();

  Future<Response<List<ApiUserModel>>> getEmergencyContacts();

  Future<Response<ApiUserModel>> addEmergencyContact({
    required String contactId,
  });

  Future<Response<void>> removeEmergencyContact({required String contactId});
}
