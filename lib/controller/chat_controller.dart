// import 'package:caremate/view/widgets/chatbot/chat_message.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class ChatController extends GetxController {
//   RxList<ChatMessage> messages = <ChatMessage>[].obs;

//   TextEditingController messageController = TextEditingController();
//   ScrollController scrollController = ScrollController();

//   void sendMessage() {
//     String text = messageController.text.trim();
//     if (text.isEmpty) return;

//     // ضيف رسالة المستخدم
//     messages.add(ChatMessage(text: text, isUser: true));

//     messageController.clear();

//     _scrollToBottom();

//     // رد تجريبي من البوت
//     Future.delayed(const Duration(milliseconds: 600), () {
//       messages.add(
//         ChatMessage(
//           text: "Doctor will contact you shortly 👨‍⚕️",
//           isUser: false,
//         ),
//       );
//       _scrollToBottom();
//     });
//   }

//   void _scrollToBottom() {
//     Future.delayed(const Duration(milliseconds: 100), () {
//       scrollController.animateTo(
//         scrollController.position.maxScrollExtent,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     });
//   }
// }

import 'package:caremate/view/widgets/chatbot/chat_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';

class ChatController extends GetxController {
  RxList<ChatMessage> messages = <ChatMessage>[].obs;

  TextEditingController messageController = TextEditingController();
  ScrollController scrollController = ScrollController();

  final dio = Dio();

  // Future<void> sendMessage() async {
  //   String text = messageController.text.trim();
  //   if (text.isEmpty) return;

  //   /// رسالة المستخدم
  //   messages.add(ChatMessage(text: text, isUser: true));
  //   messageController.clear();
  //   _scrollToBottom();

  //   /// loading bubble
  //   messages.add(ChatMessage(text: "Typing...", isUser: false));
  //   _scrollToBottom();

  //   try {
  //     final response = await dio.post(
  //       "https://mahmoud7dev-model-repo.hf.space/chat",
  //       data: {"message": text},
  //     );

  //     /// امسح typing
  //     messages.removeLast();

  //     String botReply =
  //         response.data["response"]?.toString() ??
  //         response.data["answer"]?.toString() ??
  //         response.data.toString();

  //     messages.add(ChatMessage(text: botReply, isUser: false));
  //   } catch (e) {
  //     messages.removeLast();
  //     messages.add(
  //       ChatMessage(text: "Error connecting to AI model ❌", isUser: false),
  //     );
  //     print(e);
  //   }

  //   _scrollToBottom();
  // }
  void sendMessage() async {
    String text = messageController.text.trim();
    if (text.isEmpty) return;

    messages.add(ChatMessage(text: text, isUser: true));
    messageController.clear();
    _scrollToBottom();

    try {
      final dio = Dio();

      final response = await dio.post(
        "https://mahmoud7dev-model-repo.hf.space/chat",
        data: {
          "prompt": text,
          "max_new_tokens": 200,
          "temperature": 0.3,
          "top_p": 0.9,
        },
        options: Options(headers: {"Content-Type": "application/json"}),
      );

      print("RESPONSE: ${response.data}");

      /// الموديل بيرجع string
      String botReply = response.data.toString();

      messages.add(ChatMessage(text: botReply, isUser: false));
      _scrollToBottom();
    } catch (e) {
      print("ERROR: $e");
      messages.add(
        ChatMessage(text: "Error connecting to AI model ❌", isUser: false),
      );
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }
}
