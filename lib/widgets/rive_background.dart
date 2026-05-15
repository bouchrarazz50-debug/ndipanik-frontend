import 'package:flutter/material.dart';

class RiveBackground extends StatefulWidget {
  final Widget child;

  const RiveBackground({super.key, required this.child});

  @override
  State<RiveBackground> createState() => _RiveBackgroundState();
}

class _RiveBackgroundState extends State<RiveBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;

  // Zigzag waypoints (normalised 0.0–1.0 of screen size)
  // Matches: top-left → right-center → bottom-center → left-center → top-right → top-left
  static const _waypoints = [
    Offset(-0.40, -0.40), // off-screen top-left
    Offset(1.30, 0.50),   // off-screen right-center
    Offset(0.50, 1.40),   // off-screen bottom-center
    Offset(-0.40, 0.50),  // off-screen left-center
    Offset(1.30, -0.40),  // off-screen top-right
    Offset(-0.40, -0.40), // back to start — seamless loop
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
    _progress = CurvedAnimation(parent: _controller, curve: Curves.linear);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Interpolates smoothly between waypoints based on progress 0.0–1.0
  Offset _currentPosition(double t) {
    final segments = _waypoints.length - 1;
    final scaled = t * segments;
    final index = scaled.floor().clamp(0, segments - 1);
    final localT = scaled - index;
    // Smooth step easing between each pair of waypoints
    final eased = localT * localT * (3 - 2 * localT);
    return Offset.lerp(_waypoints[index], _waypoints[index + 1], eased)!;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: Colors.white),
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _progress,
            builder: (_, _) => CustomPaint(
              painter: _GlowBallPainter(
                position: _currentPosition(_progress.value),
              ),
            ),
          ),
        ),
        Positioned.fill(child: widget.child),
      ],
    );
  }
}

class _GlowBallPainter extends CustomPainter {
  final Offset position; // normalised (can be negative / > 1 for off-screen)

  const _GlowBallPainter({required this.position});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(position.dx * size.width, position.dy * size.height);
    final radius = size.width * 0.55; // large enough to fill screen as it passes

    // Outer soft glow
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = const Color(0xFFF6B01E).withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 90),
    );

    // Inner brighter core
    canvas.drawCircle(
      center,
      radius * 0.45,
      Paint()
        ..color = const Color(0xFFF6B01E).withValues(alpha: 0.28)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50),
    );
  }

  @override
  bool shouldRepaint(_GlowBallPainter old) => old.position != position;
}
