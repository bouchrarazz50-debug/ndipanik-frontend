import 'package:flutter/material.dart';

class MapPreview extends StatelessWidget {
  final double height;
  final double borderRadius;

  const MapPreview({super.key, this.height = 100, this.borderRadius = 12});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(painter: _MapRoutePainter()),
      ),
    );
  }
}

class _MapRoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFD8E2EC),
    );

    // Street grid
    final streetPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.75)
      ..strokeWidth = 1.5;
    for (var i = 1; i < 5; i++) {
      canvas.drawLine(Offset(0, size.height * i / 5),
          Offset(size.width, size.height * i / 5), streetPaint);
    }
    for (var i = 1; i < 7; i++) {
      canvas.drawLine(Offset(size.width * i / 7, 0),
          Offset(size.width * i / 7, size.height), streetPaint);
    }

    final startPos = Offset(size.width * 0.14, size.height * 0.65);
    final endPos = Offset(size.width * 0.83, size.height * 0.35);

    final routePath = Path()
      ..moveTo(startPos.dx, startPos.dy)
      ..cubicTo(
        size.width * 0.32, size.height * 0.65,
        size.width * 0.62, size.height * 0.22,
        endPos.dx, endPos.dy,
      );

    // Glow
    canvas.drawPath(
      routePath,
      Paint()
        ..color = const Color(0xFFF6B01E).withValues(alpha: 0.25)
        ..strokeWidth = 9
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Route
    canvas.drawPath(
      routePath,
      Paint()
        ..color = const Color(0xFFF6B01E)
        ..strokeWidth = 3.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Start dot
    canvas.drawCircle(startPos, 7, Paint()..color = Colors.black87);
    canvas.drawCircle(startPos, 3.5, Paint()..color = Colors.white);

    // End pin
    canvas.drawCircle(endPos, 10, Paint()..color = const Color(0xFFEF4444));
    canvas.drawCircle(endPos, 5, Paint()..color = Colors.white);

    // Pill label
    final tp = TextPainter(
      text: const TextSpan(
        text: '1.4 km · 5 min',
        style: TextStyle(
            color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final center = Offset(size.width * 0.49, size.height * 0.38);
    final rect =
        Rect.fromCenter(center: center, width: tp.width + 20, height: 20);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(10)),
      Paint()..color = const Color(0xFFF6B01E),
    );
    tp.paint(canvas, Offset(rect.left + 10, rect.top + 3));
  }

  @override
  bool shouldRepaint(_MapRoutePainter old) => false;
}
