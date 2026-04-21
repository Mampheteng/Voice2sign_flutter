import 'package:flutter/material.dart';

class MeetingRecorderScreen extends StatelessWidget {
  const MeetingRecorderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryCyan = Color(0xFF0093AF);
    const Color darkBg = Color(0xFF0D1B1E);
    const Color cardBg = Color(0xFF132A2E);
    const Color transcriptBg = Color(0xFF0A1D21);

    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Meeting Recorder', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings, color: Colors.white))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Active Session Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Active Session', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: Colors.red.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                  child: const Row(
                    children: [
                      Icon(Icons.circle, color: Colors.red, size: 8),
                      SizedBox(width: 6),
                      Text('LIVE', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 2. Main Active Session Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(24)),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      children: [
                        Image.network(
                          'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=600',
                          height: 180, width: double.infinity, fit: BoxFit.cover,
                        ),
                        Positioned(
                          bottom: 12, left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            color: Colors.black54,
                            child: const Text('SIGNER', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Transcription Block
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: transcriptBg, borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('TRANSCRIPT', style: TextStyle(color: primaryCyan, fontSize: 10, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(
                          '"...we need to ensure the accessibility features are prioritized for the Q3 release schedule."',
                          style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14, height: 1.4),
                        ),
                        const Divider(color: Colors.white10, height: 24),
                        const Text(
                          '"I agree. The user interface for the sign language stream should be larger."',
                          style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Weekly Sync - Product Design', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Text('Started 12:45 PM', style: TextStyle(color: Colors.white38, fontSize: 12)),
                        ],
                      ),
                      Text('00:15:42', style: TextStyle(color: primaryCyan, fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.stop_circle, color: Colors.white),
                          label: const Text('Stop & Save', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryCyan,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.pause, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 3. Recent Recordings Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recent Recordings', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: () {}, child: const Text('View All', style: TextStyle(color: primaryCyan))),
              ],
            ),
            _buildRecordingTile(Icons.video_library, 'Project Kick-off: Webs...', 'Jan 24, 2026 • 45 mins'),
            _buildRecordingTile(Icons.description, '1-on-1 with Koote Mill...', 'Feb 22, 2026 • 22 mins'),
            _buildRecordingTile(Icons.groups, 'Town Hall Meeting Q&A', 'Mar 06, 2026 • 1h 12m'),
            
            const SizedBox(height: 32),

            // 4. Footer "New Meeting" Call to Action
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: transcriptBg,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: primaryCyan.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  const Text(
                    'Ready to start a new meeting?',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Instant transcription and sign language support for your next conversation.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add_circle_outline, color: primaryCyan),
                    label: const Text('New Recording', style: TextStyle(color: primaryCyan, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildRecordingTile(IconData icon, String title, String sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFF132A2E), borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: const Color(0xFF0093AF)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(sub, style: const TextStyle(color: Colors.white38, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.play_arrow_outlined, color: Colors.white38),
          const SizedBox(width: 8),
          const Icon(Icons.file_download_outlined, color: Colors.white38),
        ],
      ),
    );
  }
}