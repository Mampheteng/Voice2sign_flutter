import 'package:flutter/material.dart';
import 'safety_detection.dart'; // Import so we can navigate to it

class SafetyOnboardingScreen extends StatelessWidget {
  const SafetyOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color darkBg = Color(0xFF0D1B1E);
    const Color accentCyan = Color(0xFF0093AF);

    return Scaffold(
      backgroundColor: darkBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Back Button
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const Spacer(),
              // Top Icon/Graphic Area
              Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.03),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(Icons.shield_outlined, color: accentCyan.withOpacity(0.2), size: 120),
                      const Icon(Icons.warning_amber_rounded, color: accentCyan, size: 60),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Stay Safe Anywhere',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'Emergency alerts and danger detection for deaf users.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 16),
              ),
              const SizedBox(height: 40),
              // Page Indicator (Dots)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(radius: 4, backgroundColor: accentCyan.withOpacity(0.3)),
                  const SizedBox(width: 8),
                  Container(width: 20, height: 8, decoration: BoxDecoration(color: accentCyan, borderRadius: BorderRadius.circular(4))),
                ],
              ),
              const Spacer(),
              // Get Started Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const SafetyDetectionScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentCyan,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Get Started', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'By continuing, you agree to our Terms of Service.',
                style: TextStyle(color: Colors.white24, fontSize: 10),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}