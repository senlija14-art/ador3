
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
  bool muteAll = false;

  int themeIndex = 0;
  int backgroundIndex = 0;
  int selectedTab = 0;

  String roomName = 'আদর';
  String roomId = '1214267';
  String announcement =
      'Welcome to the room! Please respect each other and chat kindly!';

  final Set<int> occupiedSeats = {0};
  final List<String> messages = [
    'আদর joined the room',
  ];

  final List<Color> accents = [
    const Color(0xFF9B35FF),
    const Color(0xFF00CFA8),
    const Color(0xFFFF4E9B),
    const Color(0xFF398BFF),
    const Color(0xFFFFA52F),
  ];

  final List<List<Color>> backgrounds = [
    [const Color(0xFF080014), const Color(0xFF19052F)],
    [const Color(0xFF10051F), const Color(0xFF30104E)],
    [const Color(0xFF080820), const Color(0xFF171044)],
    [const Color(0xFF160515), const Color(0xFF350D38)],
  ];

  Color get accent => accents[themeIndex];
  Color get card => Color.lerp(
        const Color(0xFF160B29),
        accent,
        0.12,
      )!;

  Color get bg => backgrounds[backgroundIndex][0];

  @override
  void initState() {
    super.initState();
    const options = [8, 10, 16, 20, 30];
    seatCount = options.contains(widget.initialSeatCount)
        ? widget.initialSeatCount
        : 16;
  }

  void notify(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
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
            const SizedBox(height: 7),
            buildHeader(),
            buildTrophy(),
            Expanded(
              flex: 5,
              child: buildSeats(),
            ),
            Expanded(
              flex: 4,
              child: buildChat(),
            ),
            buildBottomBar(),
          ],
        ),
      ),
    );
  }

  // HEADER
  Widget buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: accent.withOpacity(0.5)),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 23,
                    backgroundColor: accent,
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 27,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              roomName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Icon(
                              Icons.verified,
                              color: Colors.lightBlueAccent,
                              size: 15,
                            ),
                          ],
                        ),
                        Text(
                          'ID: $roomId',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: openRoomInfo,
                    icon: const Icon(
                      Icons.message,
                      color: Colors.white,
                      size: 23,
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: confirmLeave,
            icon: const Icon(
              Icons.power_settings_new,
              color: Colors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  // TROPHY
  Widget buildTrophy() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 10,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.emoji_events,
            color: Colors.amber,
            size: 27,
          ),
          const SizedBox(width: 14),
          const Text(
            '0',
            style: TextStyle(
              color: Colors.amber,
              fontSize: 17,
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: openRoomRanking,
            child: CircleAvatar(
              radius: 21,
              backgroundColor: card,
              child: Text(
                '${occupiedSeats.length}',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // SEATS
  Widget buildSeats() {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 4,
      ),
      itemCount: seatCount,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 7,
        mainAxisSpacing: 3,
        mainAxisExtent: 70,
      ),
      itemBuilder: (context, index) {
        return buildSeat(index);
      },
    );
  }

  Widget buildSeat(int index) {
    final occupied = occupiedSeats.contains(index);

    return InkWell(
      onTap: () {
        if (index == 0) {
          notify('Host Seat');
          return;
        }

        if (isLocked && !widget.isHost) {
          notify('This room is locked');
          return;
        }

        setState(() {
          if (occupied) {
            occupiedSeats.remove(index);
          } else {
            occupiedSeats.add(index);
          }
        });

        notify(
          occupied
              ? 'Seat ${index + 1} left'
              : 'Seat ${index + 1} joined',
        );
      },
      child: Column(
        children: [
          Container(
            width: 51,
            height: 51,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: card,
              border: Border.all(
                color: occupied ? accent : accent.withOpacity(0.55),
                width: occupied ? 2 : 1.3,
              ),
              boxShadow: occupied
                  ? [
                      BoxShadow(
                        color: accent.withOpacity(0.45),
                        blurRadius: 10,
                      ),
                    ]
                  : [],
            ),
            child: Icon(
              occupied ? Icons.person : Icons.mic_none,
              color: Colors.white70,
              size: 25,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            index == 0 ? 'Host' : '${index + 1}',
            style: TextStyle(
              color: index == 0 ? accent : Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // CHAT
  Widget buildChat() {
    return Column(
      children: [
        SizedBox(
          height: 36,
          child: Row(
            children: [
              buildTab('All', 0),
              buildTab('Message', 1),
              buildTab('Gift', 2),
              buildTab('Members', 3),
            ],
          ),
        ),
        Divider(
          color: accent.withOpacity(0.25),
          height: 1,
        ),
        Expanded(
          child: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(12, 8, 75, 8),
                children: [
                  if (selectedTab == 0 || selectedTab == 1) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: accent,
                          child: const Icon(
                            Icons.campaign,
                            color: Colors.white,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: card,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              announcement,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...messages.map(
                      (message) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 17,
                              backgroundColor: accent,
                              child: const Icon(
                                Icons.person,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: card,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  message,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (selectedTab == 2)
                    const Center(
                      child: Text(
                        'Gift messages will appear here',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  if (selectedTab == 3)
                    Center(
                      child: Text(
                        '${occupiedSeats.length} Members in Room',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ),
                ],
              ),
              Positioned(
                right: 0,
                bottom: 5,
                child: Column(
                  children: [
                    IconButton(
                      onPressed: openGift,
                      icon: Icon(
                        Icons.diamond,
                        color: Colors.amber,
                        size: 33,
                      ),
                    ),
                    InkWell(
                      onTap: openTreasure,
                      child: Container(
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.card_giftcard,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    ),
                    const Text(
                      'Open',
                      style: TextStyle(
                        color: Colors.orangeAccent,
                        fontSize: 11,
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

  Widget buildTab(String title, int index) {
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() => selectedTab = index);
        },
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: selectedTab == index ? Colors.white : Colors.white60,
              fontWeight: selectedTab == index
                  ? FontWeight.bold
                  : FontWeight.normal,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  // BOTTOM CONTROLS
  Widget buildBottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 5,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: bg,
        border: Border(
          top: BorderSide(color: accent.withOpacity(0.3)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          bottomButton(Icons.emoji_emotions, 'Hi', sendHi),
          bottomButton(Icons.chat_bubble, 'Chat', openChat),
          bottomButton(Icons.sports_esports, 'Game', openGame),
          bottomButton(Icons.card_giftcard, 'Gift', openGift),
          bottomButton(
            soundOn ? Icons.volume_off : Icons.volume_up,
            'Sound',
            () {
              setState(() => soundOn = !soundOn);
              notify(soundOn ? 'Sound On' : 'Sound Off');
            },
          ),
          bottomButton(Icons.apps, 'More', openMore),
        ],
      ),
    );
  }

  Widget bottomButton(
    IconData icon,
    String label,
    VoidCallback action,
  ) {
    return InkWell(
      onTap: action,
      borderRadius: BorderRadius.circular(30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: card,
              border: Border.all(
                color: accent.withOpacity(0.6),
              ),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 21,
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

  // MORE MENU
  void openMore() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white38,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(height: 15),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 5,
                  childAspectRatio: 0.82,
                  children: [
                    moreItem(Icons.palette, 'Change\nTheme', () {
                      setState(() {
                        themeIndex = (themeIndex + 1) % accents.length;
                      });
                      closeSheet(sheetContext);
                      notify('Theme changed');
                    }),
                    moreItem(Icons.image, 'Change\nBackground', () {
                      setState(() {
                        backgroundIndex =
                            (backgroundIndex + 1) % backgrounds.length;
                      });
                      closeSheet(sheetContext);
                      notify('Background changed');
                    }),
                    moreItem(Icons.grid_view, 'Room\nSize', () {
                      closeSheet(sheetContext);
                      openRoomSize();
                    }),
                    moreItem(Icons.lock, 'Lock\nRoom', () {
                      setState(() => isLocked = !isLocked);
                      closeSheet(sheetContext);
                      notify(isLocked ? 'Room Locked' : 'Room Unlocked');
                    }),
                    moreItem(Icons.campaign, 'Announce\nment', () {
                      closeSheet(sheetContext);
                      editAnnouncement();
                    }),
                    moreItem(Icons.settings, 'Room\nSettings', () {
                      closeSheet(sheetContext);
                      openSettings();
                    }),
                    moreItem(Icons.person_add, 'Invite\nFriends', () {
                      closeSheet(sheetContext);
                      inviteFriends();
                    }),
                    moreItem(Icons.bar_chart, 'Room\nRanking', () {
                      closeSheet(sheetContext);
                      openRoomRanking();
                    }),
                    moreItem(Icons.admin_panel_settings, 'Admin\nPanel', () {
                      closeSheet(sheetContext);
                      openAdminPanel();
                    }),
                    moreItem(Icons.logout, 'Leave\nRoom', () {
                      closeSheet(sheetContext);
                      confirmLeave();
                    }),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(12),
                    ),
                    onPressed: () => closeSheet(sheetContext),
                    icon: const Icon(Icons.close),
                    label: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void closeSheet(BuildContext sheetContext) {
    Navigator.pop(sheetContext);
  }

  Widget moreItem(
    IconData icon,
    String title,
    VoidCallback action,
  ) {
    return InkWell(
      onTap: action,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: accent, size: 24),
          const SizedBox(height: 5),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }

  // ROOM SIZE
  void openRoomSize() {
    const options = [8, 10, 16, 20, 30];

    showModalBottomSheet(
      context: context,
      backgroundColor: card,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Select Room Size',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: options.map((size) {
                    return ChoiceChip(
                      label: Text('$size Seats'),
                      selected: seatCount == size,
                      selectedColor: accent,
                      onSelected: (_) {
                        setState(() {
                          seatCount = size;
                          occupiedSeats.removeWhere(
                            (seat) => seat >= size,
                          );
                        });
                        Navigator.pop(sheetContext);
                        notify('Room size changed to $size');
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  // ANNOUNCEMENT
  void editAnnouncement() {
    final controller = TextEditingController(text: announcement);

    showDialog(
      context: context,
      builder: (dialogContext) {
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
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() => announcement = controller.text);
                Navigator.pop(dialogContext);
                notify('Announcement updated');
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // ROOM SETTINGS
  void openSettings() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, updateDialog) {
            return AlertDialog(
              backgroundColor: card,
              title: const Text(
                'Room Settings',
                style: TextStyle(color: Colors.white),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SwitchListTile(
                    title: const Text(
                      'Lock Room',
                      style: TextStyle(color: Colors.white),
                    ),
                    value: isLocked,
                    activeColor: accent,
                    onChanged: (value) {
                      setState(() => isLocked = value);
                      updateDialog(() {});
                    },
                  ),
                  SwitchListTile(
                    title: const Text(
                      'Mute All',
                      style: TextStyle(color: Colors.white),
                    ),
                    value: muteAll,
                    activeColor: accent,
                    onChanged: (value) {
                      setState(() => muteAll = value);
                      updateDialog(() {});
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // INVITE
  void inviteFriends() {
    Clipboard.setData(
      ClipboardData(text: 'Join my Ador3 room! Room ID: $roomId'),
    );
    notify('Room invitation copied!');
  }

  // RANKING
  void openRoomRanking() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: card,
          title: const Text(
            'Room Ranking',
            style: TextStyle(color: Colors.white),
          ),
          content: Text(
            'Room: $roomName\n'
            'Room ID: $roomId\n'
            'Members: ${occupiedSeats.length}\n'
            'Trophy: 0',
            style: const TextStyle(
              color: Colors.white70,
              height: 1.8,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  // ADMIN PANEL
  void openAdminPanel() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: card,
          title: const Text(
            'Room Admin Panel',
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.people, color: accent),
                title: const Text(
                  'Room Members',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => selectedTab = 3);
                },
              ),
              ListTile(
                leading: Icon(Icons.volume_off, color: accent),
                title: const Text(
                  'Mute All Members',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  setState(() => muteAll = !muteAll);
                  Navigator.pop(context);
                  notify(muteAll ? 'All muted' : 'Mute All disabled');
                },
              ),
              ListTile(
                leading: Icon(Icons.lock, color: accent),
                title: const Text(
                  'Lock / Unlock Room',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  setState(() => isLocked = !isLocked);
                  Navigator.pop(context);
                  notify(isLocked ? 'Room Locked' : 'Room Unlocked');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // CHAT
  void openChat() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: card,
          title: const Text(
            'Send Message',
            style: TextStyle(color: Colors.white),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Write your message',
              hintStyle: TextStyle(color: Colors.white54),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final value = controller.text.trim();
                if (value.isNotEmpty) {
                  setState(() {
                    messages.add('$roomName: $value');
                    selectedTab = 0;
                  });
                }
                Navigator.pop(dialogContext);
              },
              child: const Text('Send'),
            ),
          ],
        );
      },
    );
  }

  void sendHi() {
    setState(() {
      messages.add('$roomName says Hi! 👋');
      selectedTab = 0;
    });
    notify('Hi sent!');
  }

  // GIFT
  void openGift() {
    showModalBottomSheet(
      context: context,
      backgroundColor: card,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Select a Gift',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    giftItem('🌹', 'Rose'),
                    giftItem('💎', 'Diamond'),
                    giftItem('🎁', 'Gift'),
                    giftItem('👑', 'Crown'),
                  ],
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget giftItem(String emoji, String name) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        notify('$name selected (Gift service not connected)');
      },
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 29)),
          Text(
            name,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }

  void openTreasure() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: card,
          title: const Text(
            'Treasure Chest',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Treasure Chest is ready for future reward integration.',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  // GAME
  void openGame() {
    showModalBottomSheet(
      context: context,
      backgroundColor: card,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Room Games',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.casino, color: Colors.white),
                title: const Text(
                  'Dice Game',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  notify('Dice Game selected');
                },
              ),
              ListTile(
                leading: const Icon(Icons.quiz, color: Colors.white),
                title: const Text(
                  'Quiz Game',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  notify('Quiz Game selected');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ROOM INFO
  void openRoomInfo() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: card,
          title: Text(
            roomName,
            style: const TextStyle(color: Colors.white),
          ),
          content: Text(
            'Room ID: $roomId\n'
            'Seats: $seatCount\n'
            'Members: ${occupiedSeats.length}\n'
            'Status: ${isLocked ? "Locked" : "Open"}',
            style: const TextStyle(
              color: Colors.white70,
              height: 1.8,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  // LEAVE ROOM
  void confirmLeave() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: card,
          title: const Text(
            'Leave Room?',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Are you sure you want to leave this room?',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text(
                'Leave',
                style: TextStyle(color: Colors.redAccent),
              ),
            ),
          ],
        );
      },
    );
  }
}
