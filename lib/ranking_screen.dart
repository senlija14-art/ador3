import 'package:flutter/material.dart';

class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  static const bg = Color(0xFF160B2B);
  static const purple = Color(0xFF8B35FF);
  static const card = Color(0xFF2B1944);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('Level & Ranking'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [purple, Color(0xFF5120A0)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(Icons.emoji_events,
                      color: Colors.amber, size: 55),
                  SizedBox(height: 10),
                  Text('My Level',
                      style: TextStyle(color: Colors.white70)),
                  Text('1',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      )),
                  Text('0 / 100 XP',
                      style: TextStyle(color: Colors.white)),
                  SizedBox(height: 15),
                  LinearProgressIndicator(
                    value: 0,
                    backgroundColor: Colors.white30,
                    color: Colors.amber,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _rankingCard(
              Icons.mic,
              'Host Ranking',
              'Top voice room hosts',
            ),
            _rankingCard(
              Icons.card_giftcard,
              'Gift Ranking',
              'Top gift receivers',
            ),
            _rankingCard(
              Icons.monetization_on,
              'Wealth Ranking',
              'Top coin spenders',
            ),
            _rankingCard(
              Icons.star,
              'Popular Ranking',
              'Most popular users',
            ),
            const SizedBox(height: 20),
            const Text(
              'Ranking data will appear here.',
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rankingCard(
      IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: Color(0xFFC77DFF), size: 30),
        title: Text(title,
            style: const TextStyle(color: Colors.white)),
        subtitle: Text(subtitle,
            style: const TextStyle(color: Colors.white54)),
        trailing: const Icon(Icons.arrow_forward_ios,
            color: Colors.white54, size: 16),
      ),
    );
  }
}
