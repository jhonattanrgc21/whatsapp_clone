import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsapp_clone/domain/domain.dart';
import 'package:whatsapp_clone/presentation/presentation.dart';

class ChatCustomCard extends StatelessWidget {
  final ChatEntity chat;

  const ChatCustomCard({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushNamed(IndividualChatPage.name),
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: !chat.isGroup
                  ? NetworkImage(chat.avatarUrl)
                  : null,
              backgroundColor: chat.isGroup ? Colors.blueGrey : null,
              child: chat.isGroup
                  ? SvgPicture.asset(
                      'assets/svg/groups.svg',
                      colorFilter: ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                      height: 37,
                      width: 37,
                    )
                  : null,
            ),
            title: Text(
              chat.name,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: [
                Icon(Icons.done_all, size: 16, color: Colors.grey),
                SizedBox(width: 4),
                Text(chat.message),
              ],
            ),
            trailing: Text(chat.time),
          ),
          const Divider(indent: 75, endIndent: 20),
        ],
      ),
    );
  }
}
