// // // import 'dart:ui';
// // // import 'package:flutter/material.dart';
// // // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // // import '../../../../core/constants/app_colors.dart';
// // // import '../providers/chat_provider.dart';
// // // import '../../data/models/message_model.dart';
// // //
// // // class ChatScreen extends ConsumerStatefulWidget {
// // //   final String conversationId;
// // //   final String userName;
// // //   final String currentUserId;
// // //
// // //   const ChatScreen({
// // //     super.key,
// // //     required this.conversationId,
// // //     required this.userName,
// // //     required this.currentUserId,
// // //   });
// // //
// // //   @override
// // //   ConsumerState<ChatScreen> createState() =>
// // //       _ChatScreenState();
// // // }
// // //
// // // class _ChatScreenState
// // //     extends ConsumerState<ChatScreen> {
// // //   final TextEditingController _controller =
// // //   TextEditingController();
// // //
// // //   String? replyToId;
// // //   String? replyToContent;
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final state =
// // //     ref.watch(chatProvider(widget.conversationId));
// // //
// // //     return Scaffold(
// // //       backgroundColor: Colors.transparent,
// // //       body: Container(
// // //         decoration: const BoxDecoration(
// // //           gradient: LinearGradient(
// // //             colors: [
// // //               AppColors.gradientStart,
// // //               AppColors.gradientEnd,
// // //             ],
// // //           ),
// // //         ),
// // //         child: SafeArea(
// // //           child: Column(
// // //             children: [
// // //
// // //               /// Top Bar
// // //               Padding(
// // //                 padding:
// // //                 const EdgeInsets.all(16),
// // //                 child: Row(
// // //                   children: [
// // //                     IconButton(
// // //                       icon: const Icon(
// // //                           Icons.arrow_back),
// // //                       onPressed: () =>
// // //                           Navigator.pop(
// // //                               context),
// // //                     ),
// // //                     Text(
// // //                       widget.userName,
// // //                       style:
// // //                       const TextStyle(
// // //                         fontSize: 18,
// // //                         fontWeight:
// // //                         FontWeight.w600,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //
// // //               /// Messages
// // //               Expanded(
// // //                 child: state.when(
// // //                   loading: () =>
// // //                   const Center(
// // //                       child:
// // //                       CircularProgressIndicator()),
// // //                   error: (_, __) =>
// // //                   const Center(
// // //                       child: Text(
// // //                           "Error")),
// // //                   data: (messages) {
// // //                     return ListView.builder(
// // //                       padding:
// // //                       const EdgeInsets
// // //                           .all(16),
// // //                       itemCount:
// // //                       messages.length,
// // //                       itemBuilder:
// // //                           (context, index) {
// // //                         final msg =
// // //                         messages[index];
// // //                         return _bubble(
// // //                             msg);
// // //                       },
// // //                     );
// // //                   },
// // //                 ),
// // //               ),
// // //
// // //               if (replyToContent != null)
// // //                 Container(
// // //                   padding:
// // //                   const EdgeInsets
// // //                       .all(12),
// // //                   color: Colors.white
// // //                       .withOpacity(0.2),
// // //                   child: Row(
// // //                     children: [
// // //                       Expanded(
// // //                         child: Text(
// // //                             replyToContent!),
// // //                       ),
// // //                       IconButton(
// // //                           onPressed: () {
// // //                             setState(() {
// // //                               replyToId =
// // //                               null;
// // //                               replyToContent =
// // //                               null;
// // //                             });
// // //                           },
// // //                           icon: const Icon(
// // //                               Icons.close))
// // //                     ],
// // //                   ),
// // //                 ),
// // //
// // //               /// Input
// // //               Padding(
// // //                 padding:
// // //                 const EdgeInsets
// // //                     .all(16),
// // //                 child: Row(
// // //                   children: [
// // //                     Expanded(
// // //                       child: Container(
// // //                         padding:
// // //                         const EdgeInsets
// // //                             .symmetric(
// // //                             horizontal:
// // //                             16),
// // //                         decoration:
// // //                         BoxDecoration(
// // //                           color: Colors
// // //                               .white
// // //                               .withOpacity(
// // //                               0.2),
// // //                           borderRadius:
// // //                           BorderRadius
// // //                               .circular(
// // //                               25),
// // //                         ),
// // //                         child: TextField(
// // //                           controller:
// // //                           _controller,
// // //                           decoration:
// // //                           const InputDecoration(
// // //                             border:
// // //                             InputBorder
// // //                                 .none,
// // //                             hintText:
// // //                             "Type message",
// // //                           ),
// // //                         ),
// // //                       ),
// // //                     ),
// // //                     IconButton(
// // //                       icon: const Icon(
// // //                           Icons.send),
// // //                       onPressed: () {
// // //                         if (_controller
// // //                             .text
// // //                             .trim()
// // //                             .isEmpty)
// // //                           return;
// // //
// // //                         ref
// // //                             .read(chatProvider(
// // //                             widget
// // //                                 .conversationId)
// // //                             .notifier)
// // //                             // .sendMessage(
// // //                             // _controller
// // //                             //     .text
// // //                             //     .trim(),
// // //                             // replyTo:
// // //                             // replyToId);
// // //                         //     .sendMessage(
// // //                         //   _controller.text.trim(),
// // //                         //   widget.currentUserId,
// // //                         //   replyTo: replyToId,
// // //                         // );
// // //                             .sendMessage(
// // //                           _controller.text.trim(),
// // //                           widget.currentUserId,
// // //                           replyTo: replyToId,
// // //                           replyToContent: replyToContent,
// // //                         );
// // //                         _controller
// // //                             .clear();
// // //                         setState(() {
// // //                           replyToId =
// // //                           null;
// // //                           replyToContent =
// // //                           null;
// // //                         });
// // //                       },
// // //                     )
// // //                   ],
// // //                 ),
// // //               )
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _bubble(MessageModel msg) {
// // //     final bool isMe =
// // //         msg.senderId ==
// // //             widget.currentUserId;
// // //
// // //     return GestureDetector(
// // //       onLongPress: () =>
// // //           _showOptions(msg),
// // //       child: Align(
// // //         alignment: isMe
// // //             ? Alignment.centerRight
// // //             : Alignment.centerLeft,
// // //         child: Container(
// // //           margin:
// // //           const EdgeInsets
// // //               .symmetric(
// // //               vertical: 6),
// // //           padding:
// // //           const EdgeInsets
// // //               .all(14),
// // //           decoration:
// // //           BoxDecoration(
// // //             color: isMe
// // //                 ? AppColors.primary
// // //                 .withOpacity(
// // //                 0.15)
// // //                 : Colors.white
// // //                 .withOpacity(
// // //                 0.15),
// // //             borderRadius:
// // //             BorderRadius
// // //                 .circular(22),
// // //             border: Border.all(
// // //               color: Colors
// // //                   .white
// // //                   .withOpacity(
// // //                   0.25),
// // //             ),
// // //           ),
// // //           child: Column(
// // //             crossAxisAlignment:
// // //             CrossAxisAlignment
// // //                 .end,
// // //             children: [
// // //
// // //               if (msg.replyToContent !=
// // //                   null)
// // //                 Container(
// // //                   padding:
// // //                   const EdgeInsets
// // //                       .all(8),
// // //                   margin:
// // //                   const EdgeInsets
// // //                       .only(
// // //                       bottom:
// // //                       6),
// // //                   decoration:
// // //                   BoxDecoration(
// // //                     color: Colors
// // //                         .white
// // //                         .withOpacity(
// // //                         0.1),
// // //                     borderRadius:
// // //                     BorderRadius
// // //                         .circular(
// // //                         12),
// // //                   ),
// // //                   child: Text(
// // //                       msg.replyToContent!),
// // //                 ),
// // //
// // //               Text(msg.content),
// // //
// // //               const SizedBox(
// // //                   height: 4),
// // //
// // //               Row(
// // //                 mainAxisSize:
// // //                 MainAxisSize.min,
// // //                 children: [
// // //                   if (msg.isEdited)
// // //                     const Text(
// // //                       "edited",
// // //                       style: TextStyle(
// // //                           fontSize:
// // //                           10),
// // //                     ),
// // //                   const SizedBox(
// // //                       width: 4),
// // //                   if (isMe)
// // //                     _tick(msg),
// // //                 ],
// // //               )
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _tick(MessageModel msg) {
// // //     if (msg.seenBy.isNotEmpty) {
// // //       return const Icon(
// // //           Icons.done_all,
// // //           size: 16,
// // //           color: Colors.blue);
// // //     } else if (msg
// // //         .deliveredTo.isNotEmpty) {
// // //       return const Icon(
// // //           Icons.done_all,
// // //           size: 16,
// // //           color: Colors.grey);
// // //     } else {
// // //       return const Icon(Icons.check,
// // //           size: 16,
// // //           color: Colors.grey);
// // //     }
// // //   }
// // //
// // //   void _showOptions(MessageModel msg) {
// // //     showModalBottomSheet(
// // //       context: context,
// // //       builder: (_) {
// // //         return Container(
// // //           padding:
// // //           const EdgeInsets
// // //               .all(16),
// // //           child: Column(
// // //             mainAxisSize:
// // //             MainAxisSize.min,
// // //             children: [
// // //               ListTile(
// // //                 title:
// // //                 const Text(
// // //                     "Reply"),
// // //                 onTap: () {
// // //                   setState(() {
// // //                     replyToId =
// // //                         msg.id;
// // //                     replyToContent =
// // //                         msg.content;
// // //                   });
// // //                   Navigator.pop(
// // //                       context);
// // //                 },
// // //               ),
// // //               ListTile(
// // //                 title:
// // //                 const Text(
// // //                     "Edit"),
// // //                 onTap: () {
// // //                   ref
// // //                       .read(chatProvider(widget
// // //                       .conversationId)
// // //                       .notifier)
// // //                       .editMessage(
// // //                       msg.id,
// // //                       "Edited message");
// // //                   Navigator.pop(
// // //                       context);
// // //                 },
// // //               ),
// // //               ListTile(
// // //                 title: const Text(
// // //                     "Delete for me"),
// // //                 onTap: () {
// // //                   ref
// // //                       .read(chatProvider(widget
// // //                       .conversationId)
// // //                       .notifier)
// // //                       .deleteForMe(
// // //                       msg.id);
// // //                   Navigator.pop(
// // //                       context);
// // //                 },
// // //               ),
// // //               ListTile(
// // //                 title: const Text(
// // //                     "Delete for everyone"),
// // //                 onTap: () {
// // //                   ref
// // //                       .read(chatProvider(widget
// // //                       .conversationId)
// // //                       .notifier)
// // //                       .deleteForEveryone(
// // //                       msg.id);
// // //                   Navigator.pop(
// // //                       context);
// // //                 },
// // //               ),
// // //             ],
// // //           ),
// // //         );
// // //       },
// // //     );
// // //   }
// // // }
// //
// // import 'dart:ui';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import '../../../../core/constants/app_colors.dart';
// // import '../providers/chat_provider.dart';
// // import '../../data/models/message_model.dart';
// //
// // class ChatScreen extends ConsumerStatefulWidget {
// //   final String conversationId;
// //   final String userName;
// //   final String currentUserId;
// //
// //   const ChatScreen({
// //     super.key,
// //     required this.conversationId,
// //     required this.userName,
// //     required this.currentUserId,
// //   });
// //
// //   @override
// //   ConsumerState<ChatScreen> createState() =>
// //       _ChatScreenState();
// // }
// //
// // class _ChatScreenState
// //     extends ConsumerState<ChatScreen> {
// //
// //   final TextEditingController _controller =
// //   TextEditingController();
// //
// //   final ScrollController _scrollController =
// //   ScrollController();
// //
// //   String? replyToId;
// //   String? replyToContent;
// //
// //   void _scrollToBottom() {
// //     Future.delayed(const Duration(milliseconds: 100), () {
// //       if (_scrollController.hasClients) {
// //         _scrollController.animateTo(
// //           _scrollController.position.maxScrollExtent,
// //           duration: const Duration(milliseconds: 300),
// //           curve: Curves.easeOut,
// //         );
// //       }
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final state =
// //     ref.watch(chatProvider(widget.conversationId));
// //
// //     return Scaffold(
// //       backgroundColor: Colors.transparent,
// //       body: Container(
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [
// //               AppColors.gradientStart,
// //               AppColors.gradientEnd,
// //             ],
// //           ),
// //         ),
// //         child: SafeArea(
// //           child: Column(
// //             children: [
// //
// //               /// Top Bar
// //               Padding(
// //                 padding: const EdgeInsets.all(16),
// //                 child: Row(
// //                   children: [
// //                     IconButton(
// //                       icon: const Icon(Icons.arrow_back),
// //                       onPressed: () =>
// //                           Navigator.pop(context),
// //                     ),
// //                     Text(
// //                       widget.userName,
// //                       style: const TextStyle(
// //                         fontSize: 18,
// //                         fontWeight: FontWeight.w600,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //
// //               /// Messages
// //               Expanded(
// //                 child: state.when(
// //                   loading: () =>
// //                   const Center(
// //                       child:
// //                       CircularProgressIndicator()),
// //                   error: (_, __) =>
// //                   const Center(child: Text("Error")),
// //                   data: (messages) {
// //
// //                     _scrollToBottom();
// //
// //                     return ListView.builder(
// //                       controller: _scrollController,
// //                       padding:
// //                       const EdgeInsets.symmetric(
// //                           horizontal: 16,
// //                           vertical: 8),
// //                       itemCount: messages.length,
// //                       itemBuilder: (context, index) {
// //                         return _bubble(
// //                             messages[index]);
// //                       },
// //                     );
// //                   },
// //                 ),
// //               ),
// //
// //               /// Reply Preview
// //               if (replyToContent != null)
// //                 _buildReplyPreview(),
// //
// //               /// Input
// //               _buildInputField(),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   // ===============================
// //   // MESSAGE BUBBLE
// //   // ===============================
// //   // Widget _bubble(MessageModel msg) {
// //   //   final bool isMe =
// //   //       msg.senderId == widget.currentUserId;
// //   //
// //   //   return Align(
// //   //     alignment: isMe
// //   //         ? Alignment.centerRight
// //   //         : Alignment.centerLeft,
// //   //     child: Container(
// //   //       constraints: BoxConstraints(
// //   //         maxWidth:
// //   //         MediaQuery.of(context).size.width *
// //   //             0.75,
// //   //       ),
// //   //       margin:
// //   //       const EdgeInsets.symmetric(vertical: 6),
// //   //       padding:
// //   //       const EdgeInsets.symmetric(
// //   //           horizontal: 14,
// //   //           vertical: 10),
// //   //       decoration: BoxDecoration(
// //   //         color: isMe
// //   //             ? AppColors.primary
// //   //             .withOpacity(0.20)
// //   //             : Colors.white.withOpacity(0.15),
// //   //         borderRadius:
// //   //         BorderRadius.circular(20),
// //   //         border: Border.all(
// //   //           color: Colors.white.withOpacity(0.25),
// //   //         ),
// //   //       ),
// //   //       child: Column(
// //   //         crossAxisAlignment:
// //   //         CrossAxisAlignment.start,
// //   //         children: [
// //   //
// //   //           if (msg.replyToContent != null)
// //   //             Container(
// //   //               margin:
// //   //               const EdgeInsets.only(
// //   //                   bottom: 6),
// //   //               padding:
// //   //               const EdgeInsets.all(8),
// //   //               decoration: BoxDecoration(
// //   //                 color: Colors.white
// //   //                     .withOpacity(0.10),
// //   //                 borderRadius:
// //   //                 BorderRadius.circular(
// //   //                     12),
// //   //               ),
// //   //               child: Text(
// //   //                 msg.replyToContent!,
// //   //                 style: const TextStyle(
// //   //                     fontSize: 12,
// //   //                     fontStyle:
// //   //                     FontStyle.italic),
// //   //               ),
// //   //             ),
// //   //
// //   //           Text(
// //   //             msg.content,
// //   //             style: const TextStyle(
// //   //                 fontSize: 15),
// //   //           ),
// //   //
// //   //           const SizedBox(height: 4),
// //   //
// //   //           Row(
// //   //             mainAxisAlignment:
// //   //             MainAxisAlignment.end,
// //   //             children: [
// //   //               if (msg.isEdited)
// //   //                 const Text(
// //   //                   "edited",
// //   //                   style: TextStyle(
// //   //                       fontSize: 10),
// //   //                 ),
// //   //               const SizedBox(width: 4),
// //   //               if (isMe) _tick(msg),
// //   //             ],
// //   //           )
// //   //         ],
// //   //       ),
// //   //     ),
// //   //   );
// //   // }
// //
// //   Widget _bubble(MessageModel msg) {
// //     final bool isMe =
// //         msg.senderId == widget.currentUserId;
// //
// //     return GestureDetector(
// //       onLongPress: () => _showOptions(msg), // ✅ LONG PRESS BACK
// //       child: Align(
// //         alignment: isMe
// //             ? Alignment.centerRight
// //             : Alignment.centerLeft,
// //         child: ConstrainedBox(
// //           constraints: BoxConstraints(
// //             maxWidth:
// //             MediaQuery.of(context).size.width * 0.75,
// //           ),
// //           child: IntrinsicWidth( // ✅ THIS MAKES WIDTH BASED ON CONTENT
// //             child: Container(
// //               margin:
// //               const EdgeInsets.symmetric(vertical: 6),
// //               padding: const EdgeInsets.symmetric(
// //                   horizontal: 14,
// //                   vertical: 10),
// //               decoration: BoxDecoration(
// //                 color: isMe
// //                     ? AppColors.primary
// //                     .withOpacity(0.20)
// //                     : Colors.white.withOpacity(0.15),
// //                 borderRadius:
// //                 BorderRadius.circular(20),
// //                 border: Border.all(
// //                   color: Colors.white.withOpacity(0.25),
// //                 ),
// //               ),
// //               child: Column(
// //                 crossAxisAlignment:
// //                 CrossAxisAlignment.start,
// //                 mainAxisSize: MainAxisSize.min, // ✅ IMPORTANT
// //                 children: [
// //
// //                   if (msg.replyToContent != null)
// //                     Container(
// //                       margin:
// //                       const EdgeInsets.only(bottom: 6),
// //                       padding:
// //                       const EdgeInsets.all(8),
// //                       decoration: BoxDecoration(
// //                         color: Colors.white
// //                             .withOpacity(0.10),
// //                         borderRadius:
// //                         BorderRadius.circular(12),
// //                       ),
// //                       child: Text(
// //                         msg.replyToContent!,
// //                         style: const TextStyle(
// //                             fontSize: 12,
// //                             fontStyle:
// //                             FontStyle.italic),
// //                       ),
// //                     ),
// //
// //                   Text(
// //                     msg.content,
// //                     style:
// //                     const TextStyle(fontSize: 15),
// //                   ),
// //
// //                   const SizedBox(height: 4),
// //
// //                   Row(
// //                     mainAxisAlignment:
// //                     MainAxisAlignment.end,
// //                     mainAxisSize: MainAxisSize.min,
// //                     children: [
// //                       if (msg.isEdited)
// //                         const Text(
// //                           "edited",
// //                           style:
// //                           TextStyle(fontSize: 10),
// //                         ),
// //                       const SizedBox(width: 4),
// //                       if (isMe) _tick(msg),
// //                     ],
// //                   )
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //   // ===============================
// //   // TICK UI
// //   // ===============================
// //   Widget _tick(MessageModel msg) {
// //     if (msg.seenBy.isNotEmpty) {
// //       return const Icon(
// //         Icons.done_all,
// //         size: 14,
// //         color: Colors.blue,
// //       );
// //     } else if (msg.deliveredTo.isNotEmpty) {
// //       return const Icon(
// //         Icons.done_all,
// //         size: 14,
// //         color: Colors.grey,
// //       );
// //     } else {
// //       return const Icon(
// //         Icons.check,
// //         size: 14,
// //         color: Colors.grey,
// //       );
// //     }
// //   }
// //
// //   // ===============================
// //   // REPLY PREVIEW
// //   // ===============================
// //   Widget _buildReplyPreview() {
// //     return Container(
// //       margin:
// //       const EdgeInsets.symmetric(
// //           horizontal: 16),
// //       padding:
// //       const EdgeInsets.all(12),
// //       decoration: BoxDecoration(
// //         color:
// //         Colors.white.withOpacity(0.15),
// //         borderRadius:
// //         BorderRadius.circular(18),
// //       ),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: Text(
// //               replyToContent!,
// //               style:
// //               const TextStyle(fontSize: 13),
// //             ),
// //           ),
// //           IconButton(
// //               onPressed: () {
// //                 setState(() {
// //                   replyToId = null;
// //                   replyToContent = null;
// //                 });
// //               },
// //               icon:
// //               const Icon(Icons.close,
// //                   size: 18))
// //         ],
// //       ),
// //     );
// //   }
// //
// //   // ===============================
// //   // INPUT FIELD
// //   // ===============================
// //   Widget _buildInputField() {
// //     return Padding(
// //       padding:
// //       const EdgeInsets.all(16),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: ClipRRect(
// //               borderRadius:
// //               BorderRadius.circular(
// //                   25),
// //               child: BackdropFilter(
// //                 filter: ImageFilter.blur(
// //                     sigmaX: 20,
// //                     sigmaY: 20),
// //                 child: Container(
// //                   padding:
// //                   const EdgeInsets
// //                       .symmetric(
// //                       horizontal:
// //                       16),
// //                   decoration:
// //                   BoxDecoration(
// //                     color: Colors.white
// //                         .withOpacity(
// //                         0.18),
// //                     borderRadius:
// //                     BorderRadius
// //                         .circular(
// //                         25),
// //                     border: Border.all(
// //                         color: Colors
// //                             .white
// //                             .withOpacity(
// //                             0.25)),
// //                   ),
// //                   child: TextField(
// //                     controller:
// //                     _controller,
// //                     decoration:
// //                     const InputDecoration(
// //                       border:
// //                       InputBorder.none,
// //                       hintText:
// //                       "Type message",
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ),
// //           const SizedBox(width: 8),
// //           Container(
// //             decoration:
// //             BoxDecoration(
// //               shape: BoxShape.circle,
// //               color: AppColors.primary
// //                   .withOpacity(0.25),
// //             ),
// //             child: IconButton(
// //               icon: const Icon(
// //                 Icons.send,
// //                 size: 20,
// //               ),
// //               onPressed: () {
// //                 if (_controller.text
// //                     .trim()
// //                     .isEmpty) return;
// //
// //                 ref
// //                     .read(chatProvider(widget
// //                     .conversationId)
// //                     .notifier)
// //                     .sendMessage(
// //                   _controller.text
// //                       .trim(),
// //                   widget
// //                       .currentUserId,
// //                   replyTo:
// //                   replyToId,
// //                   replyToContent:
// //                   replyToContent,
// //                 );
// //
// //                 _controller.clear();
// //
// //                 setState(() {
// //                   replyToId = null;
// //                   replyToContent =
// //                   null;
// //                 });
// //
// //                 _scrollToBottom();
// //               },
// //             ),
// //           )
// //         ],
// //       ),
// //     );
// //   }
// // }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/chat_provider.dart';
// import '../../data/models/message_model.dart';
//
// class ChatScreen extends ConsumerStatefulWidget {
//   final String conversationId;
//   final String userName;
//   final String currentUserId;
//
//   const ChatScreen({
//     super.key,
//     required this.conversationId,
//     required this.userName,
//     required this.currentUserId,
//   });
//
//   @override
//   ConsumerState<ChatScreen> createState() =>
//       _ChatScreenState();
// }
//
// class _ChatScreenState extends ConsumerState<ChatScreen> {
//
//   final TextEditingController _controller =
//   TextEditingController();
//
//   final ScrollController _scrollController =
//   ScrollController();
//
//   String? replyToId;
//   String? replyToContent;
//
//   void _scrollToBottom() {
//     Future.delayed(const Duration(milliseconds: 100), () {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final state =
//     ref.watch(chatProvider(widget.conversationId));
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
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//
//               /// ===============================
//               /// TOP BAR
//               /// ===============================
//               Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                     Text(
//                       widget.userName,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               /// ===============================
//               /// MESSAGES
//               /// ===============================
//               Expanded(
//                 child: state.when(
//                   loading: () => const Center(
//                       child: CircularProgressIndicator()),
//                   error: (_, __) =>
//                   const Center(child: Text("Error")),
//                   data: (messages) {
//
//                     _scrollToBottom();
//
//                     return ListView.builder(
//                       controller: _scrollController,
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 8),
//                       itemCount: messages.length,
//                       itemBuilder: (context, index) {
//                         return _bubble(messages[index]);
//                       },
//                     );
//                   },
//                 ),
//               ),
//
//               if (replyToContent != null)
//                 _buildReplyPreview(),
//
//               _buildInputField(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// MESSAGE BUBBLE
//   /// ==========================================================
//   Widget _bubble(MessageModel msg) {
//     final bool isMe =
//         msg.senderId == widget.currentUserId;
//
//     return GestureDetector(
//       onLongPress: () => _showOptions(msg), // ✅ FIXED
//       child: Align(
//         alignment: isMe
//             ? Alignment.centerRight
//             : Alignment.centerLeft,
//         child: ConstrainedBox(
//           constraints: BoxConstraints(
//             maxWidth:
//             MediaQuery.of(context).size.width * 0.75,
//           ),
//           child: IntrinsicWidth(
//             child: Container(
//               margin: const EdgeInsets.symmetric(
//                   vertical: 6),
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 14,
//                   vertical: 10),
//               decoration: BoxDecoration(
//                 color: isMe
//                     ? AppColors.primary
//                     .withOpacity(0.20)
//                     : Colors.white
//                     .withOpacity(0.15),
//                 borderRadius:
//                 BorderRadius.circular(20),
//                 border: Border.all(
//                   color: Colors.white
//                       .withOpacity(0.25),
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment:
//                 CrossAxisAlignment.start,
//                 mainAxisSize:
//                 MainAxisSize.min,
//                 children: [
//
//                   /// Reply Preview Inside Bubble
//                   if (msg.replyToContent != null)
//                     Container(
//                       margin: const EdgeInsets.only(
//                           bottom: 6),
//                       padding:
//                       const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: Colors.white
//                             .withOpacity(0.10),
//                         borderRadius:
//                         BorderRadius.circular(
//                             12),
//                       ),
//                       child: Text(
//                         msg.replyToContent!,
//                         style: const TextStyle(
//                             fontSize: 12,
//                             fontStyle:
//                             FontStyle.italic),
//                       ),
//                     ),
//
//                   /// Message Text
//                   Text(
//                     msg.content,
//                     style: const TextStyle(
//                         fontSize: 15),
//                   ),
//
//                   const SizedBox(height: 4),
//
//                   /// Edited + Tick Row
//                   Row(
//                     mainAxisAlignment:
//                     MainAxisAlignment.end,
//                     mainAxisSize:
//                     MainAxisSize.min,
//                     children: [
//                       if (msg.isEdited)
//                         const Text(
//                           "edited",
//                           style: TextStyle(
//                               fontSize: 10),
//                         ),
//                       const SizedBox(width: 4),
//                       if (isMe) _tick(msg),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// TICK
//   /// ==========================================================
//   Widget _tick(MessageModel msg) {
//     if (msg.seenBy.isNotEmpty) {
//       return const Icon(
//         Icons.done_all,
//         size: 14,
//         color: Colors.blue,
//       );
//     } else if (msg.deliveredTo.isNotEmpty) {
//       return const Icon(
//         Icons.done_all,
//         size: 14,
//         color: Colors.grey,
//       );
//     } else {
//       return const Icon(
//         Icons.check,
//         size: 14,
//         color: Colors.grey,
//       );
//     }
//   }
//
//   /// ==========================================================
//   /// REPLY PREVIEW BAR
//   /// ==========================================================
//   Widget _buildReplyPreview() {
//     return Container(
//       margin: const EdgeInsets.symmetric(
//           horizontal: 16),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color:
//         Colors.white.withOpacity(0.15),
//         borderRadius:
//         BorderRadius.circular(18),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               replyToContent!,
//               style:
//               const TextStyle(fontSize: 13),
//             ),
//           ),
//           IconButton(
//               onPressed: () {
//                 setState(() {
//                   replyToId = null;
//                   replyToContent = null;
//                 });
//               },
//               icon: const Icon(
//                   Icons.close,
//                   size: 18))
//         ],
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// INPUT FIELD
//   /// ==========================================================
//   Widget _buildInputField() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         children: [
//           Expanded(
//             child: ClipRRect(
//               borderRadius:
//               BorderRadius.circular(25),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(
//                     sigmaX: 20,
//                     sigmaY: 20),
//                 child: Container(
//                   padding:
//                   const EdgeInsets.symmetric(
//                       horizontal: 16),
//                   decoration:
//                   BoxDecoration(
//                     color: Colors.white
//                         .withOpacity(0.18),
//                     borderRadius:
//                     BorderRadius.circular(
//                         25),
//                     border: Border.all(
//                         color: Colors.white
//                             .withOpacity(
//                             0.25)),
//                   ),
//                   child: TextField(
//                     controller:
//                     _controller,
//                     decoration:
//                     const InputDecoration(
//                       border:
//                       InputBorder.none,
//                       hintText:
//                       "Type message",
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           Container(
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: AppColors.primary
//                   .withOpacity(0.25),
//             ),
//             child: IconButton(
//               icon: const Icon(
//                 Icons.send,
//                 size: 20,
//               ),
//               onPressed: () {
//                 if (_controller.text
//                     .trim()
//                     .isEmpty) return;
//
//                 ref
//                     .read(chatProvider(widget
//                     .conversationId)
//                     .notifier)
//                     .sendMessage(
//                   _controller.text.trim(),
//                   widget.currentUserId,
//                   replyTo: replyToId,
//                   replyToContent:
//                   replyToContent,
//                 );
//
//                 _controller.clear();
//
//                 setState(() {
//                   replyToId = null;
//                   replyToContent = null;
//                 });
//
//                 _scrollToBottom();
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// LONG PRESS OPTIONS
//   /// ==========================================================
//   void _showOptions(MessageModel msg) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor:
//       Colors.transparent,
//       builder: (_) {
//         return Container(
//           padding:
//           const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white
//                 .withOpacity(0.15),
//             borderRadius:
//             const BorderRadius.vertical(
//                 top: Radius.circular(
//                     25)),
//           ),
//           child: Column(
//             mainAxisSize:
//             MainAxisSize.min,
//             children: [
//
//               ListTile(
//                 title:
//                 const Text("Reply"),
//                 onTap: () {
//                   setState(() {
//                     replyToId = msg.id;
//                     replyToContent =
//                         msg.content;
//                   });
//                   Navigator.pop(
//                       context);
//                 },
//               ),
//
//               ListTile(
//                 title:
//                 const Text("Edit"),
//                 onTap: () {
//                   ref
//                       .read(chatProvider(widget
//                       .conversationId)
//                       .notifier)
//                       .editMessage(
//                       msg.id,
//                       "Edited message");
//                   Navigator.pop(
//                       context);
//                 },
//               ),
//
//               ListTile(
//                 title: const Text(
//                     "Delete for me"),
//                 onTap: () {
//                   ref
//                       .read(chatProvider(widget
//                       .conversationId)
//                       .notifier)
//                       .deleteForMe(
//                       msg.id);
//                   Navigator.pop(
//                       context);
//                 },
//               ),
//
//               ListTile(
//                 title: const Text(
//                     "Delete for everyone"),
//                 onTap: () {
//                   ref
//                       .read(chatProvider(widget
//                       .conversationId)
//                       .notifier)
//                       .deleteForEveryone(
//                       msg.id);
//                   Navigator.pop(
//                       context);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/chat_provider.dart';
// import '../../data/models/message_model.dart';
//
// class ChatScreen extends ConsumerStatefulWidget {
//   final String conversationId;
//   final String userName;
//   final String currentUserId;
//
//   const ChatScreen({
//     super.key,
//     required this.conversationId,
//     required this.userName,
//     required this.currentUserId,
//   });
//
//   @override
//   ConsumerState<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends ConsumerState<ChatScreen> {
//   final TextEditingController _controller = TextEditingController();
//   final ScrollController _scrollController = ScrollController();
//
//   String? replyToId;
//   String? replyToContent;
//
//   void _scrollToBottom() {
//     Future.delayed(const Duration(milliseconds: 100), () {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 250),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(chatProvider(widget.conversationId));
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
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//
//               /// TOP BAR
//               Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                     Text(
//                       widget.userName,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               /// MESSAGE LIST
//               Expanded(
//                 child: state.when(
//                   loading: () =>
//                   const Center(child: CircularProgressIndicator()),
//                   error: (_, __) =>
//                   const Center(child: Text("Error")),
//                   data: (messages) {
//                     _scrollToBottom();
//
//                     return ListView.builder(
//                       controller: _scrollController,
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 14, vertical: 8),
//                       itemCount: messages.length,
//                       itemBuilder: (context, index) {
//                         return _bubble(messages[index]);
//                       },
//                     );
//                   },
//                 ),
//               ),
//
//               if (replyToContent != null) _buildReplyPreview(),
//
//               _buildInputField(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// MESSAGE BUBBLE (WhatsApp Inspired)
//   /// ==========================================================
//   Widget _bubble(MessageModel msg) {
//     final bool isMe = msg.senderId == widget.currentUserId;
//
//     return GestureDetector(
//       onLongPress: () => _showOptions(msg),
//       child: Align(
//         alignment:
//         isMe ? Alignment.centerRight : Alignment.centerLeft,
//         child: Container(
//           constraints: BoxConstraints(
//             maxWidth:
//             MediaQuery.of(context).size.width * 0.78,
//           ),
//           margin: const EdgeInsets.symmetric(vertical: 5),
//           padding: const EdgeInsets.symmetric(
//               horizontal: 14, vertical: 10),
//           decoration: BoxDecoration(
//             color: isMe
//                 ? const Color(0xFF1F5E43) // WhatsApp style green
//                 : Colors.white.withOpacity(0.18),
//             borderRadius: BorderRadius.circular(18),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//
//               /// REPLY PREVIEW
//               if (msg.replyToContent != null)
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   margin: const EdgeInsets.only(bottom: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.15),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     msg.replyToContent!,
//                     style: const TextStyle(
//                         fontSize: 12,
//                         color: Colors.white70),
//                   ),
//                 ),
//
//               /// MESSAGE TEXT
//               Text(
//                 msg.content,
//                 style: const TextStyle(
//                   fontSize: 15,
//                   color: Colors.white,
//                 ),
//               ),
//
//               const SizedBox(height: 6),
//
//               /// TIME + TICK ROW
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Text(
//                     "4:04 pm", // replace later with real time
//                     style: TextStyle(
//                       fontSize: 11,
//                       color: Colors.white.withOpacity(0.7),
//                     ),
//                   ),
//                   const SizedBox(width: 4),
//                   if (isMe) _tick(msg),
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// TICKS
//   /// ==========================================================
//   Widget _tick(MessageModel msg) {
//     if (msg.seenBy.isNotEmpty) {
//       return const Icon(
//         Icons.done_all,
//         size: 16,
//         color: Colors.lightBlueAccent,
//       );
//     } else if (msg.deliveredTo.isNotEmpty) {
//       return const Icon(
//         Icons.done_all,
//         size: 16,
//         color: Colors.white70,
//       );
//     } else {
//       return const Icon(
//         Icons.check,
//         size: 16,
//         color: Colors.white70,
//       );
//     }
//   }
//
//   /// ==========================================================
//   /// REPLY PREVIEW BAR
//   /// ==========================================================
//   Widget _buildReplyPreview() {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.18),
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               replyToContent!,
//               style: const TextStyle(fontSize: 13),
//             ),
//           ),
//           IconButton(
//             icon: const Icon(Icons.close, size: 18),
//             onPressed: () {
//               setState(() {
//                 replyToId = null;
//                 replyToContent = null;
//               });
//             },
//           )
//         ],
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// INPUT FIELD
//   /// ==========================================================
//   Widget _buildInputField() {
//     return Padding(
//       padding: const EdgeInsets.all(14),
//       child: Row(
//         children: [
//           Expanded(
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(30),
//               child: BackdropFilter(
//                 filter:
//                 ImageFilter.blur(sigmaX: 20, sigmaY: 20),
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 16),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.18),
//                     borderRadius:
//                     BorderRadius.circular(30),
//                   ),
//                   child: TextField(
//                     controller: _controller,
//                     decoration: const InputDecoration(
//                       border: InputBorder.none,
//                       hintText: "Message",
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           CircleAvatar(
//             radius: 26,
//             backgroundColor: const Color(0xFF25D366),
//             child: IconButton(
//               icon: const Icon(Icons.send,
//                   color: Colors.white),
//               onPressed: () {
//                 if (_controller.text.trim().isEmpty) return;
//
//                 ref
//                     .read(chatProvider(widget.conversationId)
//                     .notifier)
//                     .sendMessage(
//                   _controller.text.trim(),
//                   widget.currentUserId,
//                   replyTo: replyToId,
//                   replyToContent: replyToContent,
//                 );
//
//                 _controller.clear();
//
//                 setState(() {
//                   replyToId = null;
//                   replyToContent = null;
//                 });
//
//                 _scrollToBottom();
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// LONG PRESS MENU (FORCE ABOVE EVERYTHING)
//   /// ==========================================================
//   void _showOptions(MessageModel msg) {
//     showDialog(
//       context: context,
//       barrierColor: Colors.black54,
//       builder: (_) {
//         return Dialog(
//           backgroundColor: Colors.white,
//           shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20)),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 ListTile(
//                   title: const Text("Reply"),
//                   onTap: () {
//                     setState(() {
//                       replyToId = msg.id;
//                       replyToContent = msg.content;
//                     });
//                     Navigator.pop(context);
//                   },
//                 ),
//                 ListTile(
//                   title: const Text("Edit"),
//                   onTap: () {
//                     ref
//                         .read(chatProvider(widget.conversationId)
//                         .notifier)
//                         .editMessage(msg.id, "Edited message");
//                     Navigator.pop(context);
//                   },
//                 ),
//                 ListTile(
//                   title: const Text("Delete for me"),
//                   onTap: () {
//                     ref
//                         .read(chatProvider(widget.conversationId)
//                         .notifier)
//                         .deleteForMe(msg.id);
//                     Navigator.pop(context);
//                   },
//                 ),
//                 ListTile(
//                   title: const Text("Delete for everyone"),
//                   onTap: () {
//                     ref
//                         .read(chatProvider(widget.conversationId)
//                         .notifier)
//                         .deleteForEveryone(msg.id);
//                     Navigator.pop(context);
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/chat_provider.dart';
// import '../../data/models/message_model.dart';
//
// class ChatScreen extends ConsumerStatefulWidget {
//   final String conversationId;
//   final String userName;
//   final String currentUserId;
//
//   const ChatScreen({
//     super.key,
//     required this.conversationId,
//     required this.userName,
//     required this.currentUserId,
//   });
//
//   @override
//   ConsumerState<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends ConsumerState<ChatScreen> {
//   final TextEditingController _controller = TextEditingController();
//   final ScrollController _scrollController = ScrollController();
//
//   String? replyToId;
//   String? replyToContent;
//
//   void _scrollToBottom() {
//     Future.delayed(const Duration(milliseconds: 100), () {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(chatProvider(widget.conversationId));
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
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                     Text(
//                       widget.userName,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               /// ================= MESSAGES =================
//               Expanded(
//                 child: state.when(
//                   loading: () =>
//                   const Center(child: CircularProgressIndicator()),
//                   error: (_, __) => const Center(child: Text("Error")),
//                   data: (messages) {
//                     _scrollToBottom();
//                     return ListView.builder(
//                       controller: _scrollController,
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 8),
//                       itemCount: messages.length,
//                       itemBuilder: (context, index) {
//                         return _bubble(messages[index]);
//                       },
//                     );
//                   },
//                 ),
//               ),
//
//               if (replyToContent != null) _buildReplyPreview(),
//
//               _buildInputField(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// MESSAGE BUBBLE (UPDATED ALIGNMENT FIXED)
//   /// ==========================================================
//   Widget _bubble(MessageModel msg) {
//     final bool isMe = msg.senderId == widget.currentUserId;
//
//     return GestureDetector(
//       onLongPress: () => _showOptions(msg),
//       child: Align(
//         alignment:
//         isMe ? Alignment.centerRight : Alignment.centerLeft,
//         child: ConstrainedBox(
//           constraints: BoxConstraints(
//             maxWidth:
//             MediaQuery.of(context).size.width * 0.75,
//           ),
//           child: Container(
//             margin: const EdgeInsets.symmetric(vertical: 6),
//             padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
//             decoration: BoxDecoration(
//               color: isMe
//                   ? AppColors.primary.withOpacity(0.20)
//                   : Colors.white.withOpacity(0.15),
//               borderRadius: BorderRadius.circular(20),
//               border:
//               Border.all(color: Colors.white.withOpacity(0.25)),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//
//                 /// Reply Preview
//                 if (msg.replyToContent != null)
//                   Container(
//                     margin:
//                     const EdgeInsets.only(bottom: 6),
//                     padding:
//                     const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color:
//                       Colors.white.withOpacity(0.10),
//                       borderRadius:
//                       BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       msg.replyToContent!,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         fontStyle: FontStyle.italic,
//                       ),
//                     ),
//                   ),
//
//                 /// Message Text
//                 Text(
//                   msg.content,
//                   style:
//                   const TextStyle(fontSize: 15),
//                 ),
//
//                 const SizedBox(height: 4),
//
//                 /// Edited + Tick (Perfect Bottom Right Alignment)
//                 Align(
//                   alignment: Alignment.bottomRight,
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       if (msg.isEdited)
//                         const Padding(
//                           padding: EdgeInsets.only(right: 4),
//                           child: Text(
//                             "edited",
//                             style: TextStyle(
//                               fontSize: 9,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ),
//                       if (isMe) _tick(msg),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// ==========================================================
//   /// TICK (SMALLER & CLEAN)
//   /// ==========================================================
//   Widget _tick(MessageModel msg) {
//     if (msg.seenBy.isNotEmpty) {
//       return const Icon(
//         Icons.done_all,
//         size: 13,
//         color: Colors.blue,
//       );
//     } else if (msg.deliveredTo.isNotEmpty) {
//       return const Icon(
//         Icons.done_all,
//         size: 13,
//         color: Colors.grey,
//       );
//     } else {
//       return const Icon(
//         Icons.check,
//         size: 13,
//         color: Colors.grey,
//       );
//     }
//   }
//
//   // ⚡ Everything below is EXACTLY SAME as your code
//   // (Reply preview, input field, bottom sheet options)
//
//   Widget _buildReplyPreview() {
//     return Container(
//       margin:
//       const EdgeInsets.symmetric(horizontal: 16),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               replyToContent!,
//               style:
//               const TextStyle(fontSize: 13),
//             ),
//           ),
//           IconButton(
//               onPressed: () {
//                 setState(() {
//                   replyToId = null;
//                   replyToContent = null;
//                 });
//               },
//               icon:
//               const Icon(Icons.close, size: 18))
//         ],
//       ),
//     );
//   }
//
//   Widget _buildInputField() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         children: [
//           Expanded(
//             child: ClipRRect(
//               borderRadius:
//               BorderRadius.circular(25),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(
//                     sigmaX: 20, sigmaY: 20),
//                 child: Container(
//                   padding:
//                   const EdgeInsets.symmetric(
//                       horizontal: 16),
//                   decoration: BoxDecoration(
//                     color: Colors.white
//                         .withOpacity(0.18),
//                     borderRadius:
//                     BorderRadius.circular(25),
//                     border: Border.all(
//                         color: Colors.white
//                             .withOpacity(0.25)),
//                   ),
//                   child: TextField(
//                     controller: _controller,
//                     decoration:
//                     const InputDecoration(
//                       border: InputBorder.none,
//                       hintText:
//                       "Type message",
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           Container(
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: AppColors.primary
//                   .withOpacity(0.25),
//             ),
//             child: IconButton(
//               icon: const Icon(
//                 Icons.send,
//                 size: 20,
//               ),
//               onPressed: () {
//                 if (_controller.text
//                     .trim()
//                     .isEmpty) return;
//
//                 ref
//                     .read(chatProvider(widget
//                     .conversationId)
//                     .notifier)
//                     .sendMessage(
//                   _controller.text.trim(),
//                   widget.currentUserId,
//                   replyTo: replyToId,
//                   replyToContent:
//                   replyToContent,
//                 );
//
//                 _controller.clear();
//
//                 setState(() {
//                   replyToId = null;
//                   replyToContent = null;
//                 });
//
//                 _scrollToBottom();
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   void _showOptions(MessageModel msg) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder: (_) {
//         return Container(
//           padding:
//           const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white
//                 .withOpacity(0.15),
//             borderRadius:
//             const BorderRadius.vertical(
//                 top:
//                 Radius.circular(25)),
//           ),
//           child: Column(
//             mainAxisSize:
//             MainAxisSize.min,
//             children: [
//               ListTile(
//                 title:
//                 const Text("Reply"),
//                 onTap: () {
//                   setState(() {
//                     replyToId = msg.id;
//                     replyToContent =
//                         msg.content;
//                   });
//                   Navigator.pop(
//                       context);
//                 },
//               ),
//               ListTile(
//                 title:
//                 const Text("Edit"),
//                 onTap: () {
//                   ref
//                       .read(chatProvider(widget
//                       .conversationId)
//                       .notifier)
//                       .editMessage(
//                       msg.id,
//                       "Edited message");
//                   Navigator.pop(
//                       context);
//                 },
//               ),
//               ListTile(
//                 title: const Text(
//                     "Delete for me"),
//                 onTap: () {
//                   ref
//                       .read(chatProvider(widget
//                       .conversationId)
//                       .notifier)
//                       .deleteForMe(
//                       msg.id);
//                   Navigator.pop(
//                       context);
//                 },
//               ),
//               ListTile(
//                 title: const Text(
//                     "Delete for everyone"),
//                 onTap: () {
//                   ref
//                       .read(chatProvider(widget
//                       .conversationId)
//                       .notifier)
//                       .deleteForEveryone(
//                       msg.id);
//                   Navigator.pop(
//                       context);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }


import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/chat_provider.dart';
import '../../data/models/message_model.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String conversationId;
  final String userName;
  final String currentUserId;

  const ChatScreen({
    super.key,
    required this.conversationId,
    required this.userName,
    required this.currentUserId,
  });

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  String? replyToId;
  String? replyToContent;

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatProvider(widget.conversationId));

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gradientStart,
              AppColors.gradientEnd,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      widget.userName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              /// ================= MESSAGES =================
              Expanded(
                child: state.when(
                  loading: () =>
                  const Center(child: CircularProgressIndicator()),
                  error: (_, __) => const Center(child: Text("Error")),
                  data: (messages) {
                    _scrollToBottom();
                    return ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        return _bubble(messages[index]);
                      },
                    );
                  },
                ),
              ),

              if (replyToContent != null) _buildReplyPreview(),
              _buildInputField(),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= MESSAGE BUBBLE =================
  // Widget _bubble(MessageModel msg) {
  //   final bool isMe = msg.senderId == widget.currentUserId;
  //
  //   return Align(
  //     alignment:
  //     isMe ? Alignment.centerRight : Alignment.centerLeft,
  //     child: Container(
  //       margin: const EdgeInsets.symmetric(vertical: 6),
  //       constraints: BoxConstraints(
  //         maxWidth: MediaQuery.of(context).size.width * 0.75,
  //       ),
  //       padding: const EdgeInsets.symmetric(
  //           horizontal: 14, vertical: 8),
  //       decoration: BoxDecoration(
  //         color: isMe
  //             ? AppColors.primary.withOpacity(0.20)
  //             : Colors.white.withOpacity(0.15),
  //         borderRadius: BorderRadius.circular(18),
  //         border:
  //         Border.all(color: Colors.white.withOpacity(0.25)),
  //       ),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         crossAxisAlignment:
  //         CrossAxisAlignment.start,
  //         children: [
  //
  //           /// Reply Preview
  //           if (msg.replyToContent != null)
  //             Container(
  //               margin:
  //               const EdgeInsets.only(bottom: 6),
  //               padding:
  //               const EdgeInsets.all(8),
  //               decoration: BoxDecoration(
  //                 color:
  //                 Colors.white.withOpacity(0.10),
  //                 borderRadius:
  //                 BorderRadius.circular(12),
  //               ),
  //               child: Text(
  //                 msg.replyToContent!,
  //                 style: const TextStyle(
  //                   fontSize: 12,
  //                   fontStyle: FontStyle.italic,
  //                 ),
  //               ),
  //             ),
  //
  //           /// Message Text
  //           Text(
  //             msg.content,
  //             style: const TextStyle(fontSize: 15),
  //           ),
  //
  //           const SizedBox(height: 4),
  //
  //           /// Bottom Row (Edited + Time + Tick)
  //           Row(
  //             mainAxisSize: MainAxisSize.min,
  //             mainAxisAlignment:
  //             MainAxisAlignment.end,
  //             children: [
  //
  //               if (msg.isEdited)
  //                 const Padding(
  //                   padding:
  //                   EdgeInsets.only(right: 4),
  //                   child: Text(
  //                     "edited",
  //                     style: TextStyle(
  //                       fontSize: 9,
  //                       color: Colors.grey,
  //                     ),
  //                   ),
  //                 ),
  //
  //               if (isMe) _tick(msg),
  //             ],
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  /// ================= MESSAGE BUBBLE =================
  Widget _bubble(MessageModel msg) {
    final bool isMe = msg.senderId == widget.currentUserId;

    return Align(
      alignment:
      isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isMe
              ? AppColors.primary.withOpacity(0.20)
              : Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: Colors.white.withOpacity(0.25),
          ),
        ),
        child: Stack(
          children: [

            /// Message Text with extra right padding for tick space
            Padding(
              padding: EdgeInsets.only(
                right: isMe ? 22 : 0, // space for tick
              ),
              child: Text(
                msg.content,
                style: const TextStyle(fontSize: 15),
                softWrap: true,
              ),
            ),

            /// Tick positioned bottom-right (WhatsApp style)
            if (isMe)
              Positioned(
                bottom: 0,
                right: 0,
                child: _tick(msg),
              ),
          ],
        ),
      ),
    );
  }
  /// ================= TICK =================
  // Widget _tick(MessageModel msg) {
  //   if (msg.seenBy.isNotEmpty) {
  //     return const Icon(
  //       Icons.done_all,
  //       size: 14,
  //       color: Colors.blue,
  //     );
  //   } else if (msg.deliveredTo.isNotEmpty) {
  //     return const Icon(
  //       Icons.done_all,
  //       size: 14,
  //       color: Colors.grey,
  //     );
  //   } else {
  //     return const Icon(
  //       Icons.check,
  //       size: 14,
  //       color: Colors.grey,
  //     );
  //   }
  // }

  Widget _tick(MessageModel msg) {
    if (msg.seenBy.isNotEmpty) {
      return const Icon(
        Icons.done_all,
        size: 14,
        color: Colors.blue,
      );
    } else if (msg.deliveredTo.isNotEmpty) {
      return const Icon(
        Icons.done_all,
        size: 14,
        color: Colors.grey,
      );
    } else {
      return const Icon(
        Icons.check,
        size: 14,
        color: Colors.grey,
      );
    }
  }
  /// ================= REPLY PREVIEW =================
  Widget _buildReplyPreview() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              replyToContent!,
              style: const TextStyle(fontSize: 13),
            ),
          ),
          IconButton(
              onPressed: () {
                setState(() {
                  replyToId = null;
                  replyToContent = null;
                });
              },
              icon: const Icon(Icons.close, size: 18))
        ],
      ),
    );
  }

  /// ================= INPUT FIELD =================
  Widget _buildInputField() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius:
              BorderRadius.circular(25),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                    sigmaX: 20, sigmaY: 20),
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(
                      horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white
                        .withOpacity(0.18),
                    borderRadius:
                    BorderRadius.circular(25),
                    border: Border.all(
                        color: Colors.white
                            .withOpacity(0.25)),
                  ),
                  child: TextField(
                    controller: _controller,
                    decoration:
                    const InputDecoration(
                      border: InputBorder.none,
                      hintText:
                      "Type message",
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary
                  .withOpacity(0.25),
            ),
            child: IconButton(
              icon: const Icon(Icons.send, size: 20),
              onPressed: () {
                if (_controller.text
                    .trim()
                    .isEmpty) return;

                ref
                    .read(chatProvider(widget
                    .conversationId)
                    .notifier)
                    .sendMessage(
                  _controller.text.trim(),
                  widget.currentUserId,
                  replyTo: replyToId,
                  replyToContent:
                  replyToContent,
                );

                _controller.clear();

                setState(() {
                  replyToId = null;
                  replyToContent = null;
                });

                _scrollToBottom();
              },
            ),
          )
        ],
      ),
    );
  }

  /// ================= OPTIONS =================
  void _showOptions(MessageModel msg) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          padding:
          const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white
                .withOpacity(0.15),
            borderRadius:
            const BorderRadius.vertical(
                top: Radius.circular(25)),
          ),
          child: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              ListTile(
                title: const Text("Reply"),
                onTap: () {
                  setState(() {
                    replyToId = msg.id;
                    replyToContent =
                        msg.content;
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text("Edit"),
                onTap: () {
                  ref
                      .read(chatProvider(widget
                      .conversationId)
                      .notifier)
                      .editMessage(
                      msg.id,
                      "Edited message");
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title:
                const Text("Delete for me"),
                onTap: () {
                  ref
                      .read(chatProvider(widget
                      .conversationId)
                      .notifier)
                      .deleteForMe(msg.id);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text(
                    "Delete for everyone"),
                onTap: () {
                  ref
                      .read(chatProvider(widget
                      .conversationId)
                      .notifier)
                      .deleteForEveryone(
                      msg.id);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}