
import 'package:flutter/material.dart';
import 'room_screen.dart';
import 'create_room_screen.dart';

const partyPurple = Color(0xFF8B35FF);
const partyDark = Color(0xFF160B2B);

class PartyScreen extends StatelessWidget {
  const PartyScreen({super.key});

  void openRoom(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RoomScreen(),
      ),
    );
  }

  void openCreateRoom(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CreateRoomScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: partyDark,
      appBar: AppBar(
        backgroundColor: const Color(0xFF25113D),
        foregroundColor: Colors.white,
        title: const Text(
          'Ador3 Party',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF9B42FF),
                    Color(0xFF5015A0),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.headphones,
                    color: Colors.white,
                    size: 45,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Create Your Voice Room',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Invite friends and enjoy the party!',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton.icon(
                    onPressed: () => openCreateRoom(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Create Room'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: partyPurple,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Popular Voice Rooms',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            ...List.generate(4, (index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 13),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFF2B1944),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: partyPurple.withOpacity(0.4),
                  ),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 25,
                      backgroundColor: partyPurple,
                      child: Icon(
                        Icons.mic,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ador3 Party Room ${index + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'Voice Chat • Party',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () => openRoom(context),
                      child: const Text('Join'),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
