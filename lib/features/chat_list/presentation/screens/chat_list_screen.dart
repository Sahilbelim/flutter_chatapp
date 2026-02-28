// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/chat_list_provider.dart';
//
// class ChatListScreen extends ConsumerWidget {
//   const ChatListScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(chatListProvider);
//
//     return Scaffold(
//       backgroundColor: Colors.transparent,
//       body: SafeArea(
//         child: state.when(
//           loading: () =>
//           const Center(child: CircularProgressIndicator()),
//           error: (_, __) =>
//           const Center(child: Text("Error loading chats")),
//           data: (conversations) {
//             if (conversations.isEmpty) {
//               return const Center(
//                 child: Text("No conversations yet"),
//               );
//             }
//
//             return ListView.builder(
//               padding:
//               const EdgeInsets.symmetric(vertical: 12),
//               itemCount: conversations.length,
//               itemBuilder: (context, index) {
//                 final convo =
//                 conversations[index];
//                 return _chatTile(context, ref, convo);
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _chatTile(
//       BuildContext context,
//       WidgetRef ref,
//       dynamic convo) {
//     final bool hasUnread =
//         convo.unreadCount > 0;
//
//     return GestureDetector(
//       onTap: () async {
//         if (hasUnread) {
//           await ref
//               .read(chatListProvider.notifier)
//               .markSeen(convo.id);
//         }
//
//         // Navigate to chat screen
//         // context.push("/chat/${convo.id}");
//       },
//       child: Container(
//         margin:
//         const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.12),
//           borderRadius: BorderRadius.circular(25),
//           border: Border.all(
//               color: Colors.white.withOpacity(0.2)),
//         ),
//         child: Row(
//           children: [
//
//             /// Avatar
//             CircleAvatar(
//               radius: 26,
//               backgroundColor:
//               AppColors.primary.withOpacity(0.2),
//               child: Text(
//                 convo.otherUserName[0]
//                     .toUpperCase(),
//                 style: const TextStyle(
//                     fontWeight: FontWeight.bold),
//               ),
//             ),
//
//             const SizedBox(width: 14),
//
//             /// Name + Last message
//             Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                 CrossAxisAlignment.start,
//                 children: [
//
//                   Text(
//                     convo.otherUserName,
//                     style: TextStyle(
//                       fontWeight: hasUnread
//                           ? FontWeight.bold
//                           : FontWeight.w500,
//                       fontSize: 16,
//                     ),
//                   ),
//
//                   const SizedBox(height: 4),
//
//                   Text(
//                     convo.lastMessage ?? "",
//                     maxLines: 1,
//                     overflow:
//                     TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontWeight: hasUnread
//                           ? FontWeight.w600
//                           : FontWeight.w400,
//                       color: hasUnread
//                           ? Colors.black
//                           : Colors.black54,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             /// Unread Badge
//             if (hasUnread)
//               Container(
//                 padding:
//                 const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: AppColors.primary,
//                   shape: BoxShape.circle,
//                 ),
//                 child: Text(
//                   convo.unreadCount > 9
//                       ? "9+"
//                       : convo.unreadCount.toString(),
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 12,
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/chat_list_provider.dart';
// import '../../../chat/presentation/screens/chat_screen.dart';
// import '../../../auth/presentation/providers/auth_provider.dart';
//
// class ChatListScreen extends ConsumerWidget {
//   const ChatListScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(chatListProvider);
//     final currentUserId =
//         ref.read(authProvider).user!.id;
//
//     return Scaffold(
//       backgroundColor: Colors.transparent,
//       body: SafeArea(
//         child: state.when(
//           loading: () =>
//           const Center(child: CircularProgressIndicator()),
//           error: (_, __) =>
//           const Center(child: Text("Error loading chats")),
//           data: (conversations) {
//             if (conversations.isEmpty) {
//               return const Center(
//                 child: Text("No conversations yet"),
//               );
//             }
//
//             return ListView.builder(
//               padding:
//               const EdgeInsets.symmetric(vertical: 12),
//               itemCount: conversations.length,
//               itemBuilder: (context, index) {
//                 final convo = conversations[index];
//                 return _chatTile(
//                     context, ref, convo, currentUserId);
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _chatTile(
//       BuildContext context,
//       WidgetRef ref,
//       dynamic convo,
//       String currentUserId) {
//     final bool hasUnread =
//         convo.unreadCount > 0;
//
//     return GestureDetector(
//       onTap: () async {
//         if (hasUnread) {
//           await ref
//               .read(chatListProvider.notifier)
//               .markSeen(convo.id);
//         }
//
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => ChatScreen(
//               conversationId: convo.id,
//               userName: convo.otherUserName,
//               currentUserId: currentUserId,
//             ),
//           ),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.symmetric(
//             horizontal: 16, vertical: 6),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.12),
//           borderRadius: BorderRadius.circular(25),
//           border: Border.all(
//               color: Colors.white.withOpacity(0.2)),
//         ),
//         child: Row(
//           children: [
//
//             /// Avatar
//             CircleAvatar(
//               radius: 26,
//               backgroundColor:
//               AppColors.primary.withOpacity(0.2),
//               child: Text(
//                 convo.otherUserName[0]
//                     .toUpperCase(),
//                 style: const TextStyle(
//                     fontWeight: FontWeight.bold),
//               ),
//             ),
//
//             const SizedBox(width: 14),
//
//             /// Name + Last message
//             Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                 CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     convo.otherUserName,
//                     style: TextStyle(
//                       fontWeight: hasUnread
//                           ? FontWeight.bold
//                           : FontWeight.w500,
//                       fontSize: 16,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     convo.lastMessage ?? "",
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontWeight: hasUnread
//                           ? FontWeight.w600
//                           : FontWeight.w400,
//                       color: hasUnread
//                           ? Colors.black
//                           : Colors.black54,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             /// Unread Badge
//             if (hasUnread)
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: AppColors.primary,
//                   shape: BoxShape.circle,
//                 ),
//                 child: Text(
//                   convo.unreadCount > 9
//                       ? "9+"
//                       : convo.unreadCount.toString(),
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 12,
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/network/token_storage.dart';
import '../providers/chat_list_provider.dart';
import '../../../chat/presentation/screens/chat_screen.dart';

class ChatListScreen extends ConsumerWidget {
  const ChatListScreen({super.key});

  Future<String?> _getCurrentUserId() async {
    final token = await TokenStorage.getToken();
    if (token == null) return null;

    final decoded = JwtDecoder.decode(token);

    // 🔥 change key if needed
    return decoded["id"] ??
        decoded["_id"] ??
        decoded["userId"];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(chatListProvider);

    return FutureBuilder<String?>(
      future: _getCurrentUserId(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(
                child: CircularProgressIndicator()),
          );
        }

        final currentUserId = snapshot.data!;

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: state.when(
              loading: () => const Center(
                  child: CircularProgressIndicator()),
              error: (_, __) =>
              const Center(child: Text("Error loading chats")),
              data: (conversations) {
                if (conversations.isEmpty) {
                  return const Center(
                    child: Text("No conversations yet"),
                  );
                }

                return ListView.builder(
                  padding:
                  const EdgeInsets.symmetric(vertical: 12),
                  itemCount: conversations.length,
                  itemBuilder: (context, index) {
                    final convo = conversations[index];
                    return _chatTile(
                        context,
                        ref,
                        convo,
                        currentUserId);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _chatTile(
      BuildContext context,
      WidgetRef ref,
      dynamic convo,
      String currentUserId,
      ) {
    final bool hasUnread =
        convo.unreadCount > 0;

    return GestureDetector(
      onTap: () async {
        if (hasUnread) {
          await ref
              .read(chatListProvider.notifier)
              .markSeen(convo.id);
        }

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChatScreen(
              conversationId: convo.id,
              userName: convo.otherUserName,
              currentUserId: currentUserId,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
            horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
              color: Colors.white.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor:
              AppColors.primary.withOpacity(0.2),
              child: Text(
                convo.otherUserName[0]
                    .toUpperCase(),
                style: const TextStyle(
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    convo.otherUserName,
                    style: TextStyle(
                      fontWeight: hasUnread
                          ? FontWeight.bold
                          : FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    convo.lastMessage ?? "",
                    maxLines: 1,
                    overflow:
                    TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: hasUnread
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: hasUnread
                          ? Colors.black
                          : Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            if (hasUnread)
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  convo.unreadCount > 9
                      ? "9+"
                      : convo.unreadCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}