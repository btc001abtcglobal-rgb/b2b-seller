import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/chat/chat_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<InboxModel>> getInbox();
  Future<List<MessageModel>> getMessages(String conversationId);
  Future<MessageModel> sendMessage(String conversationId, String content);
  Future<void> sendQuickReply(String shortcut, String content);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final DioClient dioClient;

  ChatRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<InboxModel>> getInbox() async {
    try {
      final response = await dioClient.get(ApiConfig.chatInbox);
      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((json) => InboxModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch inbox');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to fetch inbox'));
    }
  }

  @override
  Future<List<MessageModel>> getMessages(String conversationId) async {
    try {
      final response = await dioClient.get(
        ApiConfig.chatMessages(conversationId),
      );
      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((json) => MessageModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch messages');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch messages'),
      );
    }
  }

  @override
  Future<MessageModel> sendMessage(
    String conversationId,
    String content,
  ) async {
    try {
      final response = await dioClient.post(
        ApiConfig.chatMessages(conversationId),
        data: {'content': content},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return MessageModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to send message');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to send message'));
    }
  }

  @override
  Future<void> sendQuickReply(String shortcut, String content) async {
    try {
      final response = await dioClient.post(
        ApiConfig.quickReplies,
        data: {'shortcut': shortcut, 'content': content},
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(message: 'Failed to save quick reply');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to save quick reply'),
      );
    }
  }

  String _handleError(dynamic e, String defaultMessage) {
    if (e is DioException) {
      if (e.response?.data != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic>) {
          if (data['detail'] != null) {
            final detail = data['detail'];
            if (detail is List && detail.isNotEmpty) {
              return detail[0]['msg'] ?? defaultMessage;
            } else if (detail is String) {
              return detail;
            }
          }
          return data['message'] ??
              data['error'] ??
              data['detail']?.toString() ??
              defaultMessage;
        }
      }
      return e.message ?? defaultMessage;
    }
    return e.toString();
  }
}
