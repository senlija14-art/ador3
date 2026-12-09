
import 'package:flutter/material.dart';

const Color roomPurple = Color(0xFF8B35FF);
const Color roomDarkPurple = Color(0xFF160B2B);
const Color roomLightPurple = Color(0xFFC77DFF);
const Color roomCardPurple = Color(0xFF2B1944);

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
  bool micOn = false;

  String roomName = 'Ador3 Voice Party';
  String announcement = 'Welcome to Ador3 Voice Party!';
  bool isLocked = false;

  @override
  void initState() {
    super.initState();

    const options = [8, 10, 16, 20, 30];
    seatCount = options.contains(widget.initialSeatCount)
        ? widget.initialSeatCount
        : 16;
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: roomDarkPurple,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Room information
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: roomCardPurple,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 27,
                    backgroundColor: roomPurple,
                    child: Icon(
                      Icons.mic,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          roomName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Room ID: 100001',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        if (isLocked)
                          const Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.lock,
                                  color: Colors.amber,
                                  size: 13,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Locked Room',
                                  style: TextStyle(
                                    color: Colors.amber,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.workspace_premium,
                    color: Colors.amber,
                    size: 35,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Microphone seat title (no dropdown)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Microphone Seats',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Microphone seats
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                itemCount: seatCount,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.82,
                ),
                itemBuilder: (context, index) {
                  return buildSeat(index);
                },
              ),
            ),

            // Room announcement
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 14),
              padding: const EdgeInsets.all(11),
              width: double.infinity,
              decoration: BoxDecoration(
                color: roomCardPurple,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.campaign,
                    color: roomLightPurple,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      announcement.isEmpty
                          ? 'No room announcement'
                          : announcement,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Room controls
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 12,
              ),
              color: roomCardPurple,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  controlButton(
                    Icons.chat_bubble_outline,
                    'Chat',
                    () => showMessage('Chat UI is not connected yet'),
                  ),
                  controlButton(
                    micOn ? Icons.mic : Icons.mic_off,
                    micOn ? 'Mic On' : 'Mic Off',
                    () {
                      setState(() {
                        micOn = !micOn;
                      });
                    },
                  ),
                  controlButton(
                    Icons.card_giftcard,
                    'Gift',
                    () => showMessage('Gift feature is not connected yet'),
                  ),
                  controlButton(
                    Icons.share,
                    'Share',
                    () => showMessage('Share feature is not connected yet'),
                  ),
                  controlButton(
                    Icons.logout,
                    'Leave',
                    () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSeat(int index) {
    final bool isHostSeat = index == 0;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 57,
          height: 57,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: roomCardPurple,
            border: Border.all(
              color: isHostSeat ? Colors.amber : roomPurple,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: roomPurple.withOpacity(0.35),
                blurRadius: 10,
              ),
            ],
          ),
          child: Icon(
            isHostSeat ? Icons.person : Icons.add,
            color: isHostSeat ? Colors.amber : roomLightPurple,
            size: 29,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          isHostSeat ? 'Host' : 'Seat ${index + 1}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 3),
        Icon(
          isHostSeat ? Icons.mic : Icons.mic_off,
          color: isHostSeat ? Colors.greenAccent : Colors.white38,
          size: 16,
        ),
      ],
    );
  }

  Widget controlButton(
    IconData icon,
    String label,
    VoidCallback onPressed,
  ) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 23,
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
