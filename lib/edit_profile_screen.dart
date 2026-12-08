
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final nameController =
      TextEditingController(text: 'Ador3 User');
  final bioController = TextEditingController();

  static const purple = Color(0xFF8B35FF);
  static const cardPurple = Color(0xFF2B1944);

  @override
  void dispose() {
    nameController.dispose();
    bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF160B2B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF160B2B),
        title: const Text('Edit Profile'),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profile editing is a UI demo'),
                ),
              );
            },
            child: const Text(
              'Save',
              style: TextStyle(color: Color(0xFFC77DFF)),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 55,
              backgroundColor: purple,
              child: Icon(
                Icons.person,
                size: 65,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Change Profile Photo',
              style: TextStyle(color: Color(0xFFC77DFF)),
            ),
          ),
          const SizedBox(height: 30),
          _label('Display Name'),
          _field(nameController, 'Enter your name'),
          const SizedBox(height: 20),
          _label('Bio'),
          _field(
            bioController,
            'Write something about yourself',
            maxLines: 3,
          ),
          const SizedBox(height: 20),
          _label('User ID'),
          _info('10000001'),
          const SizedBox(height: 20),
          _label('Country'),
          _info('Bangladesh'),
          const SizedBox(height: 20),
          _label('Gender'),
          _info('Not selected'),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String hint, {
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: cardPurple,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _info(String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardPurple,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        value,
        style: const TextStyle(color: Colors.white70),
      ),
    );
  }
}
