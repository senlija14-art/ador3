
import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Ador3App());
}

class Ador3App extends StatelessWidget {
  const Ador3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ador3',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF8B35FF),
        scaffoldBackgroundColor: const Color(0xFF160B2B),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
