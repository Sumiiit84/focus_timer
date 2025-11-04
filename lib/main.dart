import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final player = AudioPlayer();

  Timer? _timer;
  int remainingSeconds = 1500; // 25 minutes
  bool isRunning = false;

  void startTimer() {
    if (isRunning) return;

    isRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (remainingSeconds > 0) {
          remainingSeconds--;
        } else {
          timer.cancel();
          isRunning = false;
          playRingtone();
        }
      });
    });
  }

  void stopTimer() {
    _timer?.cancel();
    setState(() => isRunning = false);
  }

  void resetTimer() {
    _timer?.cancel();
    setState(() {
      remainingSeconds = 1500;
      isRunning = false;
    });
  }

  void playRingtone() async {
    print("🔔 Trying to play ringtone...");
    try {
      await player.play(AssetSource('ringtone1.mp3'));
      print("✅ Ringtone should be playing now");
    } catch (e) {
      print("❌ Error playing sound: $e");
    }
  }

  void stopRingtone() async {
    await player.stop();
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Center(
        child: Scaffold(
          appBar: AppBar(title: Center(child: const Text('Focus Timer'))),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  formatTime(remainingSeconds),
                  style: const TextStyle(
                    fontSize: 80,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: startTimer,
                      child: const Text("Start"),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: stopTimer,
                      child: const Text("Stop"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: resetTimer,
                      child: const Text("Reset"),
                    ),
                    const SizedBox(width: 5),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: stopRingtone,
                          child: const Text("Stop"),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
