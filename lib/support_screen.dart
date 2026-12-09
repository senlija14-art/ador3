import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  static const bg = Color(0xFF160B2B);
  static const card = Color(0xFF2B1944);
  static const purple = Color(0xFFC77DFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('Help & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(
            Icons.support_agent,
            size: 75,
            color: purple,
          ),
          const SizedBox(height: 12),
          const Text(
            'How can we help you?',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          _item(Icons.help_outline, 'Frequently Asked Questions'),
          _item(Icons.account_circle_outlined, 'Account Problems'),
          _item(Icons.payment, 'Payment & Wallet Help'),
          _item(Icons.security, 'Privacy & Security'),
          _item(Icons.report_problem_outlined, 'Report a Problem'),
          _item(Icons.email_outlined, 'Contact Support'),
          const SizedBox(height: 25),
          const Text(
            'Ador3 Support Center',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54),
          ),
          const SizedBox(height: 6),
          const Text(
            'Support services will be connected soon.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white38),
          ),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(icon, color: purple),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white54,
          size: 15,
        ),
      ),
    );
  }
}
