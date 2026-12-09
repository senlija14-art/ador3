
import 'package:flutter/material.dart';

class RoomSettingsScreen extends StatefulWidget {
  const RoomSettingsScreen({super.key});

  @override
  State<RoomSettingsScreen> createState() =>
      _RoomSettingsScreenState();
}

class _RoomSettingsScreenState extends State<RoomSettingsScreen> {
  static const purple = Color(0xFF8B35FF);
  static const darkPurple = Color(0xFF160B2B);
  static const cardPurple = Color(0xFF2B1944);

  final roomNameController =
      TextEditingController(text: 'My Voice Room');
  final announcementController =
      TextEditingController(text: 'Welcome to my room!');
  final passwordController = TextEditingController();

  int selectedSeats = 16;
  bool isLocked = false;
  bool passwordVisible = false;

  @override
  void dispose() {
    roomNameController.dispose();
    announcementController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget inputField({
    required String hint,
    required TextEditingController controller,
    int maxLines = 1,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      maxLines: obscure ? 1 : maxLines,
      obscureText: obscure && !passwordVisible,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: cardPurple,
        suffixIcon: obscure
            ? IconButton(
                onPressed: () {
                  setState(() {
                    passwordVisible = !passwordVisible;
                  });
                },
                icon: Icon(
                  passwordVisible
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: Colors.white60,
                ),
              )
            : null,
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
      backgroundColor: darkPurple,
      appBar: AppBar(
        backgroundColor: darkPurple,
        title: const Text('Room Settings'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle('Room Name'),
            inputField(
              hint: 'Enter room name',
              controller: roomNameController,
            ),
            const SizedBox(height: 22),

            sectionTitle('Room Announcement'),
            inputField(
              hint: 'Write room announcement',
              controller: announcementController,
              maxLines: 3,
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

            sectionTitle('Room Password'),
            inputField(
              hint: 'Optional password',
              controller: passwordController,
              obscure: true,
            ),
            const SizedBox(height: 22),

            Container(
              decoration: BoxDecoration(
                color: cardPurple,
                borderRadius: BorderRadius.circular(14),
              ),
              child: SwitchListTile(
                value: isLocked,
                activeThumbColor: purple,
                title: const Text(
                  'Lock Room',
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  isLocked
                      ? 'Room is locked'
                      : 'Room is open to everyone',
                  style: const TextStyle(color: Colors.white60),
                ),
                secondary: Icon(
                  isLocked ? Icons.lock : Icons.lock_open,
                  color: const Color(0xFFC77DFF),
                ),
                onChanged: (value) {
                  setState(() {
                    isLocked = value;
                  });
                },
              ),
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
                onPressed: () {
                  if (roomNameController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter room name'),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Room settings saved in this demo'),
                    ),
                  );
                },
                icon: const Icon(Icons.save),
                label: const Text(
                  'Save Settings',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
