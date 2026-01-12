import '../entities/chat/chat.dart';

abstract class ChatRepository {
  Future<List<Conversation>> getInbox();
  Future<List<Message>> getMessages(String conversationId);
  Future<void> saveQuickReply(String shortcut, String content);
}
