// Generated API model for security alert data
// This file is auto-generated. Do not edit manually.

import 'package:json_annotation/json_annotation.dart';

part 'api_security_alert_model.g.dart';

@JsonSerializable()
class ApiSecurityAlertModel {
  final String id;
  final String userId;
  final String alertType;
  final double latitude;
  final double longitude;
  final String? message;
  final DateTime createdAt;
  final String status;
  final DateTime? acknowledgedAt;
  final String? acknowledgedBy;
  final Map<String, dynamic>? metadata;

  const ApiSecurityAlertModel({
    required this.id,
    required this.userId,
    required this.alertType,
    required this.latitude,
    required this.longitude,
    this.message,
    required this.createdAt,
    required this.status,
    this.acknowledgedAt,
    this.acknowledgedBy,
    this.metadata,
  });

  factory ApiSecurityAlertModel.fromJson(Map<String, dynamic> json) =>
      _$ApiSecurityAlertModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiSecurityAlertModelToJson(this);
}
