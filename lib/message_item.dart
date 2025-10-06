import 'package:flutter/material.dart';

class MessageItem extends StatelessWidget {
  final String senderName;
  final String messageContent;

  const MessageItem({
    super.key,
    required this.senderName,
    required this.messageContent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            senderName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            messageContent,
            style: const TextStyle(),
          ),
        ],
      ),
    );
  }
}
