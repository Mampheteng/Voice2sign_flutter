import 'package:flutter/material.dart';
 // Importing dart:ui to use ImageFilter

class LearningHubScreen extends StatelessWidget {
  const LearningHubScreen({super.key});

  // UI Colors from design
  static const Color darkBg = Color(0xFF0D1B1E);
  static const Color cardBg = Color(0xFF132A2E);
  static const Color primaryCyan = Color(0xFF00B4D8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.white70),
        title: const Text('Learning Hub', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Color(0xFF1A3A3A),
              child: Icon(Icons.person_outline, size: 18, color: primaryCyan),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOverallProgress(),
            const SizedBox(height: 32),
            const Text(
              'Your Learning Path',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Continue where you left off',
              style: TextStyle(color: Colors.white54, fontSize: 12),
            ),
            const SizedBox(height: 20),
            
            // Course List
            _buildCourseCard(
              title: 'Family Signs',
              subtitle: 'Mother, father, siblings, and relatives.',
              lessons: '3/10 Lessons',
              progress: 0.3,
              imagePath: 'assets/images/family_signs.png', // Update with your asset path
              isLocked: false,
            ),
            _buildCourseCard(
              title: 'Communication',
              subtitle: 'Greetings, basic phrases, and questions.',
              lessons: '8/15 Lessons',
              progress: 0.5,
              imagePath: 'assets/images/communication.png',
              isLocked: false,
            ),
            _buildCourseCard(
              title: 'Everyday',
              subtitle: 'Food, weather, time, and common objects.',
              lessons: '0/20 Lessons',
              progress: 0.0,
              imagePath: 'assets/images/everyday.png',
              isLocked: true,
            ),
            _buildCourseCard(
              title: 'Emergency',
              subtitle: 'Medical help, safety, and urgent alerts.',
              lessons: '0/5 Lessons',
              progress: 0.0,
              imagePath: 'assets/images/emergency_signs.png',
              isLocked: true,
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildOverallProgress() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('OVERALL PROGRESS', style: TextStyle(color: Colors.white38, fontSize: 10, letterSpacing: 1.2)),
                  SizedBox(height: 4),
                  Text('Level 4', style: TextStyle(color: primaryCyan, fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
              const Text('12/40 lessons\ncompleted', textAlign: TextAlign.right, style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: const LinearProgressIndicator(
              value: 0.3,
              minHeight: 8,
              backgroundColor: Colors.white10,
              color: primaryCyan,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard({
    required String title,
    required String subtitle,
    required String lessons,
    required double progress,
    required String imagePath,
    required bool isLocked,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        // Ensures image corners are rounded
      ),
      child: Column(
        children: [
          // Image Header
          Container(
            height: 140,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white10,
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
                colorFilter: isLocked ? ColorFilter.mode(Colors.black.withOpacity(0.6), BlendMode.darken) : null,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Progress', style: TextStyle(color: primaryCyan, fontSize: 12)),
                    Text(lessons, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: Colors.white10,
                    color: primaryCyan,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: isLocked ? null : () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isLocked ? Colors.white10 : primaryCyan,
                      disabledBackgroundColor: Colors.white10,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isLocked ? 'Locked' : 'Continue',
                          style: TextStyle(color: isLocked ? Colors.white24 : Colors.white, fontWeight: FontWeight.bold),
                        ),
                        if (isLocked) const SizedBox(width: 8),
                        if (isLocked) const Icon(Icons.lock_outline, size: 16, color: Colors.white24),
                        if (!isLocked) const Icon(Icons.play_arrow_rounded, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFF0B1B1E),
      selectedItemColor: primaryCyan,
      unselectedItemColor: Colors.white38,
      type: BottomNavigationBarType.fixed,
      currentIndex: 0,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.school), label: 'LEARN'),
        BottomNavigationBarItem(icon: Icon(Icons.gesture), label: 'PRACTICE'),
        BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'DICTIONARY'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'PROFILE'),
      ],
    );
  }
}