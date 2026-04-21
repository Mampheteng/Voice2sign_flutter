import 'package:flutter/material.dart';

// lib/core/app_theme.dart
final voice2SignTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF0B1B1E), // Deep dark teal
  primaryColor: const Color(0xFF0093AF), // Your Cyan
  fontFamily: 'Poppins', 
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF0093AF),
    surface: Color(0xFF132A2E), // Slightly lighter for cards
    secondary: Color(0xFF00E5FF), // Glow color
  ),
);