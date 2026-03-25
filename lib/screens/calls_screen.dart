import 'package:flutter/material.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for call history
    final List<Map<String, dynamic>> calls = [
      {
        "name": "Maa🧡",
        "time": "Today, 10:45 AM",
        "type": "incoming",
        "isVideo": false,
      },
      {
        "name": "Maa🧡",
        "time": "Yesterday, 08:30 PM",
        "type": "missed",
        "isVideo": true,
      },
      {
        "name": "Infisoft",
        "time": "Yesterday, 06:15 PM",
        "type": "incoming",
        "isVideo": false,
      },
      {
        "name": "Maa🧡",
        "time": "Monday, 09:00 AM",
        "type": "outgoing",
        "isVideo": true,
      },
    ];

    return ListView.builder(
      itemCount: calls.length,
      itemBuilder: (context, index) {
        final call = calls[index];

        // Determine the Call Type Icon and Color
        IconData callTypeIcon;
        Color callTypeColor;

        switch (call["type"]) {
          case "incoming":
            callTypeIcon = Icons.call_received;
            callTypeColor = Colors.green;
            break;
          case "missed":
            callTypeIcon = Icons.call_missed;
            callTypeColor = Colors.red;
            break;
          case "outgoing":
          default:
            callTypeIcon = Icons.call_made;
            callTypeColor = Colors.green;
            break;
        }

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            vertical: 4,
            horizontal: 16,
          ),
          leading: CircleAvatar(
            radius: 26,
            backgroundColor: Colors.teal.shade100,
            child: Text(
              call["name"][0],
              style: const TextStyle(fontSize: 20, color: Color(0xFF075E54)),
            ),
          ),
          title: Text(
            call["name"],
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Row(
            children: [
              Icon(callTypeIcon, color: callTypeColor, size: 16),
              const SizedBox(width: 6),
              Text(call["time"]),
            ],
          ),
          trailing: IconButton(
            icon: Icon(
              call["isVideo"] ? Icons.videocam : Icons.call,
              color: const Color(0xFF075E54),
            ),
            onPressed: () {}, // Action to start a new call
          ),
          onTap: () {}, // Action to view call details
        );
      },
    );
  }
}
