import 'dart:math';

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_theme.dart';

/// Gold trophy in a soft circle, popping in over a burst of confetti.
class FinaleBadgeWidget extends StatelessWidget {
  const FinaleBadgeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.gameColors;
    final colors = Theme.of(context).colorScheme;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutBack,
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0, 1),
        child: Transform.scale(scale: 0.6 + 0.4 * t, child: child),
      ),
      child: SizedBox(
        width: 260,
        height: 112,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _ConfettiPainter(
                  colors: [
                    game.reward,
                    game.success,
                    colors.primary,
                    game.heroEnd,
                  ],
                ),
              ),
            ),
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: game.reward.withValues(alpha: 0.18),
                shape: BoxShape.circle,
              ),
              child: Icon(LucideIcons.trophy, color: game.reward, size: 38),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({required this.colors});

  final List<Color> colors;

  static const _pieces = 26;

  @override
  void paint(Canvas canvas, Size size) {
    // Fixed seed: the burst looks the same on every frame and every visit.
    final random = Random(7);
    final center = size.center(Offset.zero);
    for (var i = 0; i < _pieces; i++) {
      final angle = random.nextDouble() * 2 * pi;
      final distance = 48 + random.nextDouble() * (size.width / 2 - 52);
      final position =
          center + Offset(cos(angle) * distance, sin(angle) * distance * 0.42);
      final paint = Paint()..color = colors[i % colors.length];
      canvas.save();
      canvas.translate(position.dx, position.dy);
      canvas.rotate(random.nextDouble() * pi);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(-4, -1.75, 8, 3.5),
          const Radius.circular(1.5),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.colors != colors;
}
