import 'package:flutter/material.dart';
import 'package:whatsapp_clone/presentation/presentation.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: const [ChatCustomCard(), ChatCustomCard(), ChatCustomCard()],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.chat),
      ),
    );
  }
}
