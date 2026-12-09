
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const Color bg = Color(0xFF160B2B);
  static const Color card = Color(0xFF2B1944);
  static const Color purple = Color(0xFF8B35FF);
  static const Color lightPurple = Color(0xFFC77DFF);

  final TextEditingController searchController =
      TextEditingController();

  final List<Map<String, dynamic>> users = [
    {'name': 'Riya Khan', 'id': 'ADOR10021', 'level': 18},
    {'name': 'Mim Akter', 'id': 'ADOR10022', 'level': 25},
    {'name': 'Sakib Hasan', 'id': 'ADOR10023', 'level': 12},
    {'name': 'Tania Islam', 'id': 'ADOR10024', 'level': 30},
    {'name': 'Rahim BD', 'id': 'ADOR10025', 'level': 15},
  ];

  String searchText = '';
  final Set<String> followedUsers = {};

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredUsers = users.where((user) {
      final name = user['name'].toString().toLowerCase();
      final id = user['id'].toString().toLowerCase();
      final query = searchText.toLowerCase();

      return name.contains(query) || id.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text(
          'Search Friends',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Name অথবা User ID লিখুন...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(
                  Icons.search,
                  color: lightPurple,
                ),
                filled: true,
                fillColor: card,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Suggested Users',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filteredUsers.isEmpty
                ? const Center(
                    child: Text(
                      'কোনো ইউজার পাওয়া যায়নি',
                      style: TextStyle(color: Colors.white60),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: filteredUsers.length,
                    itemBuilder: (context, index) {
                      final user = filteredUsers[index];
                      final name = user['name'].toString();
                      final isFollowing = followedUsers.contains(name);

                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: card,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: const CircleAvatar(
                            radius: 27,
                            backgroundColor: purple,
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          title: Text(
                            name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            'ID: ${user['id']}  •  Level ${user['level']}',
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 12,
                            ),
                          ),
                          trailing: SizedBox(
                            width: 90,
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  if (isFollowing) {
                                    followedUsers.remove(name);
                                  } else {
                                    followedUsers.add(name);
                                  }
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isFollowing
                                    ? card
                                    : purple,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                              ),
                              child: Text(
                                isFollowing ? 'Following' : 'Follow',
                                style: const TextStyle(fontSize: 11),
                              ),
                            ),
                          ),
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                backgroundColor: card,
                                title: Text(
                                  name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                                content: Text(
                                  'User ID: ${user['id']}\nLevel: ${user['level']}',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context),
                                    child: const Text(
                                      'Close',
                                      style: TextStyle(
                                        color: lightPurple,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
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
