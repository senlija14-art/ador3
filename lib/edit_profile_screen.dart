
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final nameController =
      TextEditingController(text: 'Ador3 User');
  final bioController = TextEditingController();

  final ImagePicker picker = ImagePicker();

  String? profileImagePath;
  String selectedGender = 'Not selected';
  bool imageChanged = false;
  bool isLoading = true;

  static const purple = Color(0xFF8B35FF);
  static const cardPurple = Color(0xFF2B1944);
  static const lightPurple = Color(0xFFC77DFF);

  @override
  void initState() {
    super.initState();
    loadSavedProfile();
  }

  Future<void> loadSavedProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final savedName =
          prefs.getString('profile_name') ?? 'Ador3 User';
      final savedBio = prefs.getString('profile_bio') ?? '';
      final savedGender =
          prefs.getString('profile_gender') ?? 'Not selected';
      final savedImage = prefs.getString('profile_image');

      if (!mounted) return;

      setState(() {
        nameController.text = savedName;
        bioController.text = savedBio;
        selectedGender = savedGender;

        if (savedImage != null &&
            File(savedImage).existsSync()) {
          profileImagePath = savedImage;
        }

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> changeProfilePhoto() async {
    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null && mounted) {
        setState(() {
          profileImagePath = image.path;
          imageChanged = true;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ছবি নির্বাচন করা যায়নি'),
        ),
      );
    }
  }

  void saveProfile() {
    final name = nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your name'),
        ),
      );
      return;
    }

    Navigator.pop(context, {
      'name': name,
      'bio': bioController.text.trim(),
      'gender': selectedGender,
      'imagePath':
          imageChanged ? profileImagePath : null,
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF160B2B),

      appBar: AppBar(
        backgroundColor: const Color(0xFF160B2B),
        foregroundColor: Colors.white,
        title: const Text('Edit Profile'),
        actions: [
          TextButton(
            onPressed: isLoading ? null : saveProfile,
            child: const Text(
              'Save',
              style: TextStyle(
                color: lightPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: lightPurple,
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Center(
                  child: GestureDetector(
                    onTap: changeProfilePhoto,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 55,
                          backgroundColor: purple,
                          backgroundImage:
                              profileImagePath != null &&
                                      File(profileImagePath!)
                                          .existsSync()
                                  ? FileImage(
                                      File(profileImagePath!),
                                    )
                                  : null,
                          child: profileImagePath == null ||
                                  !File(profileImagePath!)
                                      .existsSync()
                              ? const Icon(
                                  Icons.person,
                                  size: 65,
                                  color: Colors.white,
                                )
                              : null,
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: lightPurple,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Center(
                  child: GestureDetector(
                    onTap: changeProfilePhoto,
                    child: const Text(
                      'Change Profile Photo',
                      style: TextStyle(
                        color: lightPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                _label('Display Name'),
                _field(nameController, 'Enter your name'),

                const SizedBox(height: 20),

                _label('Bio'),
                _field(
                  bioController,
                  'Write something about yourself',
                  maxLines: 3,
                ),

                const SizedBox(height: 20),

                _label('User ID'),
                _info('10000001'),

                const SizedBox(height: 20),

                _label('Country'),
                _info('Bangladesh'),

                const SizedBox(height: 20),

                _label('Gender'),
                DropdownButtonFormField<String>(
                  value: selectedGender,
                  dropdownColor: cardPurple,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: cardPurple,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Not selected',
                      child: Text('Not selected'),
                    ),
                    DropdownMenuItem(
                      value: 'Male',
                      child: Text('Male'),
                    ),
                    DropdownMenuItem(
                      value: 'Female',
                      child: Text('Female'),
                    ),
                    DropdownMenuItem(
                      value: 'Other',
                      child: Text('Other'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedGender = value;
                      });
                    }
                  },
                ),
              ],
            ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String hint, {
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: cardPurple,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _info(String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardPurple,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        value,
        style: const TextStyle(color: Colors.white70),
      ),
    );
  }
}
