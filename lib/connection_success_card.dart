import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ConnectionSuccessCard extends StatelessWidget {
  final String title;
  final String message;
  final String compatibility;
  final VoidCallback onChatPressed;

  const ConnectionSuccessCard({
    super.key,
    required this.title,
    required this.message,
    required this.compatibility,
    required this.onChatPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      // margin: const EdgeInsets.symmetric(horizontal: 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lottie Animation
            SizedBox(
              height: 200,
              child: Lottie.asset(
                'assets/jsonfiles/success_tick.json', // Must match your file path
                repeat: false,
                animate: true,
              ),
            ),

            const SizedBox(height: 8),

            // Title Text
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 8),

            // Message Text
            Text(
              message,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 8),

            // Compatibility Text
            Text(
              compatibility,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 16),

            // Chat Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Matches @color/purple_200
              ),
              onPressed: onChatPressed,
              child: const Text(
                'Chat',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
