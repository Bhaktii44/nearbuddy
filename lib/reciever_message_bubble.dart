import 'package:flutter/material.dart';

class ReceiverMessageBubble extends StatelessWidget {
  final String message;
  final String profileImagePath;

  const ReceiverMessageBubble({
    super.key,
    required this.message,
    required this.profileImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Profile Image
            CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage(profileImagePath),
            ),

            const SizedBox(width: 10),

            // Message Text
            Flexible(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 250),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300, // Chat bubble color for receiver
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
