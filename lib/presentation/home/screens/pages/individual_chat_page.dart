import 'package:flutter/material.dart';

class IndividualChatPage extends StatelessWidget {
  static const String name = 'individual-chat';

  const IndividualChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chat')),
      body: const Center(child: Text('Individual Chat Screen')),
    );
  }
}
