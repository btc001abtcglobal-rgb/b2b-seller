import '/core/errors/exceptions.dart';
import '/core/errors/failure.dart';
import '/data/datasources/chat_remote_ds.dart';
import '/data/models/chat/chat_model.dart';
import '/domain/entities/chat/chat.dart';
import '/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;

  ChatRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Conversation>> getInbox() async {
    try {
      final models = await remoteDataSource.getInbox();
      return models.map((m) => _toConversation(m)).toList();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<List<Message>> getMessages(String conversationId) async {
    try {
      final models = await remoteDataSource.getMessages(conversationId);
      return models.map((m) => _toMessage(m)).toList();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> saveQuickReply(String shortcut, String content) async {
    try {
      await remoteDataSource.sendQuickReply(shortcut, content);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Message> sendMessage(String conversationId, String content) async {
    try {
      final model = await remoteDataSource.sendMessage(conversationId, content);
      return _toMessage(model);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  Conversation _toConversation(InboxModel model) {
    return Conversation(
      id: model.conversationId,
      buyerName: model.buyerName,
      lastMessage: model.lastMessage,
      lastMessageTime: model.lastMessageTime,
      unreadCount: model.unreadCount,
      isEnquiry: model.isEnquiry,
      otherParticipantName: model.otherParticipantName,
    );
  }

  Message _toMessage(MessageModel model) {
    return Message(
      id: model.messageId,
      senderId: model.senderId,
      content: model.content,
      sentAt: model.sentAt,
      isMe: model.isMe,
    );
  }
}
