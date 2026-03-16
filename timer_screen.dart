import 'package:flutter/material.dart';

class TimerScreen extends StatelessWidget {
  final int totalSeconds;

  const TimerScreen({super.key, required this.totalSeconds});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            const Text(
              "목적지까지..",
              style: TextStyle(
                fontSize: 100,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              totalSeconds.toString(),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
