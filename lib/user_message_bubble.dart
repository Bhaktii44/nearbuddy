import 'package:flutter/material.dart';

class UserMessageBubble extends StatelessWidget {
  final String message;
  final String profileImagePath;

  const UserMessageBubble({
    super.key,
    required this.message,
    required this.profileImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Message Text
            Flexible(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 250),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFA738FF), // Use your chat bubble background color
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  message,
                  textAlign: TextAlign.start,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 10),

            // Profile Image
            CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage(profileImagePath),
            ),
          ],
        ),
      ),
    );
  }
}
