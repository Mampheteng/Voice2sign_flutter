import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryCyan = Color(0xFF0093AF);
    const Color darkBg = Color(0xFF0D1B1E);
    const Color cardBg = Color(0xFF132A2E);

    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Settings', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 10),
          
          // 1. GENERAL SECTION
          _sectionHeader('GENERAL'),
          _buildSettingsTile(
            icon: Icons.cloud_off,
            title: 'Offline Mode',
            subtitle: 'Download translation models',
            trailing: Switch(value: false, onChanged: (v) {}, activeColor: primaryCyan),
          ),
          _buildLanguageDropdown(cardBg, primaryCyan),
          _buildSettingsTile(
            icon: Icons.notifications_none,
            title: 'Notification Alerts',
            trailing: const Icon(Icons.chevron_right, color: Colors.white38),
          ),

          const SizedBox(height: 32),

          // 2. ACCESSIBILITY SECTION
          _sectionHeader('ACCESSIBILITY'),
          _buildSettingsTile(
            icon: Icons.text_fields,
            title: 'Text Size',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Default', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 14)),
                const SizedBox(width: 8),
                const Icon(Icons.chevron_right, color: Colors.white38),
              ],
            ),
          ),
          _buildSettingsTile(
            icon: Icons.contrast,
            title: 'High Contrast',
            trailing: Switch(value: true, onChanged: (v) {}, activeColor: primaryCyan),
          ),
          _buildSettingsTile(
            icon: Icons.vibration,
            title: 'Haptic Feedback',
            trailing: Switch(value: false, onChanged: (v) {}, activeColor: primaryCyan),
          ),

          const SizedBox(height: 32),

          // 3. EMERGENCY CONTACTS SECTION
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _sectionHeader('EMERGENCY CONTACTS'),
              TextButton(
                onPressed: () {},
                child: const Text('+ Add New', style: TextStyle(color: primaryCyan, fontSize: 12)),
              ),
            ],
          ),
          _buildContactTile('Jane Doe', 'Spouse • (555) 012-3456', 'JD'),
          _buildContactTile('Mark Smith', 'Brother • (555) 012-9876', 'MS'),

          const SizedBox(height: 32),

          // 4. SUPPORT & VERSION
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.help_outline, color: Colors.white),
            label: const Text('Support Center', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryCyan,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 24),
          const Center(
            child: Text(
              'App Version 2.4.0 (Build 1204)',
              style: TextStyle(color: Colors.white24, fontSize: 12),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
      bottomNavigationBar: _buildSettingsBottomNav(primaryCyan),
    );
  }

  // --- UI Helper Methods ---

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(color: Color(0xFF0093AF), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
      ),
    );
  }

  Widget _buildSettingsTile({required IconData icon, required String title, String? subtitle, required Widget trailing}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFF132A2E), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.cyan.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: const Color(0xFF0093AF), size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                if (subtitle != null) Text(subtitle, style: const TextStyle(color: Colors.white38, fontSize: 11)),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _buildLanguageDropdown(Color cardBg, Color primary) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.cyan.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.translate, color: Color(0xFF0093AF), size: 20),
              ),
              const SizedBox(width: 16),
              const Expanded(child: Text('Language Selection', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500))),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: const Color(0xFF0A1D21), borderRadius: BorderRadius.circular(8)),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: 'LSL (Lesotho Sign Language)',
                dropdownColor: const Color(0xFF0A1D21),
                icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white38),
                isExpanded: true,
                items: ['LSL (Lesotho Sign Language)'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  );
                }).toList(),
                onChanged: (_) {},
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactTile(String name, String relation, String initials) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFF132A2E), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.cyan.withOpacity(0.2),
            child: Text(initials, style: const TextStyle(color: Color(0xFF0093AF), fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(relation, style: const TextStyle(color: Colors.white38, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.more_vert, color: Colors.white38),
        ],
      ),
    );
  }

  Widget _buildSettingsBottomNav(Color primary) {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFF0D1B1E),
      selectedItemColor: primary,
      unselectedItemColor: Colors.white38,
      type: BottomNavigationBarType.fixed,
      currentIndex: 3,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.translate), label: 'Translate'),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        BottomNavigationBarItem(icon: Icon(Icons.contacts), label: 'Contacts'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
      ],
    );
  }
}