import 'package:flutter/material.dart';

class SpeechToSignScreen extends StatelessWidget {
  const SpeechToSignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryCyan = Color(0xFF0093AF);
    const Color darkBg = Color(0xFF0D1B1E);
    const Color cardBg = Color(0xFF142629);

    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Speech to Sign', 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {}, 
            icon: const Icon(Icons.settings, color: Colors.white)
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            // 1. Avatar Display
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(24),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=600'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: primaryCyan.withOpacity(0.8),
                      child: const Icon(Icons.play_arrow, color: Colors.white, size: 40),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: primaryCyan, 
                        borderRadius: BorderRadius.circular(8)
                      ),
                      child: const Text(
                        'LIVE AVATAR', 
                        style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // 2. Transcription Section
            const Text(
              'LIVE TRANSCRIPTION', 
              style: TextStyle(color: Colors.white38, fontSize: 12, letterSpacing: 1.2)
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(24),
              width: double.infinity,
              decoration: BoxDecoration(
                color: cardBg, 
                borderRadius: BorderRadius.circular(24)
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '"Hello! How can I assist you with your communication needs today?"',
                    style: TextStyle(
                      color: Colors.white, 
                      fontSize: 22, 
                      fontWeight: FontWeight.bold, 
                      height: 1.4
                    ),
                  ),
                  SizedBox(height: 20),
                  LinearProgressIndicator(
                    value: 0.4, 
                    backgroundColor: Colors.white10, 
                    color: primaryCyan, 
                    minHeight: 4
                  ),
                ],
              ),
            ),
            
            const Spacer(),

            // 3. Noise Filtering (Matching your screen request)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.waves, color: primaryCyan, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Noise Filtering', 
                      style: TextStyle(color: Colors.white.withOpacity(0.7))
                    ),
                  ],
                ),
                const Text(
                  'Active (85%)', 
                  style: TextStyle(color: primaryCyan, fontWeight: FontWeight.bold)
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 4. Bottom Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSmallAction(Icons.history, "HISTORY"),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: primaryCyan, 
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: primaryCyan, blurRadius: 15, spreadRadius: 1)
                    ]
                  ),
                  child: const Icon(Icons.mic, color: Colors.white, size: 32),
                ),
                _buildSmallAction(Icons.person_outline, "PROFILE"),
              ],
            ),
            const SizedBox(height: 30),

            // 5. Start Recording Button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.circle, color: Colors.white, size: 12),
                label: const Text(
                  'Start Recording', 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryCyan,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallAction(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.white38, size: 28),
        const SizedBox(height: 4),
        Text(
          label, 
          style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)
        ),
      ],
    );
  }
}