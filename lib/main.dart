
import 'package:flutter/material.dart';
import 'party_screen.dart';
import 'room_screen.dart';

void main() {
  runApp(const Ador3App());
}

const Color purple = Color(0xFF8B35FF);
const Color darkPurple = Color(0xFF160B2B);
const Color lightPurple = Color(0xFFC77DFF);
const Color cardPurple = Color(0xFF2B1944);

class Ador3App extends StatelessWidget {
  const Ador3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ador3',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: darkPurple,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  late final List<Widget> pages = [
    HomePage(onOpenRoom: openRoom),
    const PartyScreen(),
    const RoomScreen(),
    const InboxPage(),
    const ProfilePage(),
  ];

  void openRoom() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RoomScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF211238),
        indicatorColor: purple.withOpacity(0.30),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: lightPurple),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups, color: lightPurple),
            label: 'Party',
          ),
          NavigationDestination(
            icon: Icon(Icons.mic_none),
            selectedIcon: Icon(Icons.mic, color: lightPurple),
            label: 'Live',
          ),
          NavigationDestination(
            icon: Icon(Icons.mail_outline),
            selectedIcon: Icon(Icons.mail, color: lightPurple),
            label: 'Inbox',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: lightPurple),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// HOME PAGE

class HomePage extends StatelessWidget {
  final VoidCallback onOpenRoom;

  const HomePage({
    super.key,
    required this.onOpenRoom,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 23,
                backgroundColor: purple,
                child: Icon(Icons.mic, color: Colors.white),
              ),
              const SizedBox(width: 10),
              const Text(
                'Ador3',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Notifications coming soon'),
                    ),
                  );
                },
                icon: const Icon(Icons.notifications_none),
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Wallet coming soon'),
                    ),
                  );
                },
                icon: const Icon(Icons.diamond_outlined),
              ),
            ],
          ),

          const SizedBox(height: 25),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text('Following', style: TextStyle(fontSize: 16)),
              Text(
                'Party',
                style: TextStyle(
                  fontSize: 16,
                  color: lightPurple,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text('Live', style: TextStyle(fontSize: 16)),
            ],
          ),

          const SizedBox(height: 22),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [purple, Color(0xFF5120A0)],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to Ador3',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Connect • Chat • Make Friends',
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 15),
                Icon(
                  Icons.headphones,
                  size: 48,
                  color: Colors.white,
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              const Expanded(
                child: Text(
                  'Popular Rooms',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: onOpenRoom,
                child: const Text('Create Room'),
              ),
            ],
          ),

          const SizedBox(height: 14),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.15,
            ),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: onOpenRoom,
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  decoration: BoxDecoration(
                    color: cardPurple,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: purple.withOpacity(0.5),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.mic,
                        size: 35,
                        color: lightPurple,
                      ),
                      const SizedBox(height: 9),
                      Text(
                        'Voice Room ${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Tap to enter',
                        style: TextStyle(color: Colors.white60),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// INBOX PAGE

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkPurple,
      appBar: AppBar(
        backgroundColor: darkPurple,
        title: const Text('Inbox'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.mark_email_unread_outlined,
              size: 75,
              color: lightPurple,
            ),
            SizedBox(height: 15),
            Text(
              'Your Messages',
              style: TextStyle(
                color: Colors.white,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'No messages yet',
              style: TextStyle(color: Colors.white60),
            ),
          ],
        ),
      ),
    );
  }
}

// PROFILE PAGE

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget profileOption(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardPurple,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(icon, color: lightPurple),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white54,
          size: 15,
        ),
        onTap: () {},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkPurple,
      appBar: AppBar(
        backgroundColor: darkPurple,
        title: const Text('My Profile'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 48,
              backgroundColor: purple,
              child: Icon(
                Icons.person,
                size: 55,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Ador3 User',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'ID: 10000001',
              style: TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 22),

            Row(
              children: [
                _stat('0', 'Followers'),
                _stat('0', 'Following'),
                _stat('1', 'Level'),
              ],
            ),

            const SizedBox(height: 25),

            profileOption(Icons.edit, 'Edit Profile'),
            profileOption(Icons.account_balance_wallet, 'My Wallet'),
            profileOption(Icons.card_giftcard, 'My Gifts'),
            profileOption(Icons.workspace_premium, 'VIP Center'),
            profileOption(Icons.emoji_events, 'Ranking'),
            profileOption(Icons.settings, 'Settings'),
          ],
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              color: lightPurple,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
