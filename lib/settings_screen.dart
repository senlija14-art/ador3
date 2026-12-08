
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const purple = Color(0xFF8B35FF);
  static const lightPurple = Color(0xFFC77DFF);
  static const cardPurple = Color(0xFF2B1944);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF160B2B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF160B2B),
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'ACCOUNT',
            style: TextStyle(color: lightPurple),
          ),
          const SizedBox(height: 12),
          _item(Icons.person_outline, 'Account Information'),
          _item(Icons.lock_outline, 'Password & Security'),
          _item(Icons.phone_android, 'Phone Number'),
          const SizedBox(height: 22),
          const Text(
            'PREFERENCES',
            style: TextStyle(color: lightPurple),
          ),
          const SizedBox(height: 12),
          _item(Icons.notifications_outlined, 'Notifications'),
          _item(Icons.language, 'Language'),
          _item(Icons.dark_mode_outlined, 'Appearance'),
          _item(Icons.volume_up_outlined, 'Sound'),
          const SizedBox(height: 22),
          const Text(
            'SUPPORT',
            style: TextStyle(color: lightPurple),
          ),
          const SizedBox(height: 12),
          _item(Icons.help_outline, 'Help Center'),
          _item(Icons.privacy_tip_outlined, 'Privacy Policy'),
          _item(Icons.description_outlined, 'User Agreement'),
          _item(Icons.info_outline, 'About Ador3'),
          const SizedBox(height: 25),
          _item(Icons.logout, 'Log Out', isLogout: true),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Ador3 Version 1.0.0',
              style: TextStyle(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
    IconData icon,
    String title, {
    bool isLogout = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: cardPurple,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isLogout ? Colors.redAccent : lightPurple,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isLogout ? Colors.redAccent : Colors.white,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: Colors.white54,
        ),
        onTap: () {},
      ),
    );
  }
}
