import 'package:flutter/material.dart';

class SignLessonScreen extends StatelessWidget {
  const SignLessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color accentCyan = Color(0xFF00B4D8);

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B1E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Lesson: "Mother"', style: TextStyle(fontSize: 16)),
      ),
      body: Column(
        children: [
          // Simulated 3D Video Player
          Container(
            height: 280,
            width: double.infinity,
            margin: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: accentCyan.withOpacity(0.2)),
            ),
            child: const Center(
              child: Icon(Icons.play_circle_fill, color: accentCyan, size: 64),
            ),
          ),
          
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
              decoration: const BoxDecoration(
                color: Color(0xFF132A2E),
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('How to sign', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  _stepItem(1, 'Open your dominant palm with all fingers spread out.'),
                  _stepItem(2, 'Gently tap the tip of your thumb against your chin twice.'),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentCyan,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () {
                        // This would open the camera practice mode
                      },
                      child: const Text('Practice with Camera', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _stepItem(int number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 12, backgroundColor: const Color(0xFF00B4D8), child: Text('$number', style: const TextStyle(fontSize: 12, color: Colors.white))),
          const SizedBox(width: 15),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.5))),
        ],
      ),
    );
  }
}