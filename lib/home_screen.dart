import 'package:flutter/material.dart';
// Core Feature Imports
import 'speech_to_sign.dart';
import 'sign_to_voice.dart';
import 'emergency_screen.dart';
import 'meeting_recorder.dart';
import 'settings_screen.dart';
import 'safety_onboarding.dart';
import 'learning_hub.dart'; // Added for the Learn button
// import 'learning_progress.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryCyan = Color(0xFF0093AF);
    const Color darkBg = Color(0xFF0D1B1E);
    const Color cardBg = Color(0xFF132A2E);

    return Scaffold(
      backgroundColor: darkBg,
      // Restore your Bottom Bar with the floating notch
      bottomNavigationBar: _buildBottomNavBar(context, primaryCyan),
      floatingActionButton: FloatingActionButton(
        onPressed: () {}, 
        backgroundColor: primaryCyan,
        shape: const CircleBorder(),
        child: const Icon(Icons.group_add, color: Colors.white, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 24),
              _buildWelcomeCard(primaryCyan),
              const SizedBox(height: 32),
              _buildSectionHeader('Quick Translation', showViewAll: true),
              const SizedBox(height: 16),
              _buildGridActions(context, primaryCyan, cardBg),
              const SizedBox(height: 32),
              _buildSectionHeader('Recent Activity', showViewAll: false),
              const SizedBox(height: 16),
              _buildActivityItem(
                icon: Icons.description,
                title: "Doctor's Appointment",
                subtitle: "Meeting Transcript • 2h ago",
              ),
              const SizedBox(height: 12),
              _buildActivityItem(
                icon: Icons.receipt_long,
                title: "Grocery Checkout",
                subtitle: "Speech to Sign • 5h ago",
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Header ---
  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Color(0xFF132A2E),
              child: Icon(Icons.waves, color: Color(0xFF0093AF), size: 20),
            ),
            SizedBox(width: 12),
            Text(
              'Voice2Sign',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.settings_outlined, color: Colors.white70),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SettingsScreen()),
          ),
        ),
      ],
    );
  }

  // --- Welcome Card ---
  Widget _buildWelcomeCard(Color primary) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primary, const Color(0xFF005F73)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Ready to assist', style: TextStyle(color: Colors.white70, fontSize: 14)),
              Icon(Icons.graphic_eq, color: Colors.white54),
            ],
          ),
          SizedBox(height: 8),
          Text(
            'Good morning, Alex',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          SizedBox(height: 16),
          Chip(
            label: Text('Connected: Mic & Camera', style: TextStyle(fontSize: 12, color: Colors.white)),
            backgroundColor: Colors.white24,
            side: BorderSide.none,
          )
        ],
      ),
    );
  }

  // --- Grid Navigation ---
  Widget _buildGridActions(BuildContext context, Color primary, Color cardBg) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.1,
      children: [
        _navWrapper(context, const SpeechToSignScreen(), 'Speech to Sign', Icons.mic, primary, cardBg),
        _navWrapper(context, const SignToVoiceScreen(), 'Sign to Voice', Icons.videocam, primary, cardBg),
        _navWrapper(context, const MeetingRecorderScreen(), 'Meeting Recorder', Icons.person_add_alt_1, primary, cardBg),
        _navWrapper(context, const EmergencyScreen(), 'Emergency', Icons.emergency, primary, const Color(0xFF2C1616), isEmergency: true),
        _buildActionCard('Remote Connect', Icons.location_on, primary, cardBg),
        // FIXED: Now navigates to Learning Hub
        _navWrapper(context, const LearningHubScreen(), 'Learn Sign', Icons.school, primary, cardBg),
      ],
    );
  }

  Widget _navWrapper(BuildContext context, Widget screen, String title, IconData icon, Color primary, Color bg, {bool isEmergency = false}) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
      child: _buildActionCard(title, icon, primary, bg, isEmergency: isEmergency),
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color primary, Color bg, {bool isEmergency = false}) {
    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isEmergency ? Colors.redAccent : primary, size: 32),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {required bool showViewAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        if (showViewAll)
          const Text('View All', style: TextStyle(color: Color(0xFF0093AF), fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildActivityItem({required IconData icon, required String title, required String subtitle}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF132A2E), borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF0093AF)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white24),
        ],
      ),
    );
  }

  // --- Original Bottom Navigation Bar ---
  Widget _buildBottomNavBar(BuildContext context, Color primary) {
    return BottomAppBar(
      color: const Color(0xFF0B1B1E),
      shape: const CircularNotchedRectangle(),
      notchMargin: 10,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _navItem(Icons.home_filled, "Home", primary, isSelected: true, onTap: () {}),
            // FIXED: Navigates to Safety Onboarding
            _navItem(Icons.shield_outlined, "Safety", primary, onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SafetyOnboardingScreen()));
            }),
            const SizedBox(width: 40), 
            // FIXED: Navigates to Learning Hub
            _navItem(Icons.school_outlined, "Learn", primary, onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const LearningHubScreen()));
            }),
            _navItem(Icons.person_outline, "Profile", primary, onTap: () {}),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, Color primary, {bool isSelected = false, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? primary : Colors.white38, size: 24),
          Text(label, style: TextStyle(color: isSelected ? primary : Colors.white38, fontSize: 10)),
        ],
      ),
    );
  }
}