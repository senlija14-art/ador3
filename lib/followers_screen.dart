
import 'package:flutter/material.dart';

class FollowersScreen extends StatelessWidget {
  const FollowersScreen({super.key});

  static const Color bg = Color(0xFF160B2B);
  static const Color card = Color(0xFF2B1944);
  static const Color purple = Color(0xFFC77DFF);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: bg,
        appBar: AppBar(
          backgroundColor: bg,
          title: const Text(
            'Friends',
            style: TextStyle(color: Colors.white),
          ),
          bottom: const TabBar(
            indicatorColor: purple,
            labelColor: purple,
            unselectedLabelColor: Colors.white60,
            tabs: [
              Tab(text: 'Followers'),
              Tab(text: 'Following'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _EmptyList(title: 'No followers yet'),
            _EmptyList(title: 'Not following anyone yet'),
          ],
        ),
      ),
    );
  }
}

class _EmptyList extends StatelessWidget {
  final String title;

  const _EmptyList({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.people_outline,
            color: Color(0xFFC77DFF),
            size: 65,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
