import 'package:caremate/controller/chat_controller.dart';
import 'package:caremate/view/widgets/chatbot/bot_message_bubble.dart';
import 'package:caremate/view/widgets/chatbot/chat_input_bar.dart';
import 'package:caremate/view/widgets/chatbot/user_message_bubble.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key});

  final ChatController controller = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Medicare Chatbot",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 65, 117, 246),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () => ListView.builder(
                controller: controller.scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final message = controller.messages[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: message.isUser
                        ? UserMessageBubble(message: message.text)
                        : BotMessageBubble(message: message.text),
                  );
                },
              ),
            ),
          ),

          Container(margin: EdgeInsets.all(30), child: ChatInputBar()),
        ],
      ),
    );
  }
}
