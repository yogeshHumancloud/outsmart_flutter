// Generated API model for user data
// This file is auto-generated. Do not edit manually.

import 'package:json_annotation/json_annotation.dart';

part 'api_user_model.g.dart';

@JsonSerializable()
class ApiUserModel {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? avatar;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isVerified;
  final Map<String, dynamic>? preferences;
  final List<String>? emergencyContacts;

  const ApiUserModel({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.avatar,
    required this.createdAt,
    required this.updatedAt,
    required this.isVerified,
    this.preferences,
    this.emergencyContacts,
  });

  factory ApiUserModel.fromJson(Map<String, dynamic> json) =>
      _$ApiUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiUserModelToJson(this);
}
