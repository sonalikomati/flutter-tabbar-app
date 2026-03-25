import 'package:flutter/material.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // 1. My Status Section
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 16,
          ),
          leading: Stack(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: Colors.grey.shade300,
                child: const Icon(Icons.person, color: Colors.white, size: 36),
              ),
              // Plus icon badge
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF25D366),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          title: const Text(
            'My Status',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: const Text('Tap to add status update'),
          onTap: () {},
        ),

        // 2. Recent Updates Section
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            'Recent updates',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        ),
        _buildStatusItem("Teju", "Today, 10:00 AM", true),
        _buildStatusItem("Shiva", "Today, 09:30 AM", true),

        // 3. Viewed Updates Section
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            'Viewed updates',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        ),
        _buildStatusItem("Daddy", "Yesterday, 11:00 PM", false),
        _buildStatusItem("Sanju", "Yesterday, 08:15 PM", false),
      ],
    );
  }

  // Reusable widget to build the status row with the colored ring
  Widget _buildStatusItem(String name, String time, bool isRecent) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(2), // Space between ring and avatar
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            // Green ring for recent, gray ring for viewed
            color: isRecent ? const Color(0xFF25D366) : Colors.grey,
            width: 2.5,
          ),
        ),
        child: CircleAvatar(
          radius: 22,
          backgroundColor: Colors.grey.shade300,
          child: Text(
            name[0],
            style: const TextStyle(color: Colors.black54, fontSize: 20),
          ),
        ),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(time),
      onTap: () {},
    );
  }
}
