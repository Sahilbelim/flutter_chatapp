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
  ConsumerState<ChatScreen> createState() =>
      _ChatScreenState();
}

class _ChatScreenState
    extends ConsumerState<ChatScreen> {
  final TextEditingController _controller =
  TextEditingController();

  String? replyToId;
  String? replyToContent;

  @override
  Widget build(BuildContext context) {
    final state =
    ref.watch(chatProvider(widget.conversationId));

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

              /// Top Bar
              Padding(
                padding:
                const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                          Icons.arrow_back),
                      onPressed: () =>
                          Navigator.pop(
                              context),
                    ),
                    Text(
                      widget.userName,
                      style:
                      const TextStyle(
                        fontSize: 18,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              /// Messages
              Expanded(
                child: state.when(
                  loading: () =>
                  const Center(
                      child:
                      CircularProgressIndicator()),
                  error: (_, __) =>
                  const Center(
                      child: Text(
                          "Error")),
                  data: (messages) {
                    return ListView.builder(
                      padding:
                      const EdgeInsets
                          .all(16),
                      itemCount:
                      messages.length,
                      itemBuilder:
                          (context, index) {
                        final msg =
                        messages[index];
                        return _bubble(
                            msg);
                      },
                    );
                  },
                ),
              ),

              if (replyToContent != null)
                Container(
                  padding:
                  const EdgeInsets
                      .all(12),
                  color: Colors.white
                      .withOpacity(0.2),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                            replyToContent!),
                      ),
                      IconButton(
                          onPressed: () {
                            setState(() {
                              replyToId =
                              null;
                              replyToContent =
                              null;
                            });
                          },
                          icon: const Icon(
                              Icons.close))
                    ],
                  ),
                ),

              /// Input
              Padding(
                padding:
                const EdgeInsets
                    .all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding:
                        const EdgeInsets
                            .symmetric(
                            horizontal:
                            16),
                        decoration:
                        BoxDecoration(
                          color: Colors
                              .white
                              .withOpacity(
                              0.2),
                          borderRadius:
                          BorderRadius
                              .circular(
                              25),
                        ),
                        child: TextField(
                          controller:
                          _controller,
                          decoration:
                          const InputDecoration(
                            border:
                            InputBorder
                                .none,
                            hintText:
                            "Type message",
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                          Icons.send),
                      onPressed: () {
                        if (_controller
                            .text
                            .trim()
                            .isEmpty)
                          return;

                        ref
                            .read(chatProvider(
                            widget
                                .conversationId)
                            .notifier)
                            .sendMessage(
                          _controller.text.trim(),
                          widget.currentUserId,
                          replyTo: replyToId,
                        );

                        _controller
                            .clear();
                        setState(() {
                          replyToId =
                          null;
                          replyToContent =
                          null;
                        });
                      },
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _bubble(MessageModel msg) {
    final bool isMe =
        msg.senderId ==
            widget.currentUserId;

    return GestureDetector(
      onLongPress: () =>
          _showOptions(msg),
      child: Align(
        alignment: isMe
            ? Alignment.centerRight
            : Alignment.centerLeft,
        child: Container(
          margin:
          const EdgeInsets
              .symmetric(
              vertical: 6),
          padding:
          const EdgeInsets
              .all(14),
          decoration:
          BoxDecoration(
            color: isMe
                ? AppColors.primary
                .withOpacity(
                0.15)
                : Colors.white
                .withOpacity(
                0.15),
            borderRadius:
            BorderRadius
                .circular(22),
            border: Border.all(
              color: Colors
                  .white
                  .withOpacity(
                  0.25),
            ),
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment
                .end,
            children: [

              if (msg.replyToContent !=
                  null)
                Container(
                  padding:
                  const EdgeInsets
                      .all(8),
                  margin:
                  const EdgeInsets
                      .only(
                      bottom:
                      6),
                  decoration:
                  BoxDecoration(
                    color: Colors
                        .white
                        .withOpacity(
                        0.1),
                    borderRadius:
                    BorderRadius
                        .circular(
                        12),
                  ),
                  child: Text(
                      msg.replyToContent!),
                ),

              Text(msg.content),

              const SizedBox(
                  height: 4),

              Row(
                mainAxisSize:
                MainAxisSize.min,
                children: [
                  if (msg.isEdited)
                    const Text(
                      "edited",
                      style: TextStyle(
                          fontSize:
                          10),
                    ),
                  const SizedBox(
                      width: 4),
                  if (isMe)
                    _tick(msg),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _tick(MessageModel msg) {
    if (msg.seenBy.isNotEmpty) {
      return const Icon(
          Icons.done_all,
          size: 16,
          color: Colors.blue);
    } else if (msg
        .deliveredTo.isNotEmpty) {
      return const Icon(
          Icons.done_all,
          size: 16,
          color: Colors.grey);
    } else {
      return const Icon(Icons.check,
          size: 16,
          color: Colors.grey);
    }
  }

  void _showOptions(MessageModel msg) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Container(
          padding:
          const EdgeInsets
              .all(16),
          child: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              ListTile(
                title:
                const Text(
                    "Reply"),
                onTap: () {
                  setState(() {
                    replyToId =
                        msg.id;
                    replyToContent =
                        msg.content;
                  });
                  Navigator.pop(
                      context);
                },
              ),
              ListTile(
                title:
                const Text(
                    "Edit"),
                onTap: () {
                  ref
                      .read(chatProvider(widget
                      .conversationId)
                      .notifier)
                      .editMessage(
                      msg.id,
                      "Edited message");
                  Navigator.pop(
                      context);
                },
              ),
              ListTile(
                title: const Text(
                    "Delete for me"),
                onTap: () {
                  ref
                      .read(chatProvider(widget
                      .conversationId)
                      .notifier)
                      .deleteForMe(
                      msg.id);
                  Navigator.pop(
                      context);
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
                  Navigator.pop(
                      context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}