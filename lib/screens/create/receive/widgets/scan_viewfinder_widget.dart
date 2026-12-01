import 'package:flutter/material.dart';

/// Where to hold the QR code: the camera image outside the frame is dimmed,
/// four rounded corners mark the frame and a line sweeps across it.
class ScanViewfinderWidget extends StatefulWidget {
  const ScanViewfinderWidget({super.key, this.side = 260});

  final double side;

  /// Color of the sweeping line, as in the design.
  static const lineColor = Color(0xFF91A7FF);

  @override
  State<ScanViewfinderWidget> createState() => _ScanViewfinderWidgetState();
}

class _ScanViewfinderWidgetState extends State<ScanViewfinderWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sweep;

  @override
  void initState() {
    super.initState();
    _sweep = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduced motion: the line rests in the middle of the frame.
    if (MediaQuery.disableAnimationsOf(context)) {
      _sweep
        ..stop()
        ..value = 0.5;
    } else if (!_sweep.isAnimating) {
      _sweep.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.infinite,
      painter: _ViewfinderPainter(
        side: widget.side,
        sweep: CurvedAnimation(parent: _sweep, curve: Curves.easeInOut),
      ),
    );
  }
}

class _ViewfinderPainter extends CustomPainter {
  _ViewfinderPainter({required this.side, required this.sweep})
    : super(repaint: sweep);

  final double side;
  final Animation<double> sweep;

  static const _radius = 18.0;
  static const _corner = 44.0;
  static const _stroke = 4.0;

  @override
  void paint(Canvas canvas, Size size) {
    final box = Rect.fromCenter(
      center: size.center(Offset.zero),
      width: side,
      height: side,
    );
    final frame = RRect.fromRectAndRadius(box, const Radius.circular(_radius));
    // Dim the camera image around the frame.
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRect(Offset.zero & size),
        Path()..addRRect(frame),
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.45),
    );
    _paintCorners(canvas, box);
    _paintLine(canvas, box);
  }

  void _paintCorners(Canvas canvas, Rect box) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;
    final frame = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          box.deflate(_stroke / 2),
          const Radius.circular(_radius),
        ),
      );
    // Keep only the parts of the rounded frame near the four corners.
    for (final corner in [
      box.topLeft,
      box.topRight,
      box.bottomLeft,
      box.bottomRight,
    ]) {
      final area = Rect.fromCenter(
        center: corner,
        width: _corner * 2,
        height: _corner * 2,
      );
      canvas.save();
      canvas.clipRect(area);
      canvas.drawPath(frame, paint);
      canvas.restore();
    }
  }

  void _paintLine(Canvas canvas, Rect box) {
    const inset = 18.0;
    final y = box.top + inset + (box.height - inset * 2) * sweep.value;
    final line = Rect.fromLTRB(
      box.left + inset,
      y - 1.5,
      box.right - inset,
      y + 1.5,
    );
    final rrect = RRect.fromRectAndRadius(line, const Radius.circular(2));
    canvas.drawRRect(
      rrect.inflate(4),
      Paint()
        ..color = ScanViewfinderWidget.lineColor.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawRRect(rrect, Paint()..color = ScanViewfinderWidget.lineColor);
  }

  @override
  bool shouldRepaint(_ViewfinderPainter old) => old.side != side;
}
