
import 'package:flutter/material.dart';

class RoomAdminScreen extends StatefulWidget {
  const RoomAdminScreen({super.key});

  @override
  State<RoomAdminScreen> createState() => _RoomAdminScreenState();
}

class _RoomAdminScreenState extends State<RoomAdminScreen> {
  static const Color bg = Color(0xFF160B2B);
  static const Color card = Color(0xFF2B1944);
  static const Color purple = Color(0xFF8B35FF);
  static const Color lightPurple = Color(0xFFC77DFF);

  final List<Map<String, String>> admins = [
    {'name': 'Riya Khan', 'id': '10000002'},
    {'name': 'Mim Akter', 'id': '10000003'},
  ];

  final List<Map<String, String>> availableMembers = [
    {'name': 'Sakib Hasan', 'id': '10000004'},
    {'name': 'Tania Islam', 'id': '10000005'},
    {'name': 'Rahim BD', 'id': '10000006'},
  ];

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void addAdmin() {
    showModalBottomSheet(
      context: context,
      backgroundColor: card,
      builder: (sheetContext) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'Select Member',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              if (availableMembers.isEmpty)
                const Text(
                  'No more members available',
                  style: TextStyle(color: Colors.white70),
                ),
              ...availableMembers.map((member) {
                return ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: purple,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(
                    member['name']!,
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    'ID: ${member['id']}',
                    style: const TextStyle(color: Colors.white60),
                  ),
                  trailing: const Icon(
                    Icons.add_circle,
                    color: lightPurple,
                  ),
                  onTap: () {
                    setState(() {
                      admins.add(Map<String, String>.from(member));
                      availableMembers.remove(member);
                    });
                    Navigator.pop(sheetContext);
                    showMessage('${member['name']} added as Admin (Demo)');
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void removeAdmin(int index) {
    final admin = admins[index];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: card,
          title: const Text(
            'Remove Admin?',
            style: TextStyle(color: Colors.white),
          ),
          content: Text(
            'Remove ${admin['name']} from Admin?',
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
                  availableMembers.add(
                    Map<String, String>.from(admin),
                  );
                  admins.removeAt(index);
                });
                Navigator.pop(dialogContext);
                showMessage('Admin removed (Demo)');
              },
              child: const Text(
                'Remove',
                style: TextStyle(color: lightPurple),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        foregroundColor: Colors.white,
        title: const Text('Room Admin Management'),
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
                Icon(
                  Icons.admin_panel_settings,
                  color: Colors.white,
                  size: 42,
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Admin Management',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Manage your room administrators',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Room Admins',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '${admins.length} Admins',
                  style: const TextStyle(color: lightPurple),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: admins.length,
              itemBuilder: (context, index) {
                final admin = admins[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: purple,
                        child: Icon(
                          Icons.person,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              admin['name']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'ID: ${admin['id']}',
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Room Admin',
                              style: TextStyle(
                                color: lightPurple,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => removeAdmin(index),
                        icon: const Icon(
                          Icons.person_remove,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: addAdmin,
                icon: const Icon(Icons.person_add),
                label: const Text('Add New Admin'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: purple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
