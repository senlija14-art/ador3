
import 'package:flutter/material.dart';

class RoomMembersScreen extends StatefulWidget {
  const RoomMembersScreen({super.key});

  @override
  State<RoomMembersScreen> createState() => _RoomMembersScreenState();
}

class _RoomMembersScreenState extends State<RoomMembersScreen> {
  static const Color bg = Color(0xFF160B2B);
  static const Color card = Color(0xFF2B1944);
  static const Color purple = Color(0xFF8B35FF);
  static const Color lightPurple = Color(0xFFC77DFF);

  final List<Map<String, dynamic>> members = [
    {'name': 'Ador3 Host', 'id': '10000001', 'level': 35, 'role': 'Host'},
    {'name': 'Riya Khan', 'id': '10000002', 'level': 28, 'role': 'Admin'},
    {'name': 'Mim Akter', 'id': '10000003', 'level': 21, 'role': 'Member'},
    {'name': 'Sakib Hasan', 'id': '10000004', 'level': 18, 'role': 'Member'},
    {'name': 'Tania Islam', 'id': '10000005', 'level': 15, 'role': 'Member'},
    {'name': 'Rahim BD', 'id': '10000006', 'level': 12, 'role': 'Member'},
  ];

  void memberAction(String name, String action) {
    if (action == 'Kick' || action == 'Block') {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: card,
          title: Text('$action Member?', style: const TextStyle(color: Colors.white)),
          content: Text(
            '$name-কে $action করতে চাও?',
            style: const TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(this.context).showSnackBar(
                  SnackBar(content: Text('$name: $action demo action')),
                );
              },
              child: Text(action, style: const TextStyle(color: lightPurple)),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$name muted (demo)')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        foregroundColor: Colors.white,
        title: const Text('Room Members'),
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [purple, Color(0xFF5420A0)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.groups, size: 42, color: Colors.white),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Room Members',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Manage your room members',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                const Text(
                  'All Members',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  '${members.length} Members',
                  style: const TextStyle(color: lightPurple),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: members.length,
              itemBuilder: (context, index) {
                final member = members[index];
                final role = member['role'] as String;

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: purple.withOpacity(0.35),
                        child: Text(
                          member['name'].toString()[0],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              member['name'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'ID: ${member['id']}  •  Lv. ${member['level']}',
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              role,
                              style: TextStyle(
                                color: role == 'Host'
                                    ? Colors.amber
                                    : role == 'Admin'
                                        ? lightPurple
                                        : Colors.white60,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (role == 'Member')
                        PopupMenuButton<String>(
                          color: card,
                          icon: const Icon(
                            Icons.more_vert,
                            color: Colors.white,
                          ),
                          onSelected: (action) =>
                              memberAction(member['name'], action),
                          itemBuilder: (context) => const [
                            PopupMenuItem(
                              value: 'Mute',
                              child: Text('Mute', style: TextStyle(color: Colors.white)),
                            ),
                            PopupMenuItem(
                              value: 'Kick',
                              child: Text('Kick', style: TextStyle(color: Colors.white)),
                            ),
                            PopupMenuItem(
                              value: 'Block',
                              child: Text('Block', style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        )
                      else
                        const Icon(Icons.verified, color: lightPurple),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
