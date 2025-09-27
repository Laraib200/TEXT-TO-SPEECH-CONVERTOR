// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/tts_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '11Labs TTS Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false, // ✅ Debug banner removed
      home: const TtsScreen(),
    );
  }
}
