
import 'package:flutter/material.dart';

const purple = Color(0xFF8B35FF);
const darkPurple = Color(0xFF160B2B);
const lightPurple = Color(0xFFC77DFF);

class RoomScreen extends StatefulWidget {
  final int initialSeatCount;
  final bool isHost;

  const RoomScreen({
    super.key,
    this.initialSeatCount = 16,
    this.isHost = true,
  });

  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  late int seatCount;
  bool isMicOn = false;

  final List<int> seatOptions = [8, 10, 16, 20, 30];

  @override
  void initState() {
    super.initState();
    seatCount = seatOptions.contains(widget.initialSeatCount)
        ? widget.initialSeatCount
        : 16;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkPurple,
      appBar: AppBar(
        backgroundColor: const Color(0xFF25113D),
        foregroundColor: Colors.white,
        title: const Text('Ador3 Voice Room'),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            color: const Color(0xFF24113D),
            child: const Column(
              children: [
                Icon(Icons.workspace_premium,
                    color: Colors.amber, size: 35),
                SizedBox(height: 8),
                Text(
                  'Welcome to Ador3 Party',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Room ID: 100001',
                  style: TextStyle(color: Colors.white60),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Microphone Seats',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DropdownButton<int>(
                  value: seatCount,
                  dropdownColor: const Color(0xFF35204D),
                  style: const TextStyle(color: Colors.white),
                  underline: Container(),
                  items: seatOptions.map((number) {
                    return DropdownMenuItem<int>(
                      value: number,
                      child: Text('$number Seats'),
                    );
                  }).toList(),
                  onChanged: widget.isHost
                      ? (value) {
                          if (value != null) {
                            setState(() => seatCount = value);
                          }
                        }
                      : null,
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: seatCount,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 18,
                childAspectRatio: 0.82,
              ),
              itemBuilder: (context, index) {
                final occupied = index == 0;

                return Column(
                  children: [
                    Container(
                      width: 57,
                      height: 57,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: occupied
                            ? purple
                            : const Color(0xFF302044),
                        border: Border.all(
                          color: occupied
                              ? lightPurple
                              : Colors.white24,
                          width: 2,
                        ),
                        boxShadow: occupied
                            ? [
                                BoxShadow(
                                  color: purple.withOpacity(0.5),
                                  blurRadius: 12,
                                ),
                              ]
                            : [],
                      ),
                      child: Icon(
                        occupied ? Icons.person : Icons.add,
                        color: Colors.white,
                        size: 27,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      occupied ? 'Host' : 'Seat ${index + 1}',
                      maxLines: 1,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 15,
              horizontal: 12,
            ),
            color: const Color(0xFF24113D),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _control(Icons.chat, 'Chat', () {}),
                _control(
                  isMicOn ? Icons.mic : Icons.mic_off,
                  isMicOn ? 'Mic On' : 'Mic Off',
                  () => setState(() => isMicOn = !isMicOn),
                ),
                _control(Icons.card_giftcard, 'Gift', () {}),
                _control(Icons.share, 'Share', () {}),
                _control(
                  Icons.call_end,
                  'Leave',
                  () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _control(
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: purple,
            child: Icon(icon, color: Colors.white, size: 21),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
