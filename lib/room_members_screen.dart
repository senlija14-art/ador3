
import 'package:flutter/material.dart';

class RoomMembersScreen extends StatefulWidget {
  const RoomMembersScreen({super.key});

  @override
  State<RoomMembersScreen> createState() => _RoomMembersScreenState();
}

class _RoomMembersScreenState extends State<RoomMembersScreen> {
  final Color bg = const Color(0xFF160B2B);
  final Color card = const Color(0xFF2B1944);
  final Color purple = const Color(0xFF8B35FF);
  final Color lightPurple = const Color(0xFFC77DFF);

  final List<Map<String, dynamic>> members = [
    {'name': 'Ador3 Host', 'id': '10000001', 'level': 35, 'role': 'Host'},
    {'name': 'Riya Khan', 'id': '10000002', 'level': 28, 'role': 'Admin'},
    {'name': 'Mim Akter', 'id': '10000003', 'level': 21, 'role': 'Member'},
    {'name': 'Sakib Hasan', 'id': '10000004', 'level': 18, 'role': 'Member'},
    {'name': 'Tania Islam', 'id': '10000005', 'level': 15, 'role': 'Member'},
    {'name': 'Rahim BD', 'id': '10000006', 'level': 12, 'role': 'Member'},
  ];

  void showAction(String name, String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name - $action (Demo)'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text('Room Members'),
        backgroundColor: bg,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: purple,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.groups,
                  size: 42,
                  color: Colors.white,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Room Members',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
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
                  style: TextStyle(color: lightPurple),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: members.length,
              itemBuilder: (context, index) {
                final member = members[index];
                final String name = member['name'];
                final String role = member['role'];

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
                        backgroundColor: purple,
                        child: Text(
                          name.substring(0, 1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'ID: ${member['id']} | Level: ${member['level']}',
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              role,
                              style: TextStyle(
                                color: role == 'Host'
                                    ? Colors.amber
                                    : lightPurple,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (role == 'Member')
                        PopupMenuButton<String>(
                          icon: const Icon(
                            Icons.more_vert,
                            color: Colors.white,
                          ),
                          color: card,
                          onSelected: (action) {
                            showAction(name, action);
                          },
                          itemBuilder: (context) => const [
                            PopupMenuItem(
                              value: 'Mute',
                              child: Text(
                                'Mute',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            PopupMenuItem(
                              value: 'Kick',
                              child: Text(
                                'Kick',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            PopupMenuItem(
                              value: 'Block',
                              child: Text(
                                'Block',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        )
                      else
                        Icon(
                          Icons.verified,
                          color: lightPurple,
                        ),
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
