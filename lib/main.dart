import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const FlutterCampusFeedbackApp());
}

class FlutterCampusFeedbackApp extends StatelessWidget {
  const FlutterCampusFeedbackApp({
    super.key,
  }); // ✅ tambahkan konstruktor dengan key

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'flutter_campus_feedback',
      theme: ThemeData(useMaterial3: true),
      home:
          const HomePage(), // ✅ tambahkan const jika HomePage tidak punya state
      debugShowCheckedModeBanner: false,
    );
  }
}
