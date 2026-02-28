import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/conversation_model.dart';
import '../../data/repositories/chat_list_repository.dart';

final chatListProvider =
StateNotifierProvider<ChatListNotifier,
    AsyncValue<List<ConversationModel>>>(
      (ref) => ChatListNotifier(),
);

class ChatListNotifier
    extends StateNotifier<AsyncValue<List<ConversationModel>>> {
  ChatListNotifier() : super(const AsyncLoading()) {
    loadConversations();
  }

  final ChatListRepository _repo =
  ChatListRepository();

  Future<void> loadConversations() async {
    try {
      final conversations =
      await _repo.getConversations();
      state = AsyncData(conversations);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> markSeen(String id) async {
    await _repo.markSeen(id);

    state = state.whenData((list) {
      return list.map((c) {
        if (c.id == id) {
          return ConversationModel(
            id: c.id,
            otherUserId: c.otherUserId,
            otherUserName: c.otherUserName,
            avatar: c.avatar,
            lastMessage: c.lastMessage,
            lastMessageSenderId:
            c.lastMessageSenderId,
            updatedAt: c.updatedAt,
            unreadCount: 0,
          );
        }
        return c;
      }).toList();
    });
  }
}