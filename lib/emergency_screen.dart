import 'package:flutter/material.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Colors matching your design
    const Color darkBg = Color(0xFF0D1B1E);
    const Color cardBg = Color(0xFF132A2E);
    const Color accentCyan = Color(0xFF0093AF);
    const Color sosRed = Color(0xFFE63946);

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
          'Emergency Help Center',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Text(
                'EMERGENCY SOS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w900, // Changed from .black to .w900
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Tap and hold to alert authorities and contacts',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 60),
              
              // --- SOS BUTTON ---
              GestureDetector(
                onLongPress: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Emergency Alert Sent!")),
                  );
                },
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    color: sosRed,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: sosRed.withOpacity(0.4),
                        blurRadius: 40,
                        spreadRadius: 10,
                      )
                    ],
                  ),
                  child: Column( // Removed 'const' from here
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [ // Put 'const' here instead
                      Icon(Icons.emergency, color: Colors.white, size: 80),
                      SizedBox(height: 10),
                      Text(
                        'SOS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.w900, // Fixed: Use w900 for SOS text
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 80),
              
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Quick Actions',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
              
              _buildQuickAction(
                icon: Icons.contact_phone,
                title: 'Call Emergency Contact',
                subtitle: 'Notifies: Mom, Dad (Deaf-friendly call)',
                cardBg: cardBg,
                iconColor: accentCyan,
              ),
              _buildQuickAction(
                icon: Icons.chat_bubble,
                title: 'Send Distress Message',
                subtitle: 'Broadcasts SMS with your status',
                cardBg: cardBg,
                iconColor: accentCyan,
              ),
              _buildQuickAction(
                icon: Icons.location_on,
                title: 'Share Live Location',
                subtitle: 'Send real-time GPS tracking',
                cardBg: cardBg,
                iconColor: accentCyan,
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0B1B1E),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: accentCyan,
        unselectedItemColor: Colors.white38,
        currentIndex: 2,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.translate), label: 'Translate'),
          BottomNavigationBarItem(icon: Icon(Icons.error_outline), label: 'Emergency'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color cardBg,
    required Color iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white24),
        ],
      ),
    );
  }
}