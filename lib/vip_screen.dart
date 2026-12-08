
import 'package:flutter/material.dart';

class VipScreen extends StatelessWidget {
  const VipScreen({super.key});

  static const purple = Color(0xFF8B35FF);
  static const cardPurple = Color(0xFF2B1944);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF160B2B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF160B2B),
        title: const Text('VIP Center'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFC857), Color(0xFF9B5B13)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.workspace_premium,
                  size: 65,
                  color: Colors.white,
                ),
                SizedBox(height: 12),
                Text(
                  'ADOR3 VIP',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Unlock exclusive VIP benefits',
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 15),
                Text(
                  'Current Level: VIP 0',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'VIP Benefits',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          _benefit(Icons.verified, 'Exclusive VIP Badge'),
          _benefit(Icons.diamond, 'Special Profile Frame'),
          _benefit(Icons.card_giftcard, 'VIP Gifts'),
          _benefit(Icons.palette, 'Special Chat Effects'),
          _benefit(Icons.star, 'Exclusive VIP Rooms'),
          const SizedBox(height: 25),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('VIP purchase is not available yet'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Become VIP',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _benefit(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardPurple,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFFFC857), size: 27),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
