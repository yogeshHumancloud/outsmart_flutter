// Generated API client for security endpoints
// This file is auto-generated. Do not edit manually.

import 'package:dio/dio.dart';
import '../models/api_security_alert_model.dart';

abstract class SecurityApi {
  Future<Response<ApiSecurityAlertModel>> triggerPanicAlert({
    required double latitude,
    required double longitude,
    String? message,
  });

  Future<Response<ApiSecurityAlertModel>> sendAlert({
    required String alertType,
    required double latitude,
    required double longitude,
    String? message,
  });

  Future<Response<List<ApiSecurityAlertModel>>> getAlertHistory({
    int? limit,
    String? lastAlertId,
  });

  Future<Response<List<ApiSecurityAlertModel>>> getNearbyAlerts({
    required double latitude,
    required double longitude,
    required double radiusKm,
  });

  Future<Response<void>> acknowledgeAlert({required String alertId});
}
