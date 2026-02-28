class ConversationModel {
  final String id;
  final String otherUserId;
  final String otherUserName;
  final String? avatar;
  final String? lastMessage;
  final String? lastMessageSenderId;
  final DateTime? updatedAt;
  final int unreadCount;

  ConversationModel({
    required this.id,
    required this.otherUserId,
    required this.otherUserName,
    this.avatar,
    this.lastMessage,
    this.lastMessageSenderId,
    this.updatedAt,
    required this.unreadCount,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    return ConversationModel(
      id: json["_id"],
      otherUserId: json["otherUser"]["_id"],
      otherUserName: json["otherUser"]["name"],
      avatar: json["otherUser"]["avatar"],
      lastMessage: json["lastMessage"]?["content"],
      lastMessageSenderId:
      json["lastMessage"]?["senderId"]?["_id"],
      updatedAt: json["updatedAt"] != null
          ? DateTime.parse(json["updatedAt"])
          : null,
      unreadCount: json["unreadCount"] ?? 0,
    );
  }
}