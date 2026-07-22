import 'package:flutter/material.dart';
import '../widgets/animated_list_item.dart';

class TabNotification extends StatelessWidget {
  const TabNotification({super.key});

  @override
  Widget build(BuildContext context) {
    final notifs = [
      {'text': 'AI created a new task for you: Attend Team Meeting', 'time': '10 mins ago', 'unread': true},
      {'text': 'Meeting starts in 15 minutes', 'time': '15 mins ago', 'unread': false},
      {'text': 'John completed "Review Design"', 'time': '2 hours ago', 'unread': false},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(24.0),
          child: Text('Notifications', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28)),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: notifs.length,
            itemBuilder: (context, index) {
              final n = notifs[index];
              return AnimatedListItem(
                index: index,
                child: _buildNotifItem(n['text'] as String, n['time'] as String, n['unread'] as bool),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNotifItem(String text, String time, bool unread) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: unread ? Colors.white : Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
        border: unread ? Border.all(color: const Color(0xFF90B582).withOpacity(0.5)) : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF90B582).withOpacity(0.2),
            child: const Icon(Icons.notifications, color: Color(0xFF90B582)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text, style: TextStyle(fontWeight: unread ? FontWeight.bold : FontWeight.normal)),
                const SizedBox(height: 4),
                Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
