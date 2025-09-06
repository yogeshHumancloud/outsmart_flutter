// Generated API client for chat endpoints
// This file is auto-generated. Do not edit manually.

import 'package:dio/dio.dart';
import '../models/api_chat_message_model.dart';

abstract class ChatApi {
  Future<Response<ApiChatMessageModel>> sendMessage({
    required String chatId,
    required String message,
    String? messageType,
  });

  Future<Response<List<ApiChatMessageModel>>> getMessages({
    required String chatId,
    int? limit,
    String? lastMessageId,
  });

  Future<Response<void>> deleteMessage({required String messageId});

  Future<Response<void>> markAsRead({
    required String chatId,
    required String messageId,
  });

  Future<Response<List<String>>> getChatList();

  Future<Response<String>> createChat({
    required List<String> participantIds,
    String? chatName,
  });
}
