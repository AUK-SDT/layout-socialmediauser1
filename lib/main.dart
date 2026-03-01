import 'package:flutter/material.dart';
import 'models/chat_item.dart';

void main() => runApp(const TelegramChatsApp());

class TelegramChatsApp extends StatelessWidget {
  const TelegramChatsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF000000),
      ),
      home: const ChatsScreen(),
    );
  }
}

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  static const List<ChatItem> chats = [
    ChatItem(
      title: "Denji",
      subtitle: "Bro I'm starving. Any food plans?",
      time: "11:41",
      unreadCount: 2,
      avatarType: AvatarType.image,
      imagePath: "assets/images/denji.jpg",
    ),
    ChatItem(
      title: "Power",
      subtitle: "Bring me snacks. It is an order.",
      time: "11:30",
      unreadCount: 17,
      avatarType: AvatarType.image,
      imagePath: "assets/images/power.jpg",
    ),
    ChatItem(
      title: "Aki Hayakawa",
      subtitle: "Be on time. No excuses.",
      time: "10:58",
      unreadCount: 0,
      avatarType: AvatarType.image,
      imagePath: "assets/images/aki.jpg",
    ),
    ChatItem(
      title: "Makima",
      subtitle: "Let's talk after you finish your task.",
      time: "10:12",
      unreadCount: 1,
      avatarType: AvatarType.image,
      imagePath: "assets/images/makima.jpg",
    ),
    ChatItem(
      title: "Kobeni",
      subtitle: "Wait… are we sure this is safe? 😭",
      time: "09:49",
      unreadCount: 4,
      avatarType: AvatarType.image,
      imagePath: "assets/images/kobeni.jpg",
    ),
    ChatItem(
      title: "Himeno",
      subtitle: "Good job today. Don't overthink it.",
      time: "09:10",
      unreadCount: 0,
      avatarType: AvatarType.image,
      imagePath: "assets/images/himeno.jpg",
    ),
    ChatItem(
      title: "Kishibe",
      subtitle: "Train. Then train again.",
      time: "Yesterday",
      unreadCount: 0,
      avatarType: AvatarType.image,
      imagePath: "assets/images/kishibe.jpg",
    ),
    ChatItem(
      title: "Angel Devil",
      subtitle: "Do we really have to go outside today…",
      time: "Yesterday",
      unreadCount: 0,
      avatarType: AvatarType.image,
      imagePath: "assets/images/angel.jpg",
    ),
    ChatItem(
      title: "Reze",
      subtitle: "Wanna grab coffee later?",
      time: "Sat",
      unreadCount: 0,
      avatarType: AvatarType.image,
      imagePath: "assets/images/reze.jpg",
    ),
    ChatItem(
      title: "Pochita",
      subtitle: "woof! 🐾",
      time: "Sat",
      unreadCount: 9,
      avatarType: AvatarType.image,
      imagePath: "assets/images/pochita.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF111214),
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 44,
        title: const Text(
          "Chats",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        leadingWidth: 80,
        leading: TextButton(
          onPressed: () {},
          child: const Text(
            "Edit",
            style: TextStyle(color: Color(0xFF5DAEFF), fontSize: 16),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_square, color: Color(0xFF5DAEFF)),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: SearchBar(),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: ListView.separated(
              itemCount: chats.length,
              separatorBuilder: (_, __) => const Divider(
                height: 1,
                thickness: 0.8,
                color: Color(0xFF121214),
                indent: 86,
              ),
              itemBuilder: (context, index) => ChatTile(item: chats[index]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomBarMock(),
    );
  }
}

class SearchBar extends StatelessWidget {
  const SearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Icon(Icons.search, color: Color(0xFF8E8E93), size: 20),
          SizedBox(width: 8),
          Text(
            "Search for messages or users",
            style: TextStyle(color: Color(0xFF8E8E93), fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final ChatItem item;
  const ChatTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF000000),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Row(
        children: [
          Avatar(item: item),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      item.time,
                      style: const TextStyle(
                        color: Color(0xFF8E8E93),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF8E8E93),
                          fontSize: 14,
                        ),
                      ),
                    ),
                    if (item.unreadCount > 0) ...[
                      const SizedBox(width: 10),
                      UnreadBubble(count: item.unreadCount),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class UnreadBubble extends StatelessWidget {
  final int count;
  const UnreadBubble({required this.count});

  @override
  Widget build(BuildContext context) {
    final label = count > 999 ? "999+" : count.toString();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class Avatar extends StatelessWidget {
  final ChatItem item;
  const Avatar({required this.item});

  @override
  Widget build(BuildContext context) {
    const double size = 60;

    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: Image.asset(
        item.imagePath ?? "",
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF2A2B2E),
            ),
            child: const Icon(Icons.person, color: Color(0xFF8E8E93)),
          );
        },
      ),
    );
  }
}

class BottomBarMock extends StatelessWidget {
  const BottomBarMock();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: const BoxDecoration(
        color: Color(0xFF111214),
        border: Border(top: BorderSide(color: Color(0xFF1C1C1E), width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomItem(
            icon: Icons.person_outline,
            label: "Contacts",
            color: const Color(0xFF8E8E93),
          ),
          BottomItem(
            icon: Icons.call_outlined,
            label: "Calls",
            color: const Color(0xFF8E8E93),
          ),
          BottomItem(
            icon: Icons.chat_bubble_outline,
            label: "Chats",
            color: Colors.white,
          ),
          BottomItem(
            icon: Icons.settings_outlined,
            label: "Settings",
            color: const Color(0xFF8E8E93),
          ),
        ],
      ),
    );
  }
}

class BottomItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const BottomItem({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 6),
        Text(label, style: TextStyle(color: color, fontSize: 11)),
      ],
    );
  }
}
