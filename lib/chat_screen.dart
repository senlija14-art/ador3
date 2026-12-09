
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  final String userName;

  const ChatScreen({
    super.key,
    this.userName = 'Riya Khan',
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  static const Color bg = Color(0xFF160B2B);
  static const Color card = Color(0xFF2B1944);
  static const Color purple = Color(0xFF8B35FF);
  static const Color lightPurple = Color(0xFFC77DFF);

  final TextEditingController messageController =
      TextEditingController();

  final List<Map<String, dynamic>> messages = [
    {'text': 'হ্যালো! কেমন আছো?', 'me': false},
    {'text': 'আমি ভালো আছি 😊', 'me': true},
  ];

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  void sendMessage() {
    final message = messageController.text.trim();
    if (message.isEmpty) return;

    setState(() {
      messages.add({'text': message, 'me': true});
      messageController.clear();
    });
  }

  void showNotice(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: const Color(0xFF211238),
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: purple,
              child: Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.userName,
                  style: const TextStyle(fontSize: 16),
                ),
                const Text(
                  'Online',
                  style: TextStyle(
                    fontSize: 11,
                    color: lightPurple,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showNotice('Video call পরে যুক্ত হবে।'),
            icon: const Icon(Icons.videocam_outlined),
          ),
          IconButton(
            onPressed: () => showNotice('Voice call পরে যুক্ত হবে।'),
            icon: const Icon(Icons.call_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final isMe = message['me'] as bool;

                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: isMe ? purple : card,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      message['text'].toString(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 6,
              vertical: 8,
            ),
            color: const Color(0xFF211238),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    showNotice('Emoji অপশন পরে যুক্ত হবে।');
                  },
                  icon: const Icon(Icons.emoji_emotions_outlined),
                  color: lightPurple,
                ),
                Expanded(
                  child: TextField(
                    controller: messageController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'মেসেজ লিখুন...',
                      hintStyle: const TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: card,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 15),
                    ),
                    onSubmitted: (_) => sendMessage(),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    showNotice('Voice Message পরে যুক্ত হবে।');
                  },
                  icon: const Icon(Icons.mic_none),
                  color: lightPurple,
                ),
                IconButton(
                  onPressed: () {
                    showNotice('Gift অপশন পরে যুক্ত হবে।');
                  },
                  icon: const Icon(Icons.card_giftcard),
                  color: lightPurple,
                ),
                IconButton(
                  onPressed: sendMessage,
                  icon: const Icon(Icons.send),
                  color: purple,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
