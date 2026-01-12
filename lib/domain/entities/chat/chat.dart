class Conversation {
  final String id;
  final String buyerName;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;

  Conversation({
    required this.id,
    required this.buyerName,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
  });
}

class Message {
  final String id;
  final String senderId;
  final String content;
  final DateTime sentAt;
  final bool isMe;

  Message({
    required this.id,
    required this.senderId,
    required this.content,
    required this.sentAt,
    required this.isMe,
  });
}
