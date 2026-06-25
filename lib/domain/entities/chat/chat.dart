class Conversation {
  final String id;
  final String buyerName;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;
  final bool? isEnquiry;
  final String? otherParticipantName;

  Conversation({
    required this.id,
    required this.buyerName,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
    this.isEnquiry,
    this.otherParticipantName,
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
