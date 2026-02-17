import 'package:flutter/material.dart';
import 'package:whatsapp_clone/config/config.dart';
import 'package:whatsapp_clone/presentation/presentation.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: CustomTheme.buildTheme(),
      home: const HomeScreen()
    );
  }
}
