// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/socket/socket_service.dart';
// import '../../data/models/message_model.dart';
// import '../../data/repositories/chat_repository.dart';
//
// final chatProvider = StateNotifierProvider.family<
//     ChatNotifier,
//     AsyncValue<List<MessageModel>>,
//     String>((ref, conversationId) {
//   return ChatNotifier(conversationId);
// });
//
// class ChatNotifier
//     extends StateNotifier<AsyncValue<List<MessageModel>>> {
//   final String conversationId;
//   final ChatRepository _repo = ChatRepository();
//   final SocketService _socket = SocketService();
//
//   ChatNotifier(this.conversationId)
//       : super(const AsyncLoading()) {
//     loadMessages();
//     _listenSocket();
//   }
//
//   Future<void> loadMessages() async {
//     final messages =
//     await _repo.getMessages(conversationId);
//     state = AsyncData(messages);
//   }
//
//   void _listenSocket() {
//     _socket.on("message:new", (data) {
//       final msg = MessageModel.fromJson(data);
//       state = state.whenData((list) => [...list, msg]);
//     });
//
//     _socket.on("message:delivered", (data) {
//       _updateDelivered(data["messageId"]);
//     });
//
//     _socket.on("message:seen", (data) {
//       _updateSeen(data["messageId"]);
//     });
//
//     _socket.on("message:edited", (data) {
//       final updated =
//       MessageModel.fromJson(data);
//       state = state.whenData((list) =>
//           list
//               .map((m) =>
//           m.id == updated.id
//               ? updated
//               : m)
//               .toList());
//     });
//
//     _socket.on("message:deleted", (data) {
//       state = state.whenData((list) =>
//           list
//               .map((m) => m.id ==
//               data["messageId"]
//               ? m.copyWith(
//               content:
//               "This message was deleted")
//               : m)
//               .toList());
//     });
//
//     _socket.on("message:reaction", (data) {
//       state = state.whenData((list) =>
//           list
//               .map((m) => m.id ==
//               data["messageId"]
//               ? m.copyWith(
//               reactions:
//               data["reactions"])
//               : m)
//               .toList());
//     });
//   }
//
//   void _updateDelivered(String id) {
//     state = state.whenData((list) =>
//         list
//             .map((m) => m.id == id
//             ? m.copyWith(
//             deliveredTo: ["delivered"])
//             : m)
//             .toList());
//   }
//
//   void _updateSeen(String id) {
//     state = state.whenData((list) =>
//         list
//             .map((m) =>
//         m.id == id
//             ? m.copyWith(
//             seenBy: ["seen"])
//             : m)
//             .toList());
//   }
//
//   void sendMessage(String text,
//       {String? replyTo}) {
//     _socket.emit("sendMessage", {
//       "conversationId": conversationId,
//       "content": text,
//       "type": "text",
//       "replyTo": replyTo
//     });
//   }
//
//   void editMessage(String id, String text) {
//     _socket.emit("editMessage", {
//       "messageId": id,
//       "content": text
//     });
//   }
//
//   void deleteForMe(String id) {
//     _socket.emit("deleteForMe", {
//       "messageId": id
//     });
//   }
//
//   void deleteForEveryone(String id) {
//     _socket.emit("deleteForEveryone", {
//       "messageId": id
//     });
//   }
//
//   void react(String id, String emoji) {
//     _socket.emit("reactMessage", {
//       "messageId": id,
//       "emoji": emoji
//     });
//   }
// }
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/socket/socket_service.dart';
// import '../../data/models/message_model.dart';
// import '../../data/repositories/chat_repository.dart';
//
// final chatProvider = StateNotifierProvider.family<
//     ChatNotifier,
//     AsyncValue<List<MessageModel>>,
//     String>((ref, conversationId) {
//   return ChatNotifier(conversationId);
// });
//
// class ChatNotifier
//     extends StateNotifier<AsyncValue<List<MessageModel>>> {
//   final String conversationId;
//   final ChatRepository _repo = ChatRepository();
//   final SocketService _socket = SocketService();
//
//   ChatNotifier(this.conversationId)
//       : super(const AsyncLoading()) {
//     _init();
//   }
//
//   Future<void> _init() async {
//     await _socket.init();
//     await loadMessages();
//     _listenSocket();
//   }
//
//   Future<void> loadMessages() async {
//     try {
//       final messages =
//       await _repo.getMessages(conversationId);
//       state = AsyncData(messages);
//     } catch (e, st) {
//       state = AsyncError(e, st);
//     }
//   }
//
//   void _listenSocket() {
//     _socket.on("message:new", (data) {
//       final msg = MessageModel.fromJson(data);
//
//       // Only add if belongs to this conversation
//       if (msg.conversationId != conversationId) return;
//
//       state = state.whenData((list) => [...list, msg]);
//     });
//
//     _socket.on("message:edited", (data) {
//       final updated =
//       MessageModel.fromJson(data);
//
//       state = state.whenData((list) =>
//           list
//               .map((m) =>
//           m.id == updated.id ? updated : m)
//               .toList());
//     });
//
//     _socket.on("message:deleted", (data) {
//       state = state.whenData((list) =>
//           list
//               .map((m) => m.id ==
//               data["messageId"]
//               ? m.copyWith(
//               content:
//               "This message was deleted")
//               : m)
//               .toList());
//     });
//
//     _socket.on("message:reaction", (data) {
//       state = state.whenData((list) =>
//           list
//               .map((m) => m.id ==
//               data["messageId"]
//               ? m.copyWith(
//               reactions:
//               data["reactions"])
//               : m)
//               .toList());
//     });
//
//     _socket.on("message:delivered", (data) {
//       _updateDelivered(data["messageId"]);
//     });
//
//     _socket.on("message:seen", (data) {
//       _updateSeen(data["messageId"]);
//     });
//   }
//
//   void _updateDelivered(String id) {
//     state = state.whenData((list) =>
//         list
//             .map((m) => m.id == id
//             ? m.copyWith(
//             deliveredTo: ["ok"])
//             : m)
//             .toList());
//   }
//
//   void _updateSeen(String id) {
//     state = state.whenData((list) =>
//         list
//             .map((m) => m.id == id
//             ? m.copyWith(
//             seenBy: ["ok"])
//             : m)
//             .toList());
//   }
//
//   void sendMessage(String text,
//       {String? replyTo}) {
//     _socket.emit("sendMessage", {
//       "conversationId": conversationId,
//       "content": text,
//       "type": "text",
//       "replyTo": replyTo
//     });
//   }
//
//   void editMessage(String id, String text) {
//     _socket.emit("editMessage", {
//       "messageId": id,
//       "content": text
//     });
//   }
//
//   void deleteForMe(String id) {
//     _socket.emit("deleteForMe", {
//       "messageId": id
//     });
//   }
//
//   void deleteForEveryone(String id) {
//     _socket.emit("deleteForEveryone", {
//       "messageId": id
//     });
//   }
//
//   void react(String id, String emoji) {
//     _socket.emit("reactMessage", {
//       "messageId": id,
//       "emoji": emoji
//     });
//   }
// }

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/socket/socket_service.dart';
import '../../data/models/message_model.dart';
import '../../data/repositories/chat_repository.dart';

