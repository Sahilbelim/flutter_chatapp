// // import 'package:flutter/material.dart';
// //
// // class RequestScreen extends StatelessWidget {
// //   const RequestScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return const Scaffold(
// //       body: Center(child: Text("Request Screen")),
// //     );
// //   }
// // }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/request_provider.dart';
// import '../providers/request_count_provider.dart';
//
// class RequestScreen extends ConsumerWidget {
//   const RequestScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//
//     final requestState = ref.watch(requestProvider);
//
//     return Scaffold(
//       backgroundColor: Colors.transparent,
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               AppColors.gradientStart,
//               AppColors.gradientEnd,
//             ],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: requestState.when(
//           loading: () => const Center(child: CircularProgressIndicator()),
//           // error: (e, _) => Center(child: Text("Error: $e")),
//           error: (e, _) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(Icons.lock_outline, size: 50),
//                   const SizedBox(height: 10),
//                   const Text(
//                     "Session Expired",
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 8),
//                   const Text("Please login again"),
//                 ],
//               ),
//             );
//           },
//           data: (requests) {
//
//             if (requests.isEmpty) {
//               return const Center(
//                 child: Text(
//                   "No pending requests 🤝",
//                   style: TextStyle(fontSize: 16),
//                 ),
//               );
//             }
//
//             return RefreshIndicator(
//               onRefresh: () async {
//                 await ref.read(requestProvider.notifier).loadRequests();
//                 await ref.read(requestCountProvider.notifier).load();
//               },
//               child: ListView.builder(
//                 padding: const EdgeInsets.all(20),
//                 itemCount: requests.length,
//                 itemBuilder: (context, index) {
//
//                   final request = requests[index];
//                   final user = request["fromUser"];
//
//                   return _requestCard(
//                     context,
//                     ref,
//                     request["_id"],
//                     user["name"],
//                     user["email"],
//                   );
//                 },
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _requestCard(
//       BuildContext context,
//       WidgetRef ref,
//       String id,
//       String name,
//       String email,
//       ) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 15),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(25),
//         child: BackdropFilter(
//           filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
//           child: Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.18),
//               borderRadius: BorderRadius.circular(25),
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.3),
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 Row(
//                   children: [
//                     CircleAvatar(
//                       radius: 25,
//                       backgroundColor:
//                       AppColors.primary.withOpacity(0.2),
//                       child: Text(
//                         name[0],
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.primary,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 15),
//                     Column(
//                       crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           name,
//                           style: const TextStyle(
//                               fontWeight: FontWeight.bold),
//                         ),
//                         Text(
//                           email,
//                           style: TextStyle(
//                             color: Colors.black
//                                 .withOpacity(0.6),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 Row(
//                   children: [
//                     Expanded(
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor:
//                           AppColors.primary,
//                           shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(20),
//                           ),
//                         ),
//                         onPressed: () async {
//                           await ref
//                               .read(requestProvider.notifier)
//                               .accept(id);
//
//                           await ref
//                               .read(requestCountProvider.notifier)
//                               .load();
//                         },
//                         child: const Text("Accept"),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: OutlinedButton(
//                         style: OutlinedButton.styleFrom(
//                           foregroundColor: Colors.red,
//                           side: const BorderSide(
//                             color: Colors.red,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(20),
//                           ),
//                         ),
//                         onPressed: () async {
//                           await ref
//                               .read(requestProvider.notifier)
//                               .reject(id);
//
//                           await ref
//                               .read(requestCountProvider.notifier)
//                               .load();
//                         },
//                         child: const Text("Reject"),
//                       ),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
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
// import '../providers/request_provider.dart';
//
// class RequestsScreen extends ConsumerWidget {
//   const RequestsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final requestsState = ref.watch(requestProvider);
//
//     return SafeArea(
//       child: Column(
//         children: [
//
//           const SizedBox(height: 15),
//
//           const Text(
//             "Pending Requests",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//
//           const SizedBox(height: 20),
//
//           Expanded(
//             child: requestsState.when(
//               data: (requests) {
//
//                 if (requests.isEmpty) {
//                   return const Center(
//                     child: Text("No Pending Requests"),
//                   );
//                 }
//
//                 return ListView.builder(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   itemCount: requests.length,
//                   itemBuilder: (context, index) {
//                     return _requestCard(
//                       context,
//                       ref,
//                       requests[index],
//                     );
//                   },
//                 );
//               },
//               loading: () =>
//               const Center(child: CircularProgressIndicator()),
//               error: (e, _) =>
//                   Center(child: Text("Error: $e")),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Widget _requestCard(
//   //     BuildContext context,
//   //     WidgetRef ref,
//   //     dynamic request,
//   //     )
//   // {
//   //   final user = request["fromUser"];
//   //   final String name = user?["name"] ?? "";
//   //   final String email = user?["email"] ?? "";
//   //   final String requestId = request["_id"];
//   //
//   //   final String initial =
//   //   name.isNotEmpty ? name[0].toUpperCase() : "?";
//   //
//   //   return Container(
//   //     margin: const EdgeInsets.only(bottom: 18),
//   //     padding: const EdgeInsets.all(18),
//   //     decoration: BoxDecoration(
//   //       color: Colors.white.withOpacity(0.18),
//   //       borderRadius: BorderRadius.circular(30),
//   //       border: Border.all(
//   //         color: Colors.white.withOpacity(0.25),
//   //       ),
//   //     ),
//   //     child: Row(
//   //       children: [
//   //
//   //         /// Avatar
//   //         Container(
//   //           height: 55,
//   //           width: 55,
//   //           decoration: BoxDecoration(
//   //             shape: BoxShape.circle,
//   //             gradient: LinearGradient(
//   //               colors: [
//   //                 AppColors.primary.withOpacity(0.8),
//   //                 AppColors.primary.withOpacity(0.4),
//   //               ],
//   //             ),
//   //           ),
//   //           alignment: Alignment.center,
//   //           child: Text(
//   //             initial,
//   //             style: const TextStyle(
//   //               fontSize: 22,
//   //               fontWeight: FontWeight.bold,
//   //               color: Colors.white,
//   //             ),
//   //           ),
//   //         ),
//   //
//   //         const SizedBox(width: 18),
//   //
//   //         /// Name + Email
//   //         Expanded(
//   //           child: Column(
//   //             crossAxisAlignment: CrossAxisAlignment.start,
//   //             children: [
//   //               Text(
//   //                 name,
//   //                 style: const TextStyle(
//   //                   fontSize: 16,
//   //                   fontWeight: FontWeight.w700,
//   //                 ),
//   //               ),
//   //               const SizedBox(height: 4),
//   //               Text(
//   //                 email,
//   //                 style: TextStyle(
//   //                   fontSize: 13,
//   //                   color: Colors.black.withOpacity(0.6),
//   //                 ),
//   //               ),
//   //             ],
//   //           ),
//   //         ),
//   //
//   //         /// ACCEPT BUTTON
//   //         GestureDetector(
//   //           onTap: () async {
//   //             await ref
//   //                 .read(requestProvider.notifier)
//   //                 .accept(requestId);
//   //
//   //             ScaffoldMessenger.of(context).showSnackBar(
//   //               SnackBar(
//   //                 content: Text("$name accepted ✅"),
//   //               ),
//   //             );
//   //           },
//   //           child: Container(
//   //             padding: const EdgeInsets.symmetric(
//   //                 horizontal: 14, vertical: 8),
//   //             decoration: BoxDecoration(
//   //               color: Colors.green,
//   //               borderRadius: BorderRadius.circular(20),
//   //             ),
//   //             child: const Text(
//   //               "Accept",
//   //               style: TextStyle(
//   //                 color: Colors.white,
//   //                 fontSize: 12,
//   //                 fontWeight: FontWeight.w600,
//   //               ),
//   //             ),
//   //           ),
//   //         ),
//   //
//   //         const SizedBox(width: 8),
//   //
//   //         /// REJECT BUTTON
//   //         GestureDetector(
//   //           onTap: () async {
//   //             await ref
//   //                 .read(requestProvider.notifier)
//   //                 .reject(requestId);
//   //
//   //             ScaffoldMessenger.of(context).showSnackBar(
//   //               SnackBar(
//   //                 content: Text("$name rejected ❌"),
//   //               ),
//   //             );
//   //           },
//   //           child: Container(
//   //             padding: const EdgeInsets.symmetric(
//   //                 horizontal: 14, vertical: 8),
//   //             decoration: BoxDecoration(
//   //               color: Colors.red,
//   //               borderRadius: BorderRadius.circular(20),
//   //             ),
//   //             child: const Text(
//   //               "Reject",
//   //               style: TextStyle(
//   //                 color: Colors.white,
//   //                 fontSize: 12,
//   //                 fontWeight: FontWeight.w600,
//   //               ),
//   //             ),
//   //           ),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }
//
//   Widget _requestCard(
//       BuildContext context,
//       WidgetRef ref,
//       dynamic request,
//       ) {
//
//     /// 🔥 Fix Here Based On Real API Key
//     final user = request["from"] ?? request["fromUser"];
//
//     final String name = user?["name"] ?? "Unknown User";
//     final String email = user?["email"] ?? "No email";
//     final String requestId = request["_id"];
//
//     final String initial =
//     name.isNotEmpty ? name[0].toUpperCase() : "?";
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 18),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.18),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.25),
//         ),
//       ),
//       child: Row(
//         children: [
//
//           /// Avatar
//           Container(
//             height: 55,
//             width: 55,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.primary.withOpacity(0.8),
//                   AppColors.primary.withOpacity(0.4),
//                 ],
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               initial,
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 16),
//
//           /// 🔥 NAME + EMAIL (THIS WAS MISSING IN YOUR UI)
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   email,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.black.withOpacity(0.6),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           /// ACCEPT
//           GestureDetector(
//             onTap: () async {
//               await ref
//                   .read(requestProvider.notifier)
//                   .accept(requestId);
//             },
//             child: Container(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 14, vertical: 8),
//               decoration: BoxDecoration(
//                 color: Colors.green,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: const Text(
//                 "Accept",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 8),
//
//           /// REJECT
//           GestureDetector(
//             onTap: () async {
//               await ref
//                   .read(requestProvider.notifier)
//                   .reject(requestId);
//             },
//             child: Container(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 14, vertical: 8),
//               decoration: BoxDecoration(
//                 color: Colors.red,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: const Text(
//                 "Reject",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:test_chat/features/chat_list/presentation/providers/chat_list_provider.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/request_provider.dart';
//
// class RequestsScreen extends ConsumerWidget {
//   const RequestsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final requestsState = ref.watch(requestProvider);
//
//     return SafeArea(
//       child: requestsState.when(
//         data: (requests) {
//           if (requests.isEmpty) {
//             return const Center(
//               child: Text(
//                 "No pending requests",
//                 style: TextStyle(fontSize: 15),
//               ),
//             );
//           }
//
//           return ListView.builder(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//             itemCount: requests.length,
//             itemBuilder: (context, index) {
//               return _requestCard(context, ref, requests[index]);
//             },
//           );
//         },
//         loading: () =>
//         const Center(child: CircularProgressIndicator()),
//         error: (e, _) =>
//             Center(child: Text("Error: $e")),
//       ),
//     );
//   }
//
//   Widget _requestCard(
//       BuildContext context,
//       WidgetRef ref,
//       dynamic request,
//       ) {
//     final user = request["from"] ?? request["fromUser"];
//
//     final String name = user?["name"] ?? "Unknown User";
//     final String email = user?["email"] ?? "No email";
//     final String requestId = request["_id"];
//
//     final String initial =
//     name.isNotEmpty ? name[0].toUpperCase() : "?";
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(28),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.25),
//         ),
//       ),
//       child: Row(
//         children: [
//
//           /// Avatar
//           Container(
//             height: 52,
//             width: 52,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.primary.withOpacity(0.85),
//                   AppColors.primary.withOpacity(0.5),
//                 ],
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               initial,
//               style: const TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 16),
//
//           /// Name + Email (Auto Ellipsis)
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   email,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.black.withOpacity(0.6),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           const SizedBox(width: 10),
//
//           /// Accept Icon
//           _actionButton(
//             icon: Icons.check_rounded,
//             color: AppColors.primary,
//             onTap: () async {
//               // await ref
//               //     .read(requestProvider.notifier)
//               //     .accept(requestId);
//               await ref
//                   .read(requestProvider.notifier)
//                   .accept(requestId);
//
// // 🔥 FORCE CHAT LIST RELOAD
//               ref.invalidate(chatListProvider);
//             },
//           ),
//
//           const SizedBox(width: 8),
//
//           /// Reject Icon
//           _actionButton(
//             icon: Icons.close_rounded,
//             color: Colors.redAccent,
//             onTap: () async {
//               await ref
//                   .read(requestProvider.notifier)
//                   .reject(requestId);
//             },
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _actionButton({
//     required IconData icon,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       borderRadius: BorderRadius.circular(30),
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         height: 40,
//         width: 40,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: color.withOpacity(0.12),
//         ),
//         child: Icon(
//           icon,
//           size: 20,
//           color: color,
//         ),
//       ),
//     );
//   }
// }

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_chat/features/chat_list/presentation/providers/chat_list_provider.dart';
import 'package:test_chat/features/search/presentation/providers/search_provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/request_provider.dart';

class RequestsScreen extends ConsumerWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requestsState = ref.watch(requestProvider);

    return SafeArea(
      child: requestsState.when(
        data: (requests) {
          if (requests.isEmpty) {
            return const Center(
              child: Text(
                "No pending requests",
                style: TextStyle(fontSize: 15),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              return _requestCard(context, ref, requests[index]);
            },
          );
        },
        loading: () =>
        const Center(child: CircularProgressIndicator()),
        error: (e, _) =>
            Center(child: Text("Error: $e")),
      ),
    );
  }

  Widget _requestCard(
      BuildContext context,
      WidgetRef ref,
      dynamic request,
      ) {
    final user = request["from"];
    final String name = user?["name"] ?? "Unknown User";
    final String email = user?["email"] ?? "No email";
    final String requestId = request["_id"];
    final String initial =
    name.isNotEmpty ? name[0].toUpperCase() : "?";

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding:
      const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.white.withOpacity(0.25),
        ),
      ),
      child: Row(
        children: [
          /// Avatar
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withOpacity(0.85),
                  AppColors.primary.withOpacity(0.5),
                ],
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              initial,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(width: 16),

          /// Name + Email
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          /// ACCEPT
          _actionButton(
            icon: Icons.check_rounded,
            color: AppColors.primary,
            onTap: () async {
              await ref.read(requestProvider.notifier)
                  .accept(requestId);

              await ref.read(chatListProvider.notifier)
                  .loadConversations();

              await ref.read(searchProvider.notifier)
                  .loadAllUsers();

              await ref.read(requestProvider.notifier)
                  .loadPendingRequests();
            },
          ),

          const SizedBox(width: 8),

          /// REJECT
          _actionButton(
            icon: Icons.close_rounded,
            color: Colors.redAccent,
            onTap: () async {
              await ref.read(requestProvider.notifier)
                  .reject(requestId);

              await ref.read(searchProvider.notifier)
                  .loadAllUsers();

              await ref.read(requestProvider.notifier)
                  .loadPendingRequests();
            },
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.12),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }
}