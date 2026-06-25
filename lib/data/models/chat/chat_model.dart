class InboxModel {
  final String conversationId;
  final String buyerName;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;
  final bool? isEnquiry;
  final String? otherParticipantName;

  InboxModel({
    required this.conversationId,
    required this.buyerName,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
    this.isEnquiry,
    this.otherParticipantName,
  });

  factory InboxModel.fromJson(Map<String, dynamic> json) {
    return InboxModel(
      conversationId: json['conversation_id'] ?? '',
      buyerName: json['buyer_name'] ?? '',
      lastMessage: json['last_message'],
      lastMessageTime: json['last_message_time'] != null
          ? DateTime.parse(json['last_message_time'])
          : null,
      unreadCount: json['unread_count'] ?? 0,
      isEnquiry: json['is_enquiry'],
      otherParticipantName:
          json['other_participant_name'] ?? json['buyer_name'],
    );
  }
}

class MessageModel {
  final String messageId;
  final String senderId;
  final String content;
  final DateTime sentAt;
  final bool isMe;

  MessageModel({
    required this.messageId,
    required this.senderId,
    required this.content,
    required this.sentAt,
    this.isMe = false,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      messageId: json['message_id'] ?? '',
      senderId: json['sender_id'] ?? '',
      content: json['content'] ?? '',
      sentAt: json['sent_at'] != null
          ? DateTime.parse(json['sent_at'])
          : DateTime.now(),
      isMe: json['is_me'] ?? false,
    );
  }
}
