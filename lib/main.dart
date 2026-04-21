// main.dart
import 'package:flutter/material.dart';
import 'core/app_theme.dart'; // Import your theme file
import 'onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Voice2Sign',
      theme: voice2SignTheme, // <--- Apply the theme here
      home: const OnboardingScreen(), // Replace with your first screen
    );
  }
}