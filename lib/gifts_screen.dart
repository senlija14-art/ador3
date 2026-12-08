
import 'package:flutter/material.dart';

class GiftsScreen extends StatelessWidget {
  const GiftsScreen({super.key});

  static const purple = Color(0xFF8B35FF);
  static const cardPurple = Color(0xFF2B1944);

  final List<Map<String, dynamic>> gifts = const [
    {'name': 'Rose', 'icon': Icons.local_florist, 'coins': 10},
    {'name': 'Heart', 'icon': Icons.favorite, 'coins': 50},
    {'name': 'Star', 'icon': Icons.star, 'coins': 100},
    {'name': 'Trophy', 'icon': Icons.emoji_events, 'coins': 500},
    {'name': 'Diamond', 'icon': Icons.diamond, 'coins': 1000},
    {'name': 'Crown', 'icon': Icons.workspace_premium, 'coins': 2000},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF160B2B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF160B2B),
        title: const Text('My Gifts'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: gifts.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 1.05,
        ),
        itemBuilder: (context, index) {
          final gift = gifts[index];

          return Container(
            decoration: BoxDecoration(
              color: cardPurple,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  gift['icon'] as IconData,
                  color: const Color(0xFFC77DFF),
                  size: 48,
                ),
                const SizedBox(height: 12),
                Text(
                  gift['name'] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${gift['coins']} Coins',
                  style: const TextStyle(
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
