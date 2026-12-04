import 'package:flutter/widgets.dart';

/// Lớp tối phủ toàn màn hình, khoét một ô bo tròn quanh [hole] và viền sáng.
class CoachSpotlightPainter extends CustomPainter {
  CoachSpotlightPainter({
    required this.hole,
    required this.scrim,
    required this.ring,
  });

  final Rect? hole;
  final Color scrim;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final full = Path()..addRect(Offset.zero & size);
    final h = hole;
    if (h == null) {
      canvas.drawPath(full, Paint()..color = scrim);
      return;
    }
    final rrect = RRect.fromRectAndRadius(h, const Radius.circular(14));
    final path = Path.combine(
      PathOperation.difference,
      full,
      Path()..addRRect(rrect),
    );
    canvas.drawPath(path, Paint()..color = scrim);
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = ring
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(CoachSpotlightPainter old) =>
      old.hole != hole || old.scrim != scrim || old.ring != ring;
}
