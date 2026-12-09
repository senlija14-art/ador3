import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const bg = Color(0xFF160B2B);
  static const card = Color(0xFF2B1944);
  static const purple = Color(0xFFC77DFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Clear',
              style: TextStyle(color: purple),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _item(
            Icons.favorite,
            Colors.pink,
            'New Follower',
            'Someone started following you.',
            'Today',
          ),
          _item(
            Icons.card_giftcard,
            Colors.amber,
            'New Gift',
            'You received a gift.',
            'Today',
          ),
          _item(
            Icons.mic,
            purple,
            'Room Invitation',
            'You have been invited to a voice room.',
            'Yesterday',
          ),
          _item(
            Icons.campaign,
            Colors.orange,
            'System Notice',
            'Welcome to Ador3!',
            'Yesterday',
          ),
          const SizedBox(height: 25),
          const Center(
            child: Text(
              'Notifications are demo content.',
              style: TextStyle(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
    IconData icon,
    Color color,
    String title,
    String message,
    String time,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.18),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          message,
          style: const TextStyle(color: Colors.white60),
        ),
        trailing: Text(
          time,
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}
