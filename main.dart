import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'timer_screen.dart';

void main() {
  runApp(const DriveTimeApp());
}

class DriveTimeApp extends StatelessWidget {
  const DriveTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black),
        ),
      ),
      home: const TimerSetupScreen(),
    );
  }
}

class TimerSetupScreen extends StatefulWidget {
  const TimerSetupScreen({super.key});

  @override
  State<TimerSetupScreen> createState() => _TimerSetupScreenState();
}

class _TimerSetupScreenState extends State<TimerSetupScreen> {
  int hours = 0;
  int minutes = 0;
  int seconds = 0;

  Widget buildPicker(int max, Function(int) onSelected) {
    return Expanded(
      child: CupertinoPicker(
        itemExtent: 40,
        onSelectedItemChanged: onSelected,
        children: List.generate(
          max,
              (index) => Center(
            child: Text(
              index.toString().padLeft(2, '0'),
              style: const TextStyle(fontSize: 28),
            ),
          ),
        ),
      ),
    );
  }

  void startTimer() {
    int totalSeconds = hours * 3600 + minutes * 60 + seconds;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TimerScreen(totalSeconds: totalSeconds),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DriveTime Timer"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),

          // Picker
          SizedBox(
            height: 200,
            child: Row(
              children: [
                buildPicker(24, (value) {
                  setState(() {
                    hours = value;
                  });
                }),
                buildPicker(60, (value) {
                  setState(() {
                    minutes = value;
                  });
                }),
                buildPicker(60, (value) {
                  setState(() {
                    seconds = value;
                  });
                }),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // Start Button
          ElevatedButton(
            onPressed: startTimer,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 15,
              ),
            ),
            child: const Text(
              "Start Driving",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          )
        ],
      ),
    );
  }
}
