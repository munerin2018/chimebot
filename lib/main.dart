// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、時報botの画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'bot/home_screen.dart';

void main() {
  runApp(const ChimeBotApp());
}

class ChimeBotApp extends StatelessWidget {
  const ChimeBotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '時報bot',
      debugShowCheckedModeBanner: false, // 右上のDEBUG帯を消す
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const HomeScreen(),
    );
  }
}
