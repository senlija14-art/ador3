
import 'package:flutter/material.dart';

const Color roomPurple = Color(0xFF00D6A0);
const Color roomDarkPurple = Color(0xFF03120E);
const Color roomLightPurple = Color(0xFF80FFE0);
const Color roomCardPurple = Color(0xFF10251E);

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
  bool soundOn = true;
  bool isLocked = false;

  String roomName = 'আদর';
  String announcement =
      'Welcome to the room! Please respect each other and chat kindly!';

  int selectedTab = 0;

  final Set<int> occupiedSeats = {0};

  static const Color bg = Color(0xFF03120E);
  static const Color card = Color(0xFF10251E);
  static const Color green = Color(0xFF00D6A0);
  static const Color lightGreen = Color(0xFF80FFE0);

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
      SnackBar(
        content: Text(message),
        backgroundColor: card,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            // TOP PROFILE HEADER
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF263C34),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 27,
                            backgroundColor: green,
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  roomName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 19,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                const Text(
                                  'ID: 1214267',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              showMessage('Room information');
                            },
                            icon: const Icon(
                              Icons.card_membership_outlined,
                              color: Colors.white,
                              size: 27,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.power_settings_new,
                      color: Colors.white,
                      size: 39,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 45),

            // TROPHY AND ONLINE COUNT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  const Icon(
                    Icons.emoji_events,
                    color: Colors.amber,
                    size: 30,
                  ),
                  const SizedBox(width: 24),
                  const Text(
                    '0',
                    style: TextStyle(
                      color: Colors.amber,
                      fontSize: 22,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 55,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFF35433E),
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      '0',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // MICROPHONE SEATS
            Expanded(
              flex: 5,
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 5,
                ),
                itemCount: seatCount,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 90,
                ),
                itemBuilder: (context, index) {
                  return buildSeat(index);
                },
              ),
            ),

            // CHAT SECTION
            Expanded(
              flex: 5,
              child: buildChatSection(),
            ),

            // BOTTOM CONTROLS
            buildBottomControls(),
          ],
        ),
      ),
    );
  }

  // MICROPHONE SEAT
  Widget buildSeat(int index) {
    final bool occupied = occupiedSeats.contains(index);

    return InkWell(
      borderRadius: BorderRadius.circular(50),
      onTap: () {
        if (index == 0) {
          showMessage('This is the host seat');
          return;
        }

        setState(() {
          if (occupied) {
            occupiedSeats.remove(index);
          } else {
            occupiedSeats.add(index);
          }
        });

        showMessage(
          occupied ? 'Seat ${index + 1} left' : 'Seat ${index + 1} joined',
        );
      },
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF35443F),
              border: Border.all(
                color: occupied ? green : Colors.white38,
                width: 1.8,
              ),
            ),
            child: Icon(
              occupied ? Icons.person : Icons.mic_none,
              color: occupied ? Colors.white : Colors.white60,
              size: 35,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '${index + 1}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  // CHAT SECTION
  Widget buildChatSection() {
    return Column(
      children: [
        // CHAT TABS
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Row(
            children: [
              buildTab('All', 0),
              buildTab('Message', 1),
              buildTab('Gift', 2),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // CHAT MESSAGES
        Expanded(
          child: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(22, 5, 85, 10),
                children: [
                  if (selectedTab == 0 || selectedTab == 1) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CircleAvatar(
                          radius: 21,
                          backgroundColor: green,
                          child: Icon(
                            Icons.campaign,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF061B13),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              announcement,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 21,
                          backgroundColor: green,
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'আদর ♂',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.verified,
                          color: Colors.lightBlueAccent,
                          size: 19,
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF061B13),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'আদর joined the room',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],

                  if (selectedTab == 2)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(25),
                        child: Text(
                          'Gift messages will appear here',
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              // RIGHT SIDE GIFT BUTTONS
              Positioned(
                right: 0,
                bottom: 10,
                child: Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        showMessage('Special gift selected');
                      },
                      icon: const Icon(
                        Icons.diamond,
                        color: Colors.orangeAccent,
                        size: 48,
                      ),
                    ),
                    const SizedBox(height: 10),
                    InkWell(
                      onTap: () {
                        showMessage('Treasure Chest');
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.card_giftcard,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),
                    ),
                    const Text(
                      'Open',
                      style: TextStyle(
                        color: Colors.orangeAccent,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // CHAT TAB
  Widget buildTab(String title, int index) {
    final bool selected = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 24),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : Colors.white60,
            fontSize: 19,
            fontWeight:
                selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  // BOTTOM CONTROL BUTTONS
  Widget buildBottomControls() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 12,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF06150F),
        border: Border(
          top: BorderSide(
            color: Colors.white12,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          controlButton(
            Icons.emoji_emotions,
            'Hi',
            () => showMessage('Say Hi!'),
          ),
          controlButton(
            Icons.chat_bubble,
            'Chat',
            () => showMessage('Chat selected'),
          ),
          controlButton(
            Icons.sports_esports,
            'Game',
            () => showMessage('Game selected'),
          ),
          controlButton(
            Icons.card_giftcard,
            'Gift',
            () => showMessage('Gift selected'),
          ),
          controlButton(
            soundOn ? Icons.volume_up : Icons.volume_off,
            'Sound',
            () {
              setState(() {
                soundOn = !soundOn;
              });
            },
          ),
          controlButton(
            Icons.apps,
            'More',
            () => showMoreOptions(),
          ),
        ],
      ),
    );
  }

  Widget controlButton(
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(35),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 49,
            height: 49,
            decoration: BoxDecoration(
              color: const Color(0xFF263B32),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white12,
              ),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 26,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // MORE OPTIONS
  void showMoreOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: card,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.lock,
                  color: green,
                ),
                title: const Text(
                  'Lock / Unlock Room',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  setState(() {
                    isLocked = !isLocked;
                  });
                  Navigator.pop(context);
                  showMessage(
                    isLocked ? 'Room Locked' : 'Room Unlocked',
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.campaign,
                  color: green,
                ),
                title: const Text(
                  'Room Announcement',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  showAnnouncementDialog();
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.settings,
                  color: green,
                ),
                title: const Text(
                  'Room Settings',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  showMessage('Room Settings');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ANNOUNCEMENT EDIT
  void showAnnouncementDialog() {
    final controller = TextEditingController(
      text: announcement,
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: card,
          title: const Text(
            'Room Announcement',
            style: TextStyle(color: Colors.white),
          ),
          content: TextField(
            controller: controller,
            maxLines: 4,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Write announcement',
              hintStyle: TextStyle(color: Colors.white54),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  announcement = controller.text;
                });
                Navigator.pop(context);
              },
              child: const Text(
                'Save',
                style: TextStyle(color: green),
              ),
            ),
          ],
        );
      },
    );
  }
}
