class ChatEntity{
  final String name;
  final String message;
  final String time;
  final String avatarUrl;
  final bool isGroup;

  ChatEntity({
    required this.name,
    required this.message,
    required this.time,
    required this.avatarUrl,
    this.isGroup = false,
  });
}