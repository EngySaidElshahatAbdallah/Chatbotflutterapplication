import 'package:flutter/material.dart';

import '../main.dart';
import '../services/n8n_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController =
  TextEditingController();

  final ScrollController scrollController =
  ScrollController();

  final List<Map<String, String>> messages = [];

  final String sessionId = 'test_user_1';

  bool isLoading = false;

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  Future<void> sendMessage() async {
    final message = messageController.text.trim();

    if (message.isEmpty || isLoading) {
      return;
    }

    messageController.clear();

    setState(() {
      messages.add({
        'sender': 'user',
        'message': message,
      });

      isLoading = true;
    });

    scrollToBottom();

    try {
      final response = await N8nService.sendMessage(
        message: message,
        sessionId: sessionId,
      );

      if (!mounted) {
        return;
      }

      setState(() {
        messages.add({
          'sender': 'bot',
          'message': response,
        });

        isLoading = false;
      });

      scrollToBottom();
    } catch (e) {
      if (!mounted) {
        return;
      }

      setState(() {
        messages.add({
          'sender': 'bot',
          'message':
          'Sorry, something went wrong. Please try again.',
        });

        isLoading = false;
      });

      scrollToBottom();
    }
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) {
        return;
      }

      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(
          milliseconds: 300,
        ),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: orange,
        foregroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          'FreshCart Assistant',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty
                ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.smart_toy_outlined,
                    size: 70,
                    color: orange,
                  ),

                  SizedBox(
                    height: 15,
                  ),

                  Text(
                    'Hi! How can I help you?',
                    style: TextStyle(
                      color: brown,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(
                    height: 5,
                  ),

                  Text(
                    'Ask me about groceries and products',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (
                  context,
                  index,
                  ) {
                final item = messages[index];

                final bool isUser =
                    item['sender'] == 'user';

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: Container(
                    margin: const EdgeInsets.only(
                      bottom: 10,
                    ),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),

                    constraints: const BoxConstraints(
                      maxWidth: 310,
                    ),

                    decoration: BoxDecoration(
                      color: isUser
                          ? orange
                          : const Color(0xFFF3F3F3),

                      borderRadius:
                      BorderRadius.circular(18),
                    ),

                    child: Text(
                      item['message'] ?? '',

                      style: TextStyle(
                        color: isUser
                            ? Colors.white
                            : brown,

                        fontSize: 14,

                        height: 1.4,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          if (isLoading)
            const Padding(
              padding: EdgeInsets.only(
                left: 16,
                bottom: 6,
              ),

              child: Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Assistant is typing...',

                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),
            ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                10,
                5,
                10,
                10,
              ),

              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,

                      textInputAction:
                      TextInputAction.send,

                      onSubmitted: (_) {
                        sendMessage();
                      },

                      decoration: InputDecoration(
                        hintText: 'Type a message...',

                        filled: true,

                        fillColor:
                        const Color(0xFFF3F3F3),

                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(25),

                          borderSide: BorderSide.none,
                        ),

                        contentPadding:
                        const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(
                    width: 8,
                  ),

                  GestureDetector(
                    onTap: sendMessage,

                    child: Container(
                      width: 48,
                      height: 48,

                      decoration:
                      const BoxDecoration(
                        color: orange,
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 21,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}