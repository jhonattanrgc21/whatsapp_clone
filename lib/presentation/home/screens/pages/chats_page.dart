import 'package:flutter/material.dart';
import 'package:whatsapp_clone/domain/domain.dart';
import 'package:whatsapp_clone/presentation/presentation.dart';

final List<ChatEntity> chats = [
  ChatEntity(
    name: 'John Doe',
    message: 'Hey, how are you?',
    time: '12:30 PM',
    avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
  ),
  ChatEntity(
    name: 'Jane Smith',
    message: 'Let\'s catch up later!',
    time: '11:15 AM',
    avatarUrl: 'https://randomuser.me/api/portraits/women/1.jpg',
  ),
  ChatEntity(
    name: 'Family Group',
    message: 'Dinner at 7 PM',
    time: '10:00 AM',
    avatarUrl: 'https://randomuser.me/api/portraits/lego/1.jpg',
    isGroup: true,
  ),
];

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ChatCustomCard(chat: chat);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.chat),
      ),
    );
  }
}
