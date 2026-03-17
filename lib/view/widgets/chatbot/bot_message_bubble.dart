import 'package:flutter/material.dart';

class BotMessageBubble extends StatelessWidget {
  final String message;

  const BotMessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(radius: 16, child: Icon(Icons.smart_toy, size: 16)),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(message),
          ),
        ),
      ],
    );
  }
}