final chatProvider = StateNotifierProvider.family<
    ChatNotifier,
    AsyncValue<List<MessageModel>>,
    String>((ref, conversationId) {
  return ChatNotifier(conversationId);
});

class ChatNotifier
    extends StateNotifier<AsyncValue<List<MessageModel>>> {

  final String conversationId;
  final ChatRepository _repo = ChatRepository();
  final SocketService _socket = SocketService();

  ChatNotifier(this.conversationId)
      : super(const AsyncLoading()) {
    _init();
  }

  Future<void> _init() async {
    await _socket.init();
    await loadMessages();
    _listenSocket();
  }

  Future<void> loadMessages() async {
    try {
      final messages =
      await _repo.getMessages(conversationId);
      state = AsyncData(messages);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  // void _listenSocket() {
  //
  //   _socket.on("message:new", (data) {
  //     final msg = MessageModel.fromJson(data);
  //
  //     if (msg.conversationId != conversationId) return;
  //
  //     state = state.whenData((list) => [...list, msg]);
  //   });
  //
  //   _socket.on("message:edited", (data) {
  //     final updated = MessageModel.fromJson(data);
  //
  //     state = state.whenData((list) =>
  //         list.map((m) =>
  //         m.id == updated.id ? updated : m).toList());
  //   });
  //
  //   _socket.on("message:deleted", (data) {
  //     state = state.whenData((list) =>
  //         list.map((m) =>
  //         m.id == data["messageId"]
  //             ? m.copyWith(content: "This message was deleted")
  //             : m).toList());
  //   });
  // }


  // void _listenSocket() {
  //
  //   _socket.on("message:new", (data) {
  //     final msg = MessageModel.fromJson(data);
  //
  //     if (msg.conversationId != conversationId) return;
  //
  //     state = state.whenData((list) {
  //
  //       // 🔥 Remove temp message if exists
  //       final filtered = list.where((m) =>
  //       !(m.senderId == "temp" &&
  //           m.content == msg.content)).toList();
  //
  //       return [...filtered, msg];
  //     });
  //   });
  //
  //   _socket.on("message:edited", (data) {
  //     final updated = MessageModel.fromJson(data);
  //
  //     state = state.whenData((list) =>
  //         list.map((m) =>
  //         m.id == updated.id ? updated : m).toList());
  //   });
  //
  //   _socket.on("message:deleted", (data) {
  //     state = state.whenData((list) =>
  //         list.map((m) =>
  //         m.id == data["messageId"]
  //             ? m.copyWith(content: "This message was deleted")
  //             : m).toList());
  //   });
  // }


  void _listenSocket() {

    _socket.socket?.off("message:new");
    _socket.socket?.off("message:edited");
    _socket.socket?.off("message:deleted");

    // _socket.on("message:new", (data) {
    //   final msg = MessageModel.fromJson(data);
    //
    //   if (msg.conversationId != conversationId) return;
    //
    //   state = state.whenData((list) {
    //     if (list.any((m) => m.id == msg.id)) {
    //       return list; // 🔥 prevent duplicate
    //     }
    //     return [...list, msg];
    //   });
    // });

    _socket.on("message:new", (data) {
      final msg = MessageModel.fromJson(data);

      if (msg.conversationId != conversationId) return;

      state = state.whenData((list) {

        // 🔥 Remove temp message (match by content + sender)
        final filtered = list.where((m) =>
        !(m.senderId == msg.senderId &&
            m.content == msg.content &&
            m.id.length > 13) // temp id check
        ).toList();

        return [...filtered, msg];
      });
    });

    _socket.on("message:edited", (data) {
      final updated = MessageModel.fromJson(data);

      state = state.whenData((list) =>
          list.map((m) =>
          m.id == updated.id ? updated : m).toList());
    });

    _socket.on("message:deleted", (data) {
      state = state.whenData((list) =>
          list.map((m) =>
          m.id == data["messageId"]
              ? m.copyWith(content: "This message was deleted")
              : m).toList());
    });
  }

  // ✅ IMPORTANT: Optimistic UI added
  // void sendMessage(String text, {String? replyTo}) {
  //
  //   final tempMessage = MessageModel(
  //     id: DateTime.now().millisecondsSinceEpoch.toString(),
  //     conversationId: conversationId,
  //     content: text,
  //     senderId: "temp",
  //     isEdited: false,
  //     seenBy: [],
  //     deliveredTo: [],
  //     replyToId: replyTo,
  //     replyToContent: null,
  //     reactions: [],
  //   );
  //
  //   state = state.whenData((list) => [...list, tempMessage]);
  //
  //   _socket.emit("sendMessage", {
  //     "conversationId": conversationId,
  //     "content": text,
  //     "type": "text",
  //     "replyTo": replyTo
  //   });
  // }

  // void sendMessage(String text, String currentUserId,
  //     {String? replyTo})
  // {
  //
  //   final tempMessage = MessageModel(
  //     id: DateTime.now().millisecondsSinceEpoch.toString(),
  //     conversationId: conversationId,
  //     content: text,
  //     senderId: currentUserId, // ✅ use real id
  //     isEdited: false,
  //     seenBy: [],
  //     deliveredTo: [],
  //     replyToId: replyTo,
  //     replyToContent: null,
  //     reactions: [],
  //   );
  //
  //   state = state.whenData((list) => [...list, tempMessage]);
  //
  //   _socket.emit("sendMessage", {
  //     "conversationId": conversationId,
  //     "content": text,
  //     "type": "text",
  //     "replyTo": replyTo
  //   });
  // }

  void sendMessage(
      String text,
      String currentUserId, {
        String? replyTo,
        String? replyToContent,
      }) {

    final tempMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      conversationId: conversationId,
      content: text,
      senderId: currentUserId,
      isEdited: false,
      seenBy: [],
      deliveredTo: [],
      replyToId: replyTo,
      replyToContent: replyToContent, // ✅ FIX HERE
      reactions: [],
    );

    state = state.whenData((list) => [...list, tempMessage]);

    _socket.emit("sendMessage", {
      "conversationId": conversationId,
      "content": text,
      "type": "text",
      "replyTo": replyTo
    });
  }
  void editMessage(String id, String text) {
    _socket.emit("editMessage", {
      "messageId": id,
      "content": text
    });
  }

  void deleteForMe(String id) {
    _socket.emit("deleteForMe", {
      "messageId": id
    });
  }

  void deleteForEveryone(String id) {
    _socket.emit("deleteForEveryone", {
      "messageId": id
    });
  }

  // @override
  // void dispose() {
  //   _socket.dispose();
  //   super.dispose();
  // }

  @override
  void dispose() {
    _socket.socket?.off("message:new");
    _socket.socket?.off("message:edited");
    _socket.socket?.off("message:deleted");
    super.dispose();
  }
}