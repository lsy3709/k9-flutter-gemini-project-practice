import 'package:flutter/material.dart';
import 'package:flutter_gemini_test/screens/chat_screen.dart';
import 'package:flutter_gemini_test/screens/image_analysis_screen.dart';

import 'screens/home_screen.dart';


class GeminiPracticeApp extends StatelessWidget {
  const GeminiPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gemini AI Practice',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/chat': (_) => const ChatScreen(),
        '/image': (_) => const ImageAnalysisScreen(),
        // '/multimodal': (_) => const MultimodalScreen(),
      },
    );
  }
}