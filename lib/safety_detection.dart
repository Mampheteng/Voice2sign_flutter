import 'package:flutter/material.dart';

class SafetyDetectionScreen extends StatelessWidget {
  const SafetyDetectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color dangerRed = Color(0xFFF14D4D);
    const Color darkBg = Color(0xFF131A22);
    const Color cyanAccent = Color(0xFF00B4D8);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. BACKGROUND: Camera Simulation
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1449824913935-59a10b8d2000?q=80&w=1000', 
              fit: BoxFit.cover,
            ),
          ),

          // 2. RADAR OVERLAY (Central Rings)
          Center(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: cyanAccent.withOpacity(0.3), width: 1),
              ),
              child: Center(
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: cyanAccent.withOpacity(0.5), width: 1.5),
                  ),
                ),
              ),
            ),
          ),

          // 3. TOP CHIP: Environmental Scanning
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: cyanAccent.withOpacity(0.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.circle, color: cyanAccent, size: 8),
                    const SizedBox(width: 8),
                    const Text(
                      'ENVIRONMENTAL SCANNING ACTIVE',
                      style: TextStyle(color: cyanAccent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 4. FLOATING BUTTONS (Vibrate, Flash, Audio)
          Positioned(
            bottom: 240,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildModeIcon(Icons.vibration, "VIBRATE", false),
                const SizedBox(width: 20),
                _buildModeIcon(Icons.flashlight_on, "FLASH", true, color: cyanAccent),
                const SizedBox(width: 20),
                _buildModeIcon(Icons.notifications_none, "AUDIO", false),
              ],
            ),
          ),

          // 5. BOTTOM DANGER PANEL
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Danger Banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  decoration: const BoxDecoration(
                    color: dangerRed,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('CRITICAL DANGER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                      Icon(Icons.warning_amber_rounded, color: Colors.white, size: 18),
                    ],
                  ),
                ),
                // Main Info Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(color: darkBg),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
                            child: const Icon(Icons.directions_car, color: dangerRed, size: 32),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Car approaching from the left',
                                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 12),
                                // Custom Progress Bar
                                Stack(
                                  children: [
                                    Container(height: 8, decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(4))),
                                    FractionallySizedBox(
                                      widthFactor: 0.7,
                                      child: Container(height: 8, decoration: BoxDecoration(color: dangerRed, borderRadius: BorderRadius.circular(4))),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text('5 Meters', style: TextStyle(color: dangerRed, fontWeight: FontWeight.bold, fontSize: 14)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 56,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(backgroundColor: dangerRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                                child: const Text("I'm Safe", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            height: 56,
                            width: 56,
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                            child: const Icon(Icons.close, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // Matching Bottom Navigation
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildModeIcon(IconData icon, String label, bool isActive, {Color color = Colors.white}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isActive ? color.withOpacity(0.2) : Colors.black.withOpacity(0.4),
            shape: BoxShape.circle,
            border: Border.all(color: isActive ? color : Colors.white24),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(color: color.withOpacity(0.7), fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildBottomNav() {
    return Container(
      color: const Color(0xFF0D1B1E),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _BottomNavItem(Icons.translate, "Translate", false),
          _BottomNavItem(Icons.shield, "Safety", true),
          _BottomNavItem(Icons.history, "History", false),
          _BottomNavItem(Icons.person_outline, "Profile", false),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  const _BottomNavItem(this.icon, this.label, this.isActive);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? const Color(0xFF00B4D8) : Colors.white38, size: 24),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: isActive ? const Color(0xFF00B4D8) : Colors.white38, fontSize: 10)),
      ],
    );
  }
}