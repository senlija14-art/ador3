
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'wallet_screen.dart';
import 'settings_screen.dart';
import 'edit_profile_screen.dart';
import 'gifts_screen.dart';
import 'vip_screen.dart';
import 'ranking_screen.dart';
import 'support_screen.dart';
import 'followers_screen.dart';
import 'my_rooms_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const Color purple = Color(0xFF8B35FF);
  static const Color lightPurple = Color(0xFFC77DFF);
  static const Color cardPurple = Color(0xFF2B1944);
  static const Color darkPurple = Color(0xFF160B2B);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = 'Ador3 User';
  String userBio = '';
  String userGender = 'Not selected';
  String? profileImagePath;

  Future<void> changeProfilePicture() async {
    try {
      final XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null && mounted) {
        setState(() {
          profileImagePath = image.path;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ছবি নির্বাচন করা যায়নি। আবার চেষ্টা করো।'),
        ),
      );
    }
  }

  Future<void> openEditProfile() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const EditProfileScreen(),
      ),
    );

    if (result != null && mounted) {
      setState(() {
        userName = result['name'] ?? userName;
        userBio = result['bio'] ?? userBio;
        userGender = result['gender'] ?? userGender;

        if (result['imagePath'] != null) {
          profileImagePath = result['imagePath'];
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully'),
        ),
      );
    }
  }

  void openPage(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => page,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProfileScreen.darkPurple,
      appBar: AppBar(
        backgroundColor: ProfileScreen.darkPurple,
        title: const Text(
          'My Profile',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {
              openPage(context, const SettingsScreen());
            },
            icon: const Icon(
              Icons.settings_outlined,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 15),

            GestureDetector(
              onTap: changeProfilePicture,
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: ProfileScreen.purple,
                    backgroundImage: profileImagePath != null
                        ? FileImage(File(profileImagePath!))
                        : null,
                    child: profileImagePath == null
                        ? const Icon(
                            Icons.person,
                            size: 65,
                            color: Colors.white,
                          )
                        : null,
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: ProfileScreen.lightPurple,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Tap photo to change',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              userName,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 6),

            const Text(
              'ID: 10000001',
              style: TextStyle(color: Colors.white60),
            ),

            if (userBio.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                userBio,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],

            if (userGender != 'Not selected') ...[
              const SizedBox(height: 6),
              Text(
                userGender,
                style: const TextStyle(
                  color: ProfileScreen.lightPurple,
                  fontSize: 13,
                ),
              ),
            ],

            const SizedBox(height: 25),

            Row(
              children: [
                _stat(context, '0', 'Followers'),
                _stat(context, '0', 'Following'),
                _stat(context, '1', 'Level'),
              ],
            ),

            const SizedBox(height: 25),

            InkWell(
              onTap: () {
                openPage(context, const WalletScreen());
              },
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      ProfileScreen.purple,
                      Color(0xFF5120A0),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.monetization_on,
                      color: Colors.amber,
                      size: 35,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'My Coins\n0',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            _option(
              Icons.meeting_room,
              'My Rooms',
              () => openPage(context, const MyRoomsScreen()),
            ),
            _option(
              Icons.edit,
              'Edit Profile',
              openEditProfile,
            ),
            _option(
              Icons.account_balance_wallet,
              'My Wallet',
              () => openPage(context, const WalletScreen()),
            ),
            _option(
              Icons.card_giftcard,
              'My Gifts',
              () => openPage(context, const GiftsScreen()),
            ),
            _option(
              Icons.workspace_premium,
              'VIP Center',
              () => openPage(context, const VipScreen()),
            ),
            _option(
              Icons.emoji_events,
              'Level & Ranking',
              () => openPage(context, const RankingScreen()),
            ),
            _option(
              Icons.settings,
              'Settings',
              () => openPage(context, const SettingsScreen()),
            ),
            _option(
              Icons.help_outline,
              'Help & Support',
              () => openPage(context, const SupportScreen()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(
    BuildContext context,
    String value,
    String label,
  ) {
    return Expanded(
      child: InkWell(
        onTap: label == 'Level'
            ? null
            : () => openPage(
                  context,
                  const FollowersScreen(),
                ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: ProfileScreen.lightPurple,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white60,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _option(
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: ProfileScreen.cardPurple,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: ProfileScreen.lightPurple,
        ),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: Colors.white54,
        ),
        onTap: onTap,
      ),
    );
  }
}
