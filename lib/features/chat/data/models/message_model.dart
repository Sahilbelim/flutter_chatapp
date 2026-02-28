// class MessageModel {
//   final String id;
//   final String content;
//   final String senderId;
//   final bool isEdited;
//   final List<String> seenBy;
//   final List<String> deliveredTo;
//   final String? replyToId;
//   final String? replyToContent;
//   final List<dynamic> reactions;
//
//   MessageModel({
//     required this.id,
//     required this.content,
//     required this.senderId,
//     required this.isEdited,
//     required this.seenBy,
//     required this.deliveredTo,
//     this.replyToId,
//     this.replyToContent,
//     required this.reactions,
//   });
//
//   bool isSeen(String currentUserId) =>
//       seenBy.contains(currentUserId);
//
//   bool isDelivered(String currentUserId) =>
//       deliveredTo.contains(currentUserId);
//
//   MessageModel copyWith({
//     String? content,
//     bool? isEdited,
//     List<String>? seenBy,
//     List<String>? deliveredTo,
//     List<dynamic>? reactions,
//   }) {
//     return MessageModel(
//       id: id,
//       content: content ?? this.content,
//       senderId: senderId,
//       isEdited: isEdited ?? this.isEdited,
//       seenBy: seenBy ?? this.seenBy,
//       deliveredTo: deliveredTo ?? this.deliveredTo,
//       replyToId: replyToId,
//       replyToContent: replyToContent,
//       reactions: reactions ?? this.reactions,
//     );
//   }
//
//   factory MessageModel.fromJson(Map<String, dynamic> json) {
//     return MessageModel(
//       id: json["_id"],
//       content: json["content"],
//       senderId: json["senderId"]["_id"],
//       isEdited: json["isEdited"] ?? false,
//       seenBy: List<String>.from(json["seenBy"] ?? []),
//       deliveredTo: List<String>.from(json["deliveredTo"] ?? []),
//       replyToId: json["replyTo"]?["_id"],
//       replyToContent: json["replyTo"]?["content"],
//       reactions: json["reactions"] ?? [],
//     );
//   }
// }

class MessageModel {
  final String id;
  final String conversationId; // ✅ ADD THIS
  final String content;
  final String senderId;
  final bool isEdited;
  final List<String> seenBy;
  final List<String> deliveredTo;
  final String? replyToId;
  final String? replyToContent;
  final List<dynamic> reactions;

  MessageModel({
    required this.id,
    required this.conversationId, // ✅ ADD
    required this.content,
    required this.senderId,
    required this.isEdited,
    required this.seenBy,
    required this.deliveredTo,
    this.replyToId,
    this.replyToContent,
    required this.reactions,
  });

  bool isSeen(String currentUserId) =>
      seenBy.contains(currentUserId);

  bool isDelivered(String currentUserId) =>
      deliveredTo.contains(currentUserId);

  MessageModel copyWith({
    String? content,
    bool? isEdited,
    List<String>? seenBy,
    List<String>? deliveredTo,
    List<dynamic>? reactions,
  }) {
    return MessageModel(
      id: id,
      conversationId: conversationId, // ✅ KEEP
      content: content ?? this.content,
      senderId: senderId,
      isEdited: isEdited ?? this.isEdited,
      seenBy: seenBy ?? this.seenBy,
      deliveredTo: deliveredTo ?? this.deliveredTo,
      replyToId: replyToId,
      replyToContent: replyToContent,
      reactions: reactions ?? this.reactions,
    );
  }

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json["_id"],
      conversationId: json["conversationId"], // ✅ ADD THIS
      content: json["content"],
      senderId: json["senderId"]["_id"],
      isEdited: json["isEdited"] ?? false,
      seenBy: List<String>.from(json["seenBy"] ?? []),
      deliveredTo:
      List<String>.from(json["deliveredTo"] ?? []),
      replyToId: json["replyTo"]?["_id"],
      replyToContent:
      json["replyTo"]?["content"],
      reactions: json["reactions"] ?? [],
    );
  }
}