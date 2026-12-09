
import 'package:flutter/material.dart';

class RoomMembersScreen extends StatefulWidget {
  const RoomMembersScreen({super.key});

  @override
  State<RoomMembersScreen> createState() =>
      _RoomMembersScreenState();
}

class _RoomMembersScreenState extends State<RoomMembersScreen> {
  final Color bg = const Color(0xFF160B2B);
  final Color card = const Color(0xFF2B1944);
  final Color purple = const Color(0xFF8B35FF);
  final Color lightPurple = const Color(0xFFC77DFF);

  final List<Map<String, dynamic>> members = [
    {'name': 'Ador3 Host', 'id': '10000001', 'level': 35, 'role': 'Host', 'muted': false},
    {'name': 'Riya Khan', 'id': '10000002', 'level': 28, 'role': 'Admin', 'muted': false},
    {'name': 'Mim Akter', 'id': '10000003', 'level': 21, 'role': 'Member', 'muted': false},
    {'name': 'Sakib Hasan', 'id': '10000004', 'level': 18, 'role': 'Member', 'muted': false},
    {'name': 'Tania Islam', 'id': '10000005', 'level': 15, 'role': 'Member', 'muted': false},
    {'name': 'Rahim BD', 'id': '10000006', 'level': 12, 'role': 'Member', 'muted': false},
  ];

  final List<Map<String, dynamic>> blockedMembers = [];

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void muteMember(int index) {
    setState(() {
      members[index]['muted'] = !(members[index]['muted'] as bool);
    });

    final name = members[index]['name'];
    final muted = members[index]['muted'] as bool;

    showMessage(
      muted ? '$name muted' : '$name unmuted',
    );
  }

  void kickMember(int index) {
    final member = members[index];
    final name = member['name'];

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: card,
        title: const Text(
          'Remove Member?',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Do you want to remove $name from this room?',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                members.removeAt(index);
              });
              Navigator.pop(dialogContext);
              showMessage('$name removed from room');
            },
            child: const Text(
              'Remove',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );
  }

  void blockMember(int index) {
    final member = members[index];
    final name = member['name'];

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: card,
        title: const Text(
          'Block Member?',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Do you want to block $name?',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                blockedMembers.add(members.removeAt(index));
              });
              Navigator.pop(dialogContext);
              showMessage('$name added to blocked list');
            },
            child: const Text(
              'Block',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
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
        actions: [
          IconButton(
            tooltip: 'Blocked Members',
            onPressed: () {
              showDialog(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  backgroundColor: card,
                  title: const Text(
                    'Blocked Members',
                    style: TextStyle(color: Colors.white),
                  ),
                  content: SizedBox(
                    width: double.maxFinite,
                    child: blockedMembers.isEmpty
                        ? const Text(
                            'No blocked members',
                            style: TextStyle(color: Colors.white70),
                          )
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            children: blockedMembers.map((member) {
                              return ListTile(
                                leading: const Icon(
                                  Icons.block,
                                  color: Colors.redAccent,
                                ),
                                title: Text(
                                  member['name'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.block),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [purple, const Color(0xFF5420A5)],
              ),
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
                      const Text(
                        'Manage your room members',
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        '${members.length} Active Members',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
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
            child: members.isEmpty
                ? const Center(
                    child: Text(
                      'No members in this room',
                      style: TextStyle(color: Colors.white70),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: members.length,
                    itemBuilder: (context, index) {
                      final member = members[index];
                      final String name = member['name'];
                      final String role = member['role'];
                      final bool muted = member['muted'];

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
                                  Row(
                                    children: [
                                      Text(
                                        role,
                                        style: TextStyle(
                                          color: role == 'Host'
                                              ? Colors.amber
                                              : lightPurple,
                                          fontSize: 12,
                                        ),
                                      ),
                                      if (muted) ...[
                                        const SizedBox(width: 8),
                                        const Icon(
                                          Icons.mic_off,
                                          color: Colors.redAccent,
                                          size: 14,
                                        ),
                                        const Text(
                                          ' Muted',
                                          style: TextStyle(
                                            color: Colors.redAccent,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ],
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
                                  if (action == 'Mute') {
                                    muteMember(index);
                                  } else if (action == 'Kick') {
                                    kickMember(index);
                                  } else if (action == 'Block') {
                                    blockMember(index);
                                  }
                                },
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    value: 'Mute',
                                    child: Text(
                                      muted ? 'Unmute' : 'Mute',
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  const PopupMenuItem(
                                    value: 'Kick',
                                    child: Text(
                                      'Kick',
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  const PopupMenuItem(
                                    value: 'Block',
                                    child: Text(
                                      'Block',
                                      style: TextStyle(
                                        color: Colors.redAccent,
                                      ),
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
