import 'package:flutter/material.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for chats
    final List<Map<String, String>> chats = [
      {
        "name": "Maa🧡",
        "message": "Hey, are we still on for tomorrow?",
        "time": "10:30 AM",
        "avatar": "M",
      },
      {
        "name": "Saanvi",
        "message": "I sent the files to your email.",
        "time": "9:15 AM",
        "avatar": "S",
      },
      {
        "name": "Abhi",
        "message": "Haha, that's hilarious! 😂",
        "time": "Yesterday",
        "avatar": "A",
      },
      {
        "name": "Shiva",
        "message": "Call me when you get home.",
        "time": "Yesterday",
        "avatar": "S",
      },
      {
        "name": "Infisoft",
        "message": "~Shahid: The meeting is moved to 3 PM.",
        "time": "Monday",
        "avatar": "W",
      },
    ];

    return ListView.separated(
      itemCount: chats.length,
      separatorBuilder: (context, index) => const Divider(
        height: 1, // Minimal height to keep it tight
        thickness: 0.5,
        indent: 70, // Aligns divider with text, skipping the avatar
      ),
      itemBuilder: (context, index) {
        final chat = chats[index];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            vertical: 4,
            horizontal: 16,
          ),
          leading: CircleAvatar(
            radius: 26,
            backgroundColor: Colors.teal.shade100,
            child: Text(
              chat["avatar"]!,
              style: const TextStyle(fontSize: 20, color: Color(0xFF075E54)),
            ),
          ),
          title: Text(
            chat["name"]!,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Text(
            chat["message"]!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis, // Prevents text wrapping
          ),
          trailing: Text(
            chat["time"]!,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          onTap: () {}, // Action to open chat
        );
      },
    );
  }
}
