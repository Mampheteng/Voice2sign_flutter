import 'package:flutter/material.dart';

class SignToVoiceScreen extends StatelessWidget {
  const SignToVoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryCyan = Color(0xFF0093AF);
    // const Color darkBg = Color(0xFF0D1B1E);
    const Color cardBg = Color(0xFF142629);

    return Scaffold(
      backgroundColor: Colors.black, // Dark background for camera feel
      body: Stack(
        children: [
          // 1. Mock Camera Preview Background
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1516733725897-1aa73b87c8e8?q=80&w=800'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          // 2. Gesture Tracking Overlay (The blue dots/lines)
          CustomPaint(
            size: Size.infinite,
            painter: GestureOverlayPainter(primaryCyan),
          ),

          // 3. Top Action Bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.black45,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const Text(
                    'Sign to Voice',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Row(
                    children: [
                      Icon(Icons.circle, color: Colors.red, size: 12),
                      SizedBox(width: 8),
                      Text('LIVE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      SizedBox(width: 16),
                      Icon(Icons.settings, color: Colors.white),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 4. Side Camera Controls
          Positioned(
            right: 20,
            top: MediaQuery.of(context).size.height * 0.3,
            child: Column(
              children: [
                _buildSideButton(Icons.swap_horiz),
                const SizedBox(height: 16),
                _buildSideButton(Icons.flashlight_on),
                const SizedBox(height: 16),
                _buildSideButton(Icons.filter_center_focus, isActive: true),
              ],
            ),
          ),

          // 5. Bottom Translation Card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.only(bottom: 40, left: 16, right: 16),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.8),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('LIVE TRANSLATION', style: TextStyle(color: primaryCyan, fontSize: 12, fontWeight: FontWeight.bold)),
                      Text('Confidence: 98%', style: TextStyle(color: Colors.white38, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '"Hello! How are you doing today? I am looking for the nearest train station."',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, height: 1.4),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.volume_up, color: Colors.white),
                          label: const Text('Speaker', style: TextStyle(color: Colors.white)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryCyan,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.bookmark_border, color: Colors.white),
                          label: const Text('Save', style: TextStyle(color: Colors.white)),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: cardBg,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: const BorderSide(color: Colors.white10),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSideButton(IconData icon, {bool isActive = false}) {
    return CircleAvatar(
      radius: 25,
      backgroundColor: isActive ? const Color(0xFF0093AF).withOpacity(0.5) : Colors.black45,
      child: Icon(icon, color: Colors.white),
    );
  }
}

// Custom Painter for the hand tracking lines
class GestureOverlayPainter extends CustomPainter {
  final Color color;
  GestureOverlayPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Example points for hand tracking visualization
    var path = Path();
    path.moveTo(size.width * 0.4, size.height * 0.6);
    path.lineTo(size.width * 0.45, size.height * 0.55);
    path.lineTo(size.width * 0.52, size.height * 0.5);
    
    canvas.drawPath(path, paint);
    canvas.drawCircle(Offset(size.width * 0.4, size.height * 0.6), 4, dotPaint);
    canvas.drawCircle(Offset(Offset.zero.dx + size.width * 0.45, size.height * 0.55), 4, dotPaint);
    canvas.drawCircle(Offset(Offset.zero.dx + size.width * 0.52, size.height * 0.5), 4, dotPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}