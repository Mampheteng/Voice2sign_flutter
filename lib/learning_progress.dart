import 'package:flutter/material.dart';

class LearningProcessScreen extends StatelessWidget {
  const LearningProcessScreen({super.key});

  // UI Colors from your specific design
  static const Color darkBg = Color(0xFF0D1B1E);
  static const Color cardBg = Color(0xFF132A2E);
  static const Color primaryCyan = Color(0xFF00B4D8);
  static const Color accentOrange = Color(0xFFFB8500);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Learning Hub', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: primaryCyan),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Stats Row: Signs Learned & Daily Streak
            Row(
              children: [
                _buildStatBox('Signs Learned', '24', '+4%', Icons.menu_book, primaryCyan),
                const SizedBox(width: 16),
                _buildStatBox('Daily Streak', '5 Days', 'New!', Icons.local_fire_department, accentOrange),
              ],
            ),
            const SizedBox(height: 32),

            // Achievements Section Header
            _buildSectionHeader('Your Achievements', true),
            const SizedBox(height: 16),

            // 2x2 Achievements Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildAchievementCard('First Sign Learned', Icons.emoji_events, Colors.amber),
                _buildAchievementCard('Comm. Master', Icons.chat_bubble_outline, primaryCyan),
                _buildAchievementCard('Daily Learner', Icons.calendar_today, Colors.green),
                _buildAchievementCard('Quiz Whiz', Icons.lock_outline, Colors.white10, isLocked: true),
              ],
            ),
            const SizedBox(height: 32),

            // Detailed Progress Section
            _buildSectionHeader('Detailed Progress', false),
            const SizedBox(height: 16),
            _buildProgressItem('Alphabet Basics', 0.85, '22 OF 26 LETTERS'),
            _buildProgressItem('Common Greetings', 0.40, '4 OF 10 PHRASES'),
            _buildProgressItem('Emergency Signs', 0.12, '2 OF 15 SIGNS'),
            
            const SizedBox(height: 100), // Bottom padding for FAB
          ],
        ),
      ),
      
      // Matching your Bottom Nav with the + Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: primaryCyan,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // Helper: Top Stat Cards
  Widget _buildStatBox(String label, String value, String badge, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: color, size: 24),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                  child: Text(badge, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
                )
              ],
            ),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: Colors.white38, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // Helper: Achievement Square Cards
  Widget _buildAchievementCard(String title, IconData icon, Color color, {bool isLocked = false}) {
    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        image: isLocked ? const DecorationImage(
          image: AssetImage('assets/images/lock_bg.png'), // Add a subtle pattern if you have one
          opacity: 0.1,
          fit: BoxFit.cover,
        ) : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(color: isLocked ? Colors.white24 : Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  // Helper: Detailed Progress Rows
  Widget _buildProgressItem(String title, double progress, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text('${(progress * 100).toInt()}%', style: const TextStyle(color: primaryCyan, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.white10,
              color: primaryCyan,
            ),
          ),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(color: Colors.white38, fontSize: 10, letterSpacing: 1.1)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool showViewAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        if (showViewAll)
          const Text('View All', style: TextStyle(color: primaryCyan, fontSize: 13)),
      ],
    );
  }

  Widget _buildBottomNav() {
    return BottomAppBar(
      color: const Color(0xFF0B1B1E),
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.menu_book, 'LEARN', false),
          _navItem(Icons.bar_chart, 'PROGRESS', true),
          const SizedBox(width: 48), // Space for FAB
          _navItem(Icons.school, 'PRACTICE', false),
          _navItem(Icons.person_outline, 'PROFILE', false),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isSelected ? primaryCyan : Colors.white38, size: 22),
        Text(label, style: TextStyle(color: isSelected ? primaryCyan : Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
      ],
    );
  }
}