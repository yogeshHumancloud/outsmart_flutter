// Generated API model for chat message data
// This file is auto-generated. Do not edit manually.

import 'package:json_annotation/json_annotation.dart';

part 'api_chat_message_model.g.dart';

@JsonSerializable()
class ApiChatMessageModel {
  final String id;
  final String chatId;
  final String senderId;
  final String message;
  final String messageType;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isRead;
  final DateTime? readAt;
  final Map<String, dynamic>? metadata;
  final List<String>? attachments;

  const ApiChatMessageModel({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.message,
    required this.messageType,
    required this.createdAt,
    this.updatedAt,
    required this.isRead,
    this.readAt,
    this.metadata,
    this.attachments,
  });

  factory ApiChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ApiChatMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiChatMessageModelToJson(this);
}
