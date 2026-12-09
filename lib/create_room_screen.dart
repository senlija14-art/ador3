
import 'package:flutter/material.dart';

class CreateRoomScreen extends StatefulWidget {
  const CreateRoomScreen({super.key});

  @override
  State<CreateRoomScreen> createState() => _CreateRoomScreenState();
}

class _CreateRoomScreenState extends State<CreateRoomScreen> {
  final TextEditingController roomNameController =
      TextEditingController();
  final TextEditingController passwordController =
      TextEditingController();

  String selectedCategory = 'Friends';
  int selectedSeats = 16;

  static const purple = Color(0xFF8B35FF);
  static const cardPurple = Color(0xFF2B1944);

  @override
  void dispose() {
    roomNameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget inputField({
    required String hint,
    required TextEditingController controller,
    IconData? icon,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        prefixIcon: icon == null
            ? null
            : Icon(icon, color: Colors.white60),
        filled: true,
        fillColor: cardPurple,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF160B2B),
      appBar: AppBar(
        backgroundColor: const Color(0xFF160B2B),
        title: const Text(
          'Create Room',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle('Room Cover'),
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: cardPurple,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: purple.withOpacity(0.5),
                ),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_outlined,
                    size: 38,
                    color: Color(0xFFC77DFF),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add Room Cover',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            sectionTitle('Room Name'),
            inputField(
              hint: 'Enter room name',
              controller: roomNameController,
              icon: Icons.meeting_room_outlined,
            ),
            const SizedBox(height: 22),

            sectionTitle('Room Category'),
            Wrap(
              spacing: 9,
              runSpacing: 9,
              children: [
                'Friends',
                'Music',
                'Chat',
                'Love',
                'Gaming',
                'Entertainment',
              ].map((category) {
                final selected = selectedCategory == category;
                return ChoiceChip(
                  label: Text(category),
                  selected: selected,
                  selectedColor: purple,
                  backgroundColor: cardPurple,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : Colors.white70,
                  ),
                  onSelected: (_) {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 22),

            sectionTitle('Microphone Seats'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [8, 10, 16, 20, 30].map((seat) {
                final selected = selectedSeats == seat;
                return ChoiceChip(
                  label: Text('$seat Seats'),
                  selected: selected,
                  selectedColor: purple,
                  backgroundColor: cardPurple,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : Colors.white70,
                    fontWeight: FontWeight.bold,
                  ),
                  onSelected: (_) {
                    setState(() {
                      selectedSeats = seat;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 22),

            sectionTitle('Room Password (Optional)'),
            inputField(
              hint: 'Enter password',
              controller: passwordController,
              icon: Icons.lock_outline,
              obscure: true,
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: purple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                icon: const Icon(Icons.add_circle_outline),
                label: const Text(
                  'Create Room',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  if (roomNameController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter a room name'),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Room details ready! $selectedSeats seats selected.',
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
