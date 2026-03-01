enum AvatarType { image }

class ChatItem {
  final String title;
  final String subtitle;
  final String time;
  final int unreadCount;
  final AvatarType avatarType;
  final String? imagePath;

  const ChatItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.unreadCount,
    required this.avatarType,
    required this.imagePath,
  });
}
