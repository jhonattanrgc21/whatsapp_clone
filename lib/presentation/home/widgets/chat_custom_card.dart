import 'package:flutter/material.dart';

class ChatCustomCard extends StatelessWidget {
  const ChatCustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundImage: NetworkImage(
          'https://randomuser.me/api/portraits/men/1.jpg',
        ),
      ),
      title: Text('John Doe', style: TextStyle(fontWeight: FontWeight.bold),),
      subtitle: Row(
        children: [
          Icon(Icons.done_all, size: 16, color: Colors.grey),
          SizedBox(width: 4),
          Text('Hey, how are you?',),
        ],
      ),
      trailing: Text('12:00 PM'),
    );
  }
}