
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Ador3TestApp());
}

class Ador3TestApp extends StatelessWidget {
  const Ador3TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ador3 Test',
      home: Scaffold(
        backgroundColor: const Color(0xFF160B2B),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(
                Icons.mic,
                size: 90,
                color: Color(0xFFC77DFF),
              ),
              SizedBox(height: 20),
              Text(
                'Ador3',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'App Running Successfully',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
