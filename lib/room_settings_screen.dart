
import 'package:flutter/material.dart';

class RoomSettingsData {
  final String roomName;
  final String announcement;
  final int seatCount;
  final String password;
  final bool isLocked;

  const RoomSettingsData({
    required this.roomName,
    required this.announcement,
    required this.seatCount,
    required this.password,
    required this.isLocked,
  });
}

class RoomSettingsScreen extends StatefulWidget {
  final String initialRoomName;
  final String initialAnnouncement;
  final int initialSeatCount;
  final String initialPassword;
  final bool initialIsLocked;

  const RoomSettingsScreen({
    super.key,
    this.initialRoomName = 'Ador3 Voice Party',
    this.initialAnnouncement = 'Welcome to Ador3 Voice Party!',
    this.initialSeatCount = 16,
    this.initialPassword = '',
    this.initialIsLocked = false,
  });

  @override
  State<RoomSettingsScreen> createState() =>
      _RoomSettingsScreenState();
}

class _RoomSettingsScreenState extends State<RoomSettingsScreen> {
  static const purple = Color(0xFF8B35FF);
  static const darkPurple = Color(0xFF160B2B);
  static const cardPurple = Color(0xFF2B1944);
  static const lightPurple = Color(0xFFC77DFF);

  late final TextEditingController roomNameController;
  late final TextEditingController announcementController;
  late final TextEditingController passwordController;

  late int selectedSeats;
  late bool isLocked;
  bool passwordVisible = false;

  @override
  void initState() {
    super.initState();
    roomNameController =
        TextEditingController(text: widget.initialRoomName);
    announcementController =
        TextEditingController(text: widget.initialAnnouncement);
    passwordController =
        TextEditingController(text: widget.initialPassword);

    selectedSeats = [8, 10, 16, 20, 30]
            .contains(widget.initialSeatCount)
        ? widget.initialSeatCount
        : 16;
    isLocked = widget.initialIsLocked;
  }

  @override
  void dispose() {
    roomNameController.dispose();
    announcementController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Widget sectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        children: [
          Icon(icon, color: lightPurple, size: 20),
          const SizedBox(width: 9),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget settingsCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardPurple,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: purple.withOpacity(0.25),
        ),
      ),
      child: child,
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
        hintStyle: const TextStyle(color: Colors.white38),
        filled: true,
        fillColor: darkPurple.withOpacity(0.75),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 15,
        ),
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
                  color: lightPurple,
                ),
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: purple.withOpacity(0.2),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: purple),
        ),
      ),
    );
  }

  void saveSettings() {
    if (roomNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter room name'),
        ),
      );
      return;
    }

    Navigator.pop(
      context,
      RoomSettingsData(
        roomName: roomNameController.text.trim(),
        announcement: announcementController.text.trim(),
        seatCount: selectedSeats,
        password: passwordController.text,
        isLocked: isLocked,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkPurple,
      appBar: AppBar(
        backgroundColor: darkPurple,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Room Settings',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(19),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF8B35FF),
                    Color(0xFF5420A5),
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.settings_voice,
                    color: Colors.white,
                    size: 38,
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Manage Your Room',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Customize your voice room settings',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            sectionTitle('Room Name', Icons.meeting_room),
            settingsCard(
              child: inputField(
                hint: 'Enter room name',
                controller: roomNameController,
              ),
            ),
            const SizedBox(height: 22),

            sectionTitle(
              'Room Announcement',
              Icons.campaign,
            ),
            settingsCard(
              child: inputField(
                hint: 'Write room announcement',
                controller: announcementController,
                maxLines: 3,
              ),
            ),
            const SizedBox(height: 22),

            sectionTitle('Microphone Seats', Icons.mic),
            settingsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Choose your room seat capacity',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Wrap(
                    spacing: 9,
                    runSpacing: 10,
                    children: [8, 10, 16, 20, 30].map((seat) {
                      final selected = selectedSeats == seat;
                      return ChoiceChip(
                        label: Text('$seat Seats'),
                        selected: selected,
                        selectedColor: purple,
                        backgroundColor: darkPurple,
                        side: BorderSide(
                          color: selected
                              ? purple
                              : Colors.white12,
                        ),
                        labelStyle: const TextStyle(
                          color: Colors.white,
                        ),
                        onSelected: (_) {
                          setState(() {
                            selectedSeats = seat;
                          });
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            sectionTitle(
              'Room Password',
              Icons.lock_outline,
            ),
            settingsCard(
              child: inputField(
                hint: 'Optional password',
                controller: passwordController,
                obscure: true,
              ),
            ),
            const SizedBox(height: 22),

            sectionTitle('Room Privacy', Icons.security),
            settingsCard(
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: isLocked,
                activeThumbColor: purple,
                title: const Text(
                  'Lock Room',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  isLocked
                      ? 'Room is locked'
                      : 'Room is open to everyone',
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 12,
                  ),
                ),
                secondary: Icon(
                  isLocked ? Icons.lock : Icons.lock_open,
                  color: lightPurple,
                  size: 27,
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
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: purple,
                  foregroundColor: Colors.white,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: saveSettings,
                icon: const Icon(Icons.save_rounded),
                label: const Text(
                  'Save Settings',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
