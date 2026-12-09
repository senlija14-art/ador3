
import 'package:flutter/material.dart';
import 'room_settings_screen.dart';
import 'room_members_screen.dart';
import 'room_admin_screen.dart';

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

  String roomName = 'Ador3 Voice Party';
  String announcement = 'Welcome to Ador3 Voice Party!';
  String roomPassword = '';

  bool micOn = false;
  bool isLocked = false;

  final List<int> seatOptions = [8, 10, 16, 20, 30];

  @override
  void initState() {
    super.initState();

    seatCount = seatOptions.contains(widget.initialSeatCount)
        ? widget.initialSeatCount
        : 16;
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> openRoomSettings() async {
    if (!widget.isHost) {
      showMessage('Only the room host can open settings');
      return;
    }

    final result = await Navigator.push<RoomSettingsData>(
      context,
      MaterialPageRoute(
        builder: (_) => RoomSettingsScreen(
          initialRoomName: roomName,
          initialAnnouncement: announcement,
          initialSeatCount: seatCount,
          initialPassword: roomPassword,
          initialIsLocked: isLocked,
        ),
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      roomName = result.roomName;
      announcement = result.announcement;
      seatCount = result.seatCount;
      roomPassword = result.password;
      isLocked = result.isLocked;
    });

    showMessage('Room settings updated');
  }

  void openRoomMembers() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RoomMembersScreen(),
      ),
    );
  }

  void openRoomAdmins() {
    if (!widget.isHost) {
      showMessage('Only the room host can manage admins');
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RoomAdminScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: roomDarkPurple,
      appBar: AppBar(
        backgroundColor: roomDarkPurple,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Ador3 Live Room',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Room Members',
            onPressed: openRoomMembers,
            icon: const Icon(Icons.groups),
          ),
          IconButton(
            tooltip: 'Room Admins',
            onPressed: openRoomAdmins,
            icon: const Icon(Icons.admin_panel_settings),
          ),
          IconButton(
            tooltip: 'Room Settings',
            onPressed: openRoomSettings,
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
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
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Microphone Seats',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (widget.isHost)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: roomCardPurple,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: roomPurple),
                      ),
                      child: DropdownButton<int>(
                        value: seatCount,
                        dropdownColor: roomCardPurple,
                        underline: const SizedBox(),
                        style: const TextStyle(color: Colors.white),
                        items: seatOptions.map((count) {
                          return DropdownMenuItem<int>(
                            value: count,
                            child: Text('$count Seats'),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              seatCount = value;
                            });
                          }
                        },
                      ),
                    )
                  else
                    Text(
                      '$seatCount Seats',
                      style: const TextStyle(
                        color: roomLightPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),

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

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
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
